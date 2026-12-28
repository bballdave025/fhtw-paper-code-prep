# vanillacnn dependency issues

## Observed on 2026-12-26

The existing `vanillacnn` environment reports Python 3.10.18, torch 2.3.1+cpu and torchvision 0.18.1+cpu in package metadata. Importing torch with user-site packages disabled failed on `typing_extensions`. The environment's `python -s -m pip check` also reported missing dependencies, including `filelock`, `jinja2`, `networkx`, `typing-extensions`, `mpmath`, `markupsafe`, and `beautifulsoup4`. It reported `mkl` missing for torch as well.

Adding paths from other environments allowed the imports to complete during diagnosis. That mixed-path check does not validate `vanillacnn` as a reproducible environment. No packages were changed in it.

## Follow-up

- Inspect `conda run -n vanillacnn python -s -m pip check` and `conda run -n vanillacnn python -s -c "import torch, torchvision; print(torch.__version__, torchvision.__version__)"` on the target machine.
- If CIFAR testing is in scope, build a fresh environment from the base and CIFAR extras, check dependencies and imports, and record the resolved platform-specific versions.
- Keep the heatmap experiment independent of this historical environment. Validate its own environment and official weights before reporting results.
