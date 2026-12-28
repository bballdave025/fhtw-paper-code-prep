"""Report Python environment details using local package metadata only.

No third-party package is imported. This checker makes no network calls
and does not inspect cloud credentials, instance metadata, GPUs, or
remote services.
"""

import argparse
import os
import platform
import sys
from importlib import metadata
from pathlib import Path


DISTRIBUTIONS = (
  "humanfriendly",
  "ipykernel",
  "jsonschema",
  "jupyterlab",
  "matplotlib",
  "netron",
  "numexpr",
  "numpy",
  "opencv-python",
  "pandas",
  "Pillow",
  "scikit-learn",
  "tensorboard",
  "tensorflow",
  "torch",
  "torchaudio",
  "torchvision",
  "tqdm",
  "visualkeras",
)


def main() -> int:
  '''
  Report local Python environment details and check requested packages.

  Returns
  -------
  int
    Zero when all requested distributions are installed; one otherwise.
  '''

  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument(
    "--require",
    nargs="+",
    metavar="DISTRIBUTION",
    help=(
      "fail if any named installed-package distribution is missing"
    ),
  )
  args = parser.parse_args()

  print("Local Python environment report")
  print("=" * 32)
  print("Python:", sys.version.split()[0])
  print("Executable:", sys.executable)
  print("Platform:", platform.platform())
  print("Environment prefix:", sys.prefix)
  print("Base prefix:", sys.base_prefix)

  is_venv = sys.prefix != sys.base_prefix
  conda_name = os.environ.get("CONDA_DEFAULT_ENV")
  conda_prefix = os.environ.get("CONDA_PREFIX")
  if not conda_name and Path(sys.prefix).parent.name.lower() == "envs":
    conda_name = f"{Path(sys.prefix).name} (inferred from prefix)"
    conda_prefix = f"{sys.prefix} (inferred from prefix)"
  ##endof:  if infer Conda environment name

  if conda_name:
    environment_type = "Conda"
  elif is_venv:
    environment_type = "venv"
  else:
    environment_type = "system Python"
  ##endof:  if identify environment type

  print("Environment type:", environment_type)
  print("Virtual environment:", is_venv)
  print("Conda environment:", conda_name or "not indicated")
  print("Conda prefix:", conda_prefix or "not indicated")
  print(
    "\nInstalled-package metadata "
    "(informational unless --require is used):"
  )

  required = {name.casefold() for name in (args.require or [])}
  missing_required: list[str] = []
  for name in DISTRIBUTIONS:
    try:
      version = metadata.version(name)
    except metadata.PackageNotFoundError:
      print(f"[MISSING] {name}")
      if name.casefold() in required:
        missing_required.append(name)
      ##endof:  if missing package was required
    else:
      print(f"[OK] {name} {version}")
    finally:
      pass
    ##endof:  try/except/finally (known distributions)
  ##endof:  for name in DISTRIBUTIONS

  known_names = {name.casefold() for name in DISTRIBUTIONS}
  for name in args.require or []:
    try:
      version = metadata.version(name)
    except metadata.PackageNotFoundError:
      if name.casefold() not in {
        item.casefold() for item in missing_required
      }:
        print(f"[MISSING] required distribution: {name}")
        missing_required.append(name)
      ##endof:  if required package was not already reported
    else:
      if name.casefold() not in known_names:
        print(f"[OK] required distribution: {name} {version}")
      ##endof:  if required package is outside the standard list
    finally:
      pass
    ##endof:  try/except/finally (required distributions)
  ##endof:  for name in requested distributions

  if missing_required:
    print("\nMissing required distributions:", ", ".join(missing_required))
    return 1
  ##endof:  if a required package is missing

  print("\nNo required distributions are missing.")
  print(
    "No third-party imports, network requests, or hardware probes "
    "were performed."
  )
  return 0
##endof:  main


if __name__ == "__main__":
  raise SystemExit(main())
##endof:  if __name__ == "__main__"
