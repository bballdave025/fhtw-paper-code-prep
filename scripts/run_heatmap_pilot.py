#!/usr/bin/env python3
"""Run a small, hash-verified Grad-CAM pilot on staged development images."""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
from pathlib import Path
import subprocess
import sys


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--stage-root", type=Path, required=True)
    parser.add_argument("--manifest", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument("--count", type=int, default=1)
    parser.add_argument("--first-sha256", help="Require this image as the first result")
    parser.add_argument("--weights-file", type=Path)
    parser.add_argument("--allow-download", action="store_true")
    parser.add_argument("--device", choices=("cpu", "cuda", "auto"), default="cpu")
    args = parser.parse_args()
    if args.count < 1:
        parser.error("--count must be positive")
    if args.output_dir.exists():
        parser.error("Output directory already exists")
    root = args.stage_root.resolve()
    with args.manifest.open(encoding="utf-8-sig", newline="") as stream:
        rows = [row for row in csv.DictReader(stream, delimiter="\t") if row["partition"] == "dev"]
    if args.first_sha256:
        first = [row for row in rows if row["sha256"] == args.first_sha256.lower()]
        if len(first) != 1:
            parser.error("First SHA-256 must identify exactly one development image")
        rows = first + [row for row in rows if row["sha256"] != args.first_sha256.lower()]
    if len(rows) < args.count:
        parser.error("Not enough development images in manifest")

    selected = rows[:args.count]
    paths = []
    for row in selected:
        path = (root / row["staged_path"]).resolve()
        if not path.is_relative_to(root) or not path.is_file():
            parser.error("Invalid staged path")
        if sha256(path) != row["sha256"].lower():
            parser.error("Staged image hash mismatch")
        paths.append(path)

    args.output_dir.mkdir(parents=True, exist_ok=False)
    script = Path(__file__).with_name("imagenet_resnet50_gradcam.py")
    completed = []
    for row, path in zip(selected, paths):
        destination = args.output_dir / row["sha256"]
        command = [sys.executable, str(script), str(path), "--output-dir", str(destination),
                   "--device", args.device]
        if args.weights_file:
            command.extend(["--weights-file", str(args.weights_file)])
        if args.allow_download:
            command.append("--allow-download")
        subprocess.run(command, check=True)
        completed.append(row["sha256"])
        (args.output_dir / "pilot_index.json").write_text(
            json.dumps({"partition": "dev", "manifest_sha256": sha256(args.manifest),
                        "completed_sha256": completed}, indent=2) + "\n", encoding="utf-8"
        )


if __name__ == "__main__":
    main()
