[CmdletBinding()]
param(
  [Parameter(Position = 0)]
  [string]$RootDir,

  [Parameter(Position = 1)]
  [string[]]$Tags,

  [switch]$WithNotebookStubs,

  [switch]$Check,

  [switch]$IncludePortableProfiles,

  [switch]$NoPythonHelpers,

  [ValidateSet('default', 'cifar', 'heatmap')]
  [string]$UseLauncher,

  [Alias('h')]
  [switch]$Help
)

# PowerShell counterpart to the minimal structure.sh on main.
# Keep the default output idempotent: existing files are never overwritten.

$NotebookStems = @(
  '00_data_exploration',
  '01_model_build',
  '02_training',
  '03_inference_quick_explore'
)
$PythonStems = @(
  'py_build_model',
  'py_train_model',
  'py_inference',
  'py_utils'
)
$ProfileFiles = @(
  '.portable.bashrc',
  'portable_profile.ps1',
  'PortableProfile_README.md'
)
$RequiredDirs = @(
  'notebooks',
  'datasets',
  'models',
  'logs',
  'visualizations',
  'scripts',
  'outputs\csv_logs',
  'outputs\gradcam_images'
)

$UsageText = @'
Usage:
  .\structure.ps1 <ROOT_DIR> <tag1> [tag2 ...]

Options:
  -WithNotebookStubs       initialize new notebooks with valid JSON
  -IncludePortableProfiles copy portable profiles into each experiment
                            directory (default: off)
  -UseLauncher default|cifar|heatmap copy lab launchers
  -NoPythonHelpers         omit py_touch.py and normalize_eol.py
                            (default: include both)
  -Check                   check an existing scaffold
  --help                   show this help

Creates an idempotent experiment scaffold. Existing files are not overwritten.
'@

function Show-Usage {
  Write-Output $UsageText
} ##endof:  Show-Usage

function Ensure-Directory {
  param([Parameter(Mandatory = $true)][string]$Path)

  if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
  } ##endof:  if directory is missing
} ##endof:  Ensure-Directory

function Touch-FileIfMissing {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Path
  )

  $parentDirectory = Split-Path -Parent $Path
  Ensure-Directory -Path $parentDirectory

  if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    New-Item -ItemType File -Path $Path -Force | Out-Null
  } ##endof:  if file is missing
} ##endof:  Touch-FileIfMissing

function Emit-PyTouch {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Path
  )

  if (Test-Path -LiteralPath $Path -PathType Leaf) {
    return
  } ##endof:  if helper already exists

  $body = @'
'''Create empty files and parent directories, like a portable touch command.'''

import argparse
from pathlib import Path


def main() -> int:
  '''
  Create missing files and their parent directories.

  Returns
  -------
  int
    Zero after all requested paths exist.
  '''

  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument("paths", nargs="+", type=Path, help="files to create")
  args = parser.parse_args()

  for path in args.paths:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.touch(exist_ok=True)
  ##endof:  for path in args.paths

  return 0
##endof:  main


if __name__ == "__main__":
  raise SystemExit(main())
##endof:  if __name__ == "__main__"
'@
  $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
  [System.IO.File]::WriteAllText($Path, $body + "`n", $utf8NoBom)
} ##endof:  Emit-PyTouch

function Emit-NormalizeEol {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Path
  )

  if (Test-Path -LiteralPath $Path -PathType Leaf) {
  return
  } ##endof:  if helper already exists

  $body = @'
'''Normalize text-file line endings without changing binary files.'''

import argparse
from pathlib import Path


def parse_map(value: str) -> dict[str, str]:
  '''
  Parse comma-separated extension-to-line-ending mappings.

  Parameters
  ----------
  value : str
    Comma-separated mappings such as ``sh=lf,ps1=crlf``.

  Returns
  -------
  dict[str, str]
    Mapping from normalized extensions to ``lf`` or ``crlf``.

  Raises
  ------
  argparse.ArgumentTypeError
    If a mapping is malformed or contains an unsupported mode.
  '''

  result: dict[str, str] = {}
  for item in value.split(","):
    if not item.strip():
      continue
    ##endof:  if item is blank

    try:
      extension, mode = item.split("=", 1)
    except ValueError as caught_error:
      request_failure = caught_error
      raise argparse.ArgumentTypeError(
          f"expected ext=lf|crlf, got {item!r}"
      ) from request_failure
    finally:
      pass
    ##endof:  try/except/finally (split mapping)

    extension = extension.strip().lower()
    mode = mode.strip().lower()
    if not extension:
      raise argparse.ArgumentTypeError("extensions cannot be empty")
    ##endof:  if extension is empty

    if not extension.startswith("."):
      extension = "." + extension
    ##endof:  if extension has no leading period

    if mode not in {"lf", "crlf"}:
      raise argparse.ArgumentTypeError(
        f"unsupported line-ending mode {mode!r}"
      )
    ##endof:  if line-ending mode is unsupported

    result[extension] = mode
  ##endof:  for item in value.split(",")

  if not result:
    raise argparse.ArgumentTypeError(
      "provide at least one ext=lf|crlf mapping"
    )
  ##endof:  if mapping is empty

  return result
