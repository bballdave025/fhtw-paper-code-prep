# Environment specifications

The root `environments_base.yml` and `requirements.txt` define the shared Python 3.10 PyTorch and JupyterLab environment. They include the pinned `torch` and `torchvision` pair used by the current experiments. Select and verify a suitable CPU or GPU build on the target platform.

From the repository root, create and check a Conda environment.

```bash
conda env create -f environments_base.yml -n fhtw-base
conda activate fhtw-base
python -m pip check
python -c "import torch, torchvision; print(torch.__version__, torchvision.__version__)"
```

For a Python 3.10 virtual environment, activate it and install `requirements.txt`. Native Cygwin Python is generally unsuitable for the Windows/Linux binary wheels. Use a supported Windows Python or Conda installation from Cygwin.

## Historical TensorFlow CIFAR-10 notebook

The standalone `environment_cifar10.yml` and `requirements_cifar10.txt` preserve the historical TensorFlow, TensorBoard and visualkeras dependencies. They exclude the PyTorch pair. The current CIFAR-10 and heatmap experiments use the shared base.

```bash
conda env create -f environment_specifications/environment_cifar10.yml
conda activate fhtw-cifar10-tensorflow-legacy
python -m pip check
python -c "import tensorflow as tf; print(tf.__version__)"
```

For a separate Python 3.10 venv, install with `python -m pip install -r environment_specifications/requirements_cifar10.txt` after activation. Validate the historical notebook on the target platform before relying on it.

## Earlier extras files

The `environment_*_extras.yml` and `requirements_*_extras.txt` files retain the earlier workflow. Their PyTorch pins now match the base, so they are unnecessary for the current shared setup. Keep future experiment-specific additions separate.

For a platform-specific snapshot, run `bin/sys_capture.sh --project .` or `bin/sys_capture.ps1 -Project .` in the activated environment. Review paths and package URLs before sharing. The historical `conda-linux-64_completeLocal1.lock` has not been verified for reuse. JupyterLab does not generate locks.

## Optional vanillacnn compatibility extras

The shared base already includes PyTorch. To also run the historical TensorFlow notebook, add `environment_extras_vanillacnn.yml` or `requirements_extras_vanillacnn.txt`. These files add TensorFlow, TensorBoard and visualkeras to the base. They describe the intended package pins and do not reproduce every package in the old `vanillacnn` environment.

From the repository root, create a separate environment and add the Conda extras.

```bash
conda env create -f environments_base.yml -n vanillacnn-new
conda env update -n vanillacnn-new -f environment_specifications/environment_extras_vanillacnn.yml
conda activate vanillacnn-new
python -m pip check
python -c "import torch, torchvision, tensorflow as tf; print(torch.__version__, torchvision.__version__, tf.__version__)"
```

For a Python 3.10 venv, activate it and install both requirements files.

```bash
python -m pip install -r requirements.txt -r environment_specifications/requirements_extras_vanillacnn.txt
python -m pip check
```

For an existing `vanillacnn-repair` clone, finish the dependency and import checks first. Apply extras only if the TensorFlow notebook is needed and its dependencies are missing. The standalone `environment_cifar10.yml` and `requirements_cifar10.txt` remain available for TensorFlow-only historical work. The mixed-framework setup still needs a clean installation test on each target platform.
