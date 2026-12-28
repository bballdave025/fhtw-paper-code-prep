#!/usr/bin/env python3
"""Generate a qualitative Grad-CAM for one image using torchvision ResNet-50."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
from urllib.parse import urlparse

import matplotlib
import numpy as np
import torch
import torchvision
from PIL import Image, ImageOps
from torchvision.models import ResNet50_Weights, resnet50


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("image", type=Path)
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument("--weights-file", type=Path, help="Local official default weights file")
    parser.add_argument("--allow-download", action="store_true", help="Download official weights if absent")
    parser.add_argument("--device", choices=("cpu", "cuda", "auto"), default="cpu")
    args = parser.parse_args()
    if not args.image.is_file():
        parser.error("Image does not exist")
    if args.output_dir.exists():
        parser.error("Output directory already exists; choose a new directory")

    weights = ResNet50_Weights.DEFAULT
    filename = Path(urlparse(weights.url).path).name
    expected_hash = filename.rsplit("-", 1)[-1].split(".")[0]
    cached = Path(torch.hub.get_dir()) / "checkpoints" / filename
    weights_path = args.weights_file or cached
    if not weights_path.is_file():
        if not args.allow_download:
            parser.error(f"Default weights not cached at {weights_path}; provide --weights-file or --allow-download")
        weights.get_state_dict(progress=True, check_hash=True)
        weights_path = cached
    weights_hash = sha256(weights_path)
    if not weights_hash.startswith(expected_hash):
        parser.error("Weights do not match the official default weight hash prefix")

    device = "cuda" if args.device == "auto" and torch.cuda.is_available() else args.device
    if device == "auto":
        device = "cpu"
    model = resnet50(weights=None)
    model.load_state_dict(torch.load(weights_path, map_location="cpu", weights_only=True))
    model = model.to(device).eval()
    with Image.open(args.image) as image:
        image = ImageOps.exif_transpose(image).convert("RGB")
        tensor = weights.transforms()(image).unsqueeze(0).to(device)

    activations = []
    def capture(_module, _inputs, output):
        activations.append(output)

    hook = model.layer4[-1].register_forward_hook(capture)
    try:
        logits = model(tensor)
        target = int(logits.argmax(dim=1).item())
        gradient = torch.autograd.grad(logits[0, target], activations[0])[0]
        channel_weights = gradient.mean(dim=(2, 3), keepdim=True)
        cam = torch.relu((channel_weights * activations[0]).sum(dim=1, keepdim=True))
        cam = torch.nn.functional.interpolate(cam, size=tensor.shape[-2:], mode="bilinear", align_corners=False)
        cam = cam[0, 0].detach().cpu().numpy()
        cam -= cam.min()
        if cam.max() > 0:
            cam /= cam.max()
        probabilities = logits.detach().softmax(dim=1)[0].cpu().numpy()
    finally:
        hook.remove()

    # Undo normalization to display the exact crop seen by the network.
    transform = weights.transforms()
    rgb = tensor[0].detach().cpu().permute(1, 2, 0).numpy()
    rgb = np.clip(rgb * np.array(transform.std) + np.array(transform.mean), 0, 1)
    color = matplotlib.colormaps["jet"](cam)[..., :3]
    overlay = np.clip(0.6 * rgb + 0.4 * color, 0, 1)
    def image_from_array(array):
        return Image.fromarray(np.round(array * 255).astype(np.uint8))

    args.output_dir.mkdir(parents=True, exist_ok=False)
    image_from_array(rgb).save(args.output_dir / "model_input.png")
    image_from_array(color).save(args.output_dir / "gradcam.png")
    image_from_array(overlay).save(args.output_dir / "overlay.png")
    top = np.argsort(probabilities)[-5:][::-1]
    report = {
        "source_sha256": sha256(args.image),
        "model": "torchvision.resnet50",
        "weights": weights.name,
        "weights_url": weights.url,
        "weights_sha256": weights_hash,
        "target_layer": "layer4[-1]",
        "target": "top-1 predicted ImageNet class",
        "device": device,
        "torch": torch.__version__,
        "torchvision": torchvision.__version__,
        "top5": [{"index": int(i), "label": weights.meta["categories"][i],
                  "probability": float(probabilities[i])} for i in top],
    }
    (args.output_dir / "report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"Saved {args.output_dir}")


if __name__ == "__main__":
    main()