##endof:  parse_map


def normalize_bytes(data: bytes, mode: str) -> bytes:
  '''
  Convert line endings in a byte string.

  Parameters
  ----------
  data : bytes
    Original file contents.
  mode : str
    Target mode, either ``lf`` or ``crlf``.

  Returns
  -------
  bytes
    Contents with the requested line endings.
  '''

  unified = data.replace(b"\r\n", b"\n").replace(b"\r", b"\n")
  if mode == "lf":
    return unified
  ##endof:  if target is lf

  return unified.replace(b"\n", b"\r\n")
##endof:  normalize_bytes


def normalize_file(
      path: Path,
      mode: str,
      dry_run: bool,
    ) -> tuple[bool, str]:
  '''
  Normalize one file unless it is binary or already normalized.

  Parameters
  ----------
  path : Path
    File to inspect and possibly rewrite.
  mode : str
    Target mode, either ``lf`` or ``crlf``.
  dry_run : bool
    Report the intended change without writing it when true.

  Returns
  -------
  tuple[bool, str]
    Whether a change was made or proposed, and a status message.
  '''

  try:
    original = path.read_bytes()
  except OSError as caught_error:
    request_failure = caught_error
    return False, f"ERROR: {path}: {request_failure}"
  finally:
    pass
  ##endof:  try/except/finally (read file)

  if b"\0" in original:
    return False, f"SKIP binary: {path}"
  ##endof:  if file is binary

  normalized = normalize_bytes(original, mode)
  if original == normalized:
    return False, f"UNCHANGED: {path}"
  ##endof:  if file is already normalized

  if not dry_run:
    try:
      path.write_bytes(normalized)
    except OSError as caught_error:
      request_failure = caught_error
      return False, f"ERROR: {path}: {request_failure}"
    finally:
      pass
    ##endof:  try/except/finally (write file)
  ##endof:  if not dry_run

  action = "WOULD CHANGE" if dry_run else "CHANGED"
  return True, f"{action} ({mode}): {path}"
##endof:  normalize_file


def main() -> int:
  '''
  Normalize explicitly listed files or selected files below a root.

  Returns
  -------
  int
    Zero if no errors occurred; one if any file could not be processed.
  '''

  parser = argparse.ArgumentParser(description=__doc__)
  modes = parser.add_mutually_exclusive_group()
  modes.add_argument(
    "--to-lf",
    action="store_true",
    help="convert listed files to LF",
  )
  modes.add_argument(
    "--to-crlf",
    action="store_true",
    help="convert listed files to CRLF",
  )
  parser.add_argument(
    "--root",
    type=Path,
    help="recursively normalize files below a directory",
  )
  parser.add_argument(
    "--map",
    type=parse_map,
    help="extension map, e.g. sh=lf,ps1=crlf,py=lf",
  )
  parser.add_argument(
    "--dry-run",
    action="store_true",
    help="show changes without writing",
  )
  parser.add_argument(
    "files",
    nargs="*",
    type=Path,
    help="files for --to-lf or --to-crlf",
  )
  args = parser.parse_args()

  if args.root is not None or args.map is not None:
    if (
        args.root is None
        or args.map is None
        or args.files
        or args.to_lf
        or args.to_crlf
      ):
      parser.error(
        "use --root DIR --map EXT=MODE,... without explicit file arguments"
      )
    ##endof:  if root/map arguments are inconsistent

    if not args.root.is_dir():
      parser.error(f"root directory does not exist: {args.root}")
    ##endof:  if root directory is missing

    jobs = []
    for path in args.root.rglob("*"):
      if not path.is_file():
        continue
      ##endof:  if path is not a file

      relative_parts = path.relative_to(args.root).parts
      if any(
          part in {".git", ".venv", "__pycache__"}
          for part in relative_parts
        ):
        continue
      ##endof:  if path is in an excluded directory

      mode = args.map.get(path.suffix.lower())
      if mode:
        jobs.append((path, mode))
      ##endof:  if extension has a requested mode
    ##endof:  for path in root tree
  elif args.to_lf or args.to_crlf:
    if not args.files:
      parser.error("--to-lf and --to-crlf require at least one file")
    ##endof:  if explicit file list is empty

    mode = "lf" if args.to_lf else "crlf"
    jobs = [(path, mode) for path in args.files]
  else:
    parser.error(
      "provide --root and --map, or --to-lf/--to-crlf with files"
    )
  ##endof:  if select normalization mode

  changed = 0
  errors = 0
  for path, mode in jobs:
    did_change, message = normalize_file(path, mode, args.dry_run)
    print(message)
    changed += int(did_change)
    errors += int(message.startswith("ERROR:"))
  ##endof:  for path/mode job

  action = "Would change" if args.dry_run else "Changed"
  print(f"{action} {changed} file(s); {errors} error(s).")
  return 1 if errors else 0
