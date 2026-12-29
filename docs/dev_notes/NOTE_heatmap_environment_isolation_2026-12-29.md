# Heatmap pilot environment checks, 29 December 2026

## Windows observation at `502a3a1`

The Python 3.10.22 environment created from [environments_base.yml](../../environments_base.yml) passed the initial `python -m pip check` and required distribution checks. A later `python -I -m pip check` in the same named environment reported four missing dependencies.

| Distribution | Missing according to isolated pip |
| --- | --- |
| beautifulsoup4 4.15.0 | soupsieve |
| torch 2.3.1 | filelock, mkl, networkx |

An initial isolated TorchVision import failed when SymPy tried to import mpmath. A subsequent isolated pip install request reported mpmath 1.3.0 already present in the environment. A fresh process importing mpmath first, then torch 2.3.1+cpu and torchvision 0.18.1+cpu, succeeded. Summing four ones on the CPU returned 4.0. The cause of the earlier failure remains open. The successful smoke test covers imports in that order and a small tensor operation. It does not establish a reproducible installation or a completed ResNet-50 run.

## Follow-up before relying on the environment

1. Compare ordinary and isolated checks back to back in the same interpreter. Record the interpreter, package locations and user-site visibility privately. Repeat the original import order in a fresh process. A user-site or search-path difference is one hypothesis.
2. Rebuild from the shared inputs in clean Windows x64 and Linux environments with user-site packages disabled during installation. Compare resolved dependencies and wheel builds. Require isolated pip checks, imports and a CPU smoke test on each platform.
3. Keep [requirements.txt](../../requirements.txt) and the Conda file aligned for now. If the targets require different dependencies, prefer a shared base with small platform-specific additions. If separate full specifications prove necessary, evaluate `environment_win64_base.yml` and `environment_unix_base.yml` with matching requirements files. Name Linux explicitly if it is the only Unix target tested.

See the [earlier environment investigation](NOTE_vanillacnn_dependency_issues_2026-12-26.md) for a related symptom in a different environment. The observations here do not establish damage to Conda's base environment.
