# Lab launchers and heatmap pilot

## Launchers

`bin/start_lab.sh` and `bin/start_lab.ps1` select a Conda environment and launch JupyterLab. With no selector, or a bare `--use-launcher`, the default project is `cifar`. Named presets are `cifar` and `heatmap`. Explicit launch options override preset values.

```bash
bin/start_lab.sh --use-launcher heatmap --launch-dir "$TAGDIR" \
  --launch-env imagenet-heatmaps --launch-ensure-kernel --launch-no-browser --launch-port 8888
```

```powershell
.\bin\start_lab.ps1 --use-launcher heatmap --launch-dir $TagDir `
  --launch-env imagenet-heatmaps --launch-ensure-kernel --launch-no-browser --launch-port 8888
```

The named wrappers are `start_cifar_lab.sh`, `start_heatmap_lab.sh`, `start_cifar_lab.ps1` and `start_heatmap_lab.ps1`.

Copy launchers into a scaffold with `structure.sh --use-launcher heatmap ROOT TAG` or `structure.ps1 -RootDir ROOT -Tags TAG -UseLauncher heatmap`. The default preset copies the shared launchers only. Omitting the scaffold option copies no launchers. Existing files are preserved.

Kernel registration is optional and changes the user's Jupyter kernel list. Without a launcher, activate the environment and run `python -m ipykernel install --user --name ENV --display-name "Python (ENV)"`, then select that kernel in JupyterLab.

## Local pilot

The runner selects development rows in manifest order, verifies their SHA-256 hashes and refuses paths outside the stage root. It excludes non-development rows. Keep the manifest, source images and outputs private. Use the same manifest and `--first-sha256` to identify the first local image in a later run.

```bash
python scripts/run_heatmap_pilot.py --stage-root "$STAGE_ROOT" \
  --manifest "$STAGE_ROOT/metadata/staged_manifest.tsv" \
  --output-dir "$PRIVATE_OUTPUT" --count 1 --weights-file "$WEIGHTS_FILE"
```

The pinned torchvision default is ResNet-50 IMAGENET1K_V2. The runner verifies the official filename hash prefix and records the full weight hash. If network access is permitted, `--allow-download` can fetch the official weights into the torch cache. Each image produces the model crop, a Grad-CAM map, an overlay and a JSON report. This is standard Grad-CAM. Guided Grad-CAM remains a separate experiment.

The historical `vanillacnn` environment on the inspected machine had missing dependencies. Validate a clean Python 3.10 environment with the base and heatmap extras, then run `python -m pip check` and test imports. The extras pin the historical torch and torchvision pair. Select a suitable CPU or CUDA build for the platform and record the resolved versions.

## SageMaker

Use the same script and frozen development manifest in a private SageMaker job. Supply the staged input and verified weights through private channels or an approved image. Record the first local SHA-256, choose five rows using `--count 5 --first-sha256 HASH`, and keep the output in a private location. Confirm the role, region, budget, instance type, image compatibility, output encryption and shutdown behavior before submitting. No cloud job has been submitted yet. The sealed test partition remains untouched.