##endof:  main


if __name__ == "__main__":
  raise SystemExit(main())
##endof:  if __name__ == "__main__"
'@
  $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
  [System.IO.File]::WriteAllText($Path, $body + "`n", $utf8NoBom)
} ##endof:  Emit-NormalizeEol

function Write-MinimalNotebook {
  param([Parameter(Mandatory = $true)][string]$Path)

  $notebook = [ordered]@{
    cells = @(
      [ordered]@{
        cell_type = 'markdown'
        metadata = @{}
        source = @(
          '# RMMFB experiment notebook' + "`n",
          "`n",
          ('Generated by `structure.ps1`. Replace or extend this stub ' +
            'for the experiment.') + "`n"
        )
      },
      [ordered]@{
        cell_type = 'code'
        execution_count = $null
        metadata = @{}
        outputs = @()
        source = @(
          'import random' + "`n",
          'import numpy as np' + "`n",
          "`n",
          'SEED = 137' + "`n",
          'random.seed(SEED)' + "`n",
          'np.random.seed(SEED)' + "`n"
        )
      }
    )
    metadata = [ordered]@{
      kernelspec = [ordered]@{
        display_name = 'Python 3 (ipykernel)'
        language = 'python'
        name = 'python3'
      }
      language_info = [ordered]@{ name = 'python' }
    }
    nbformat = 4
    nbformat_minor = 5
  }

  $json = ConvertTo-Json -InputObject $notebook -Depth 20
  $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
  [System.IO.File]::WriteAllText($Path, $json + "`n", $utf8NoBom)
} ##endof:  Write-MinimalNotebook

if ($Help -or $RootDir -eq '--help') {
  Show-Usage
  exit 0
} ##endof:  if help is requested

$hasInvalidArguments = (
  [string]::IsNullOrWhiteSpace($RootDir) -or
  $null -eq $Tags -or
  $Tags.Count -eq 0
)
if ($hasInvalidArguments) {
  Show-Usage
  exit 2
} ##endof:  if create arguments are missing

$RootPath = [System.IO.Path]::GetFullPath($RootDir)
$LauncherFiles = @()
if ($PSBoundParameters.ContainsKey('UseLauncher')) {
  $LauncherFiles = @('start_lab.sh', 'start_lab.ps1')
  if ($UseLauncher -ne 'default') {
    $LauncherFiles += "start_${UseLauncher}_lab.sh", "start_${UseLauncher}_lab.ps1"
  } ##endof: named launcher
} ##endof: launcher selection

