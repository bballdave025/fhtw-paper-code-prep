# Experiment launcher guide

This guide covers the shared launcher and scaffold in the MVP baseline. Ruthlessly MVP RMMFB uses the existing Conda/Jupyter workflow. Launching a lab does not run a model, create an environment, submit a SageMaker job or grant data permissions.

## Components

| Component | Purpose |
| --- | --- |
| `bin/start_lab.sh` / `bin/start_lab.ps1` | Parse options and start JupyterLab using `conda run`. |
| `bin/start_heatmap_lab.*` | Pass the heatmap preset and all extra arguments to the shared launcher. |
| `bin/start_cifar_lab.*` | Pass the CIFAR preset and all extra arguments to the shared launcher. |
| `structure.sh` / `structure.ps1` | Create a tagged experiment scaffold and optionally copy launcher files into its `bin/`. |
| `environments_base.yml` and `requirements.txt` | Shared Python and package specifications. |
| `validate_env.py` | Reports interpreter and installed distribution metadata. Use `pip check` and imports separately. |

## Options

Run `bin/start_lab.sh --help` in Bash or `.\bin\start_lab.ps1 --help` in PowerShell. Both launchers accept the same long options.

| Option | Behavior |
| --- | --- |
| `--use-launcher` | Bare option selects default. An optional value is `default`, `cifar` or `heatmap`. |
| `--launch-project cifar\|heatmap` | Override the project preset. Default project is CIFAR. |
| `--launch-dir DIR` | Existing Jupyter working directory. Defaults to the current directory. |
| `--launch-env NAME` | Existing Conda environment. CIFAR defaults to `vanillacnn` and heatmap to `imagenet-heatmaps`. |
| `--launch-ensure-kernel` | Register a user-level kernel for the selected environment. Requires ipykernel. |
| `--launch-no-browser` | Start without opening a browser. Useful for a remote session. |
| `--launch-port PORT` | Port from 1 to 65535, default 8888. |
| `--help` or `-h` | Print usage and exit. |

Explicit launch options override preset defaults. The preset wrappers forward their arguments. The working directory determines where the lab starts. Use a directory that exists and an environment containing JupyterLab.

## Prepare the environment

From the repository root, create a named environment if it does not already exist. Review the environment specifications for the target platform and CPU/GPU build first.

~~~powershell
conda env create -f environments_base.yml -n imagenet-heatmaps
conda run -n imagenet-heatmaps python -m pip check
conda run -n imagenet-heatmaps python validate_env.py --require torch torchvision jupyterlab ipykernel
conda run -n imagenet-heatmaps python -c "import torch, torchvision; print(torch.__version__, torchvision.__version__, torch.cuda.is_available())"
~~~

The same commands work in Bash with Conda initialized. In PowerShell, the launcher needs a discoverable `conda` command. Open an Anaconda PowerShell Prompt or initialize the current session using the installed Conda executable's `shell.powershell hook`. A batch activation cannot change the parent PowerShell session. See [bin tools](../../bin/README.md) for the hook example. Avoid installing into an existing environment without checking its contents.

## Create the scaffold

Choose a new parent directory and tag. The examples create a disposable local scaffold. The scaffold does not copy the pilot scripts into `scripts/` or populate notebooks with experiment code. Copy or develop those explicitly after reviewing the shared scripts. Use `-Check` or `--check` with the same options to verify required files. Existing files are preserved.

~~~powershell
$Root = Join-Path $env:TEMP 'rmmfb-labs'
$Tag = '001_heatmap'
.\structure.ps1 -RootDir $Root -Tags $Tag -WithNotebookStubs -UseLauncher heatmap
.\structure.ps1 -RootDir $Root -Tags $Tag -WithNotebookStubs -UseLauncher heatmap -Check
$Lab = Join-Path $Root $Tag
.\bin\start_lab.ps1 --use-launcher heatmap --launch-dir $Lab --launch-env imagenet-heatmaps --launch-ensure-kernel --launch-port 8888
~~~

~~~bash
root="$HOME/rmmfb-labs"
tag=001_heatmap
bash structure.sh --with-notebook-stubs --use-launcher heatmap "$root" "$tag"
bash structure.sh --with-notebook-stubs --use-launcher heatmap --check "$root" "$tag"
bash bin/start_lab.sh --use-launcher heatmap --launch-dir "$root/$tag" --launch-env imagenet-heatmaps --launch-ensure-kernel --launch-port 8888
~~~

## Launch directly or through a wrapper

~~~powershell
.\bin\start_heatmap_lab.ps1 --launch-dir $Lab --launch-no-browser --launch-port 8889
~~~

~~~bash
bash bin/start_heatmap_lab.sh --launch-dir "$root/$tag" --launch-no-browser --launch-port 8889
~~~

For a CIFAR lab use `start_cifar_lab` or `--use-launcher cifar`. A bare `start_lab --use-launcher` uses the CIFAR defaults. To select a project explicitly, use `--launch-project heatmap`. Override the environment with `--launch-env` when needed. Stop the foreground server with Ctrl+C. For a remote lab, use the approved SageMaker access route and keep Jupyter authentication enabled.

## Copied launchers and troubleshooting

- `-UseLauncher heatmap` or `--use-launcher heatmap` copies the shared launcher and heatmap wrapper in both shell formats to the tagged `bin/`. The default preset copies the shared launcher only. No launcher files are copied when the option is omitted.
- Launching a copied wrapper uses the adjacent shared launcher. Re-run scaffold checks if files are missing. Existing copies are never replaced automatically, so compare them with the baseline before updating.
- If Conda is missing, initialize the shell or use a Conda-enabled prompt. If the environment is missing, create it first. If JupyterLab is missing, check the selected environment and its package installation.
- If the port is busy, choose another with `--launch-port`. Kernel registration is optional and writes a user-level kernelspec.
- Native Cygwin Python may lack compatible PyTorch wheels. Use a supported Windows Python/Conda environment or a Linux environment and verify paths. The Linux launcher requires a working `conda` command in that shell.
- Capture environment metadata with `bin/sys_capture.sh` or `bin/sys_capture.ps1`. Review output for private paths and package URLs before sharing.

## Boundaries

The scaffold creates notebook stubs and helper placeholders. The pilot scripts in the repository's `scripts/` directory are invoked separately. See the [PR 004 plan](PR_004_plan_heatmaps_locally_and_sagemaker.md) for the data checks and actual commands. SageMaker jobs, credentials, permissions, training and costs require separate review.