if ($Check) {
  if ($Tags.Count -ne 1) {
    Write-Error 'Check mode accepts exactly one tag.'
    exit 2
  } ##endof:  if check tag count is invalid

  $tag = $Tags[0]
  $tagName = Split-Path -Leaf $tag.TrimEnd('/', '\')
  $tagDir = Join-Path $RootPath $tag
  $required = @($RequiredDirs | ForEach-Object { Join-Path $tagDir $_ })
  $required += @(
    (Join-Path $tagDir "README_$tagName.md"),
    (Join-Path $tagDir '__init__.py'),
    (Join-Path $tagDir 'scripts\__init__.py')
  )
  if (-not $NoPythonHelpers) {
    $required += @(
      (Join-Path $tagDir 'scripts\py_touch.py'),
      (Join-Path $tagDir 'scripts\normalize_eol.py')
    )
  } ##endof:  if Python helpers are required
  if ($IncludePortableProfiles) {
    $required += @(
      (Join-Path $tagDir '.portable.bashrc'),
      (Join-Path $tagDir 'portable_profile.ps1'),
      (Join-Path $tagDir 'PortableProfile_README.md')
    )
  } ##endof:  if portable profiles are required
  foreach ($stem in $PythonStems) {
    $required += Join-Path $tagDir "scripts\${stem}_${tagName}.py"
  } ##endof:  for Python stem
  foreach ($stem in $NotebookStems) {
    $required += Join-Path $tagDir "notebooks\${stem}_${tagName}.ipynb"
  } ##endof:  for notebook stem

  foreach ($launcherFile in $LauncherFiles) {
    $required += Join-Path $tagDir "bin\$launcherFile"
  } ##endof: launcher files

  $missing = @($required | Where-Object { -not (Test-Path -LiteralPath $_) })
  if ($missing.Count -gt 0) {
    $missing | ForEach-Object { Write-Output "MISSING: $_" }
    exit 1
  } ##endof:  if required path is missing

  Write-Output "OK: scaffold complete at $tagDir"
  exit 0
} ##endof:  if check mode is selected

foreach ($launcherFile in $LauncherFiles) {
  $source = Join-Path $PSScriptRoot "bin\$launcherFile"
  if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
    throw "Missing launcher source: $source"
  } ##endof: missing launcher source
} ##endof: launcher sources

Ensure-Directory -Path $RootPath

if ($IncludePortableProfiles) {
  foreach ($profileName in $ProfileFiles) {
    $profileSource = Join-Path $PSScriptRoot $profileName
    if (-not (Test-Path -LiteralPath $profileSource -PathType Leaf)) {
    Write-Error "Required profile source is missing: $profileSource"
    exit 1
  } ##endof:  if profile source is missing
  } ##endof:  for profile source
} ##endof:  if portable profiles are requested

foreach ($tag in $Tags) {
  $tagName = Split-Path -Leaf $tag.TrimEnd('/', '\')
  $tagDir = Join-Path $RootPath $tag

  foreach ($relativeDir in $RequiredDirs) {
    Ensure-Directory -Path (Join-Path $tagDir $relativeDir)
  } ##endof:  for required directory

  foreach ($launcherFile in $LauncherFiles) {
    $destination = Join-Path $tagDir "bin\$launcherFile"
    if (-not (Test-Path -LiteralPath $destination)) {
      Ensure-Directory -Path (Split-Path -Parent $destination)
      Copy-Item -LiteralPath (Join-Path $PSScriptRoot "bin\$launcherFile") -Destination $destination
    } ##endof: launcher not yet copied
  } ##endof: launcher files

  Touch-FileIfMissing -Path (Join-Path $tagDir "README_$tagName.md")
  Touch-FileIfMissing -Path (Join-Path $tagDir '__init__.py')
  Touch-FileIfMissing -Path (Join-Path $tagDir 'scripts\__init__.py')
  if (-not $NoPythonHelpers) {
    Emit-PyTouch -Path (Join-Path $tagDir 'scripts\py_touch.py')
    Emit-NormalizeEol -Path (Join-Path $tagDir 'scripts\normalize_eol.py')
  } ##endof:  if Python helpers are included

  if ($IncludePortableProfiles) {
    foreach ($profileName in $ProfileFiles) {
      $profileSource = Join-Path $PSScriptRoot $profileName
      $profileDestination = Join-Path $tagDir $profileName
      if (-not (Test-Path -LiteralPath $profileDestination -PathType Leaf)) {
        Copy-Item -LiteralPath $profileSource -Destination $profileDestination
    } ##endof:  if profile has not been copied
  } ##endof:  for profile source
  } ##endof:  if portable profiles are included

  foreach ($stem in $NotebookStems) {
    $notebookPath = Join-Path $tagDir "notebooks\${stem}_${tagName}.ipynb"
    if (-not (Test-Path -LiteralPath $notebookPath -PathType Leaf)) {
      if ($WithNotebookStubs) {
        Write-MinimalNotebook -Path $notebookPath
    }
      else {
        Touch-FileIfMissing -Path $notebookPath
      } ##endof:  if notebook stubs are requested
    } ##endof:  if notebook is missing
  } ##endof:  for notebook stem

  foreach ($stem in $PythonStems) {
    $pythonScriptPath = Join-Path `
      -Path $tagDir `
      -ChildPath "scripts\${stem}_${tagName}.py"
    Touch-FileIfMissing -Path $pythonScriptPath
  } ##endof:  for Python stem

  Write-Output "OK: scaffold created or verified at $tagDir"
} ##endof:  for requested experiment tag
