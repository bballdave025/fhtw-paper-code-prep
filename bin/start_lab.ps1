# Launch JupyterLab in a named Conda environment.
$ErrorActionPreference = 'Stop'

function Show-Usage {
  @'
Usage: start_lab.ps1 [options]
  --use-launcher [default|cifar|heatmap]  Select a preset
  --launch-project cifar|heatmap         Project preset (default: cifar)
  --launch-dir DIR                       Lab working directory (default: current directory)
  --launch-env NAME                      Conda environment name
  --launch-ensure-kernel                 Register the Jupyter kernel
  --launch-no-browser                    Do not open a browser
  --launch-port PORT                     Jupyter port (default: 8888)
  --help                                 Show this help

Explicit launch options override preset defaults. A bare --use-launcher selects default.
'@
} ##endof: Show-Usage

$launcher = 'default'
$project = ''
$envName = ''
$launchDir = '.'
$port = '8888'
$ensureKernel = $false
$noBrowser = $false

for ($i = 0; $i -lt $args.Count; $i++) {
  $option = [string]$args[$i]
  switch ($option.ToLowerInvariant()) {
    '--use-launcher' {
      $launcher = 'default'
      if ($i + 1 -lt $args.Count -and -not ([string]$args[$i + 1]).StartsWith('-')) {
        $i++
        $launcher = [string]$args[$i]
      } ##endof: launcher value
    }
    { $_ -in '--launch-project', '--launch-env', '--launch-dir', '--launch-port' } {
      if ($i + 1 -ge $args.Count -or ([string]$args[$i + 1]).StartsWith('-')) {
        throw "Missing value for $option"
      } ##endof: required value
      $i++
      $value = [string]$args[$i]
      switch ($option.ToLowerInvariant()) {
        '--launch-project' { $project = $value }
        '--launch-env' { $envName = $value }
        '--launch-dir' { $launchDir = $value }
        '--launch-port' { $port = $value }
      } ##endof: value option
    }
    '--launch-ensure-kernel' { $ensureKernel = $true }
    '--launch-no-browser' { $noBrowser = $true }
    { $_ -in '--help', '-help', '-h' } { Show-Usage; return }
    default { throw "Unknown option: $option" }
  } ##endof: option
} ##endof: arguments

if ($launcher -notin 'default', 'cifar', 'heatmap') { throw "Unknown launcher: $launcher" }
if (-not $project) {
  $project = if ($launcher -eq 'default') { 'cifar' } else { $launcher }
} ##endof: project default
if ($project -notin 'cifar', 'heatmap') { throw "Unknown project: $project" }
if (-not $envName) {
  $envName = if ($project -eq 'cifar') { 'vanillacnn' } else { 'imagenet-heatmaps' }
} ##endof: environment default
if ($port -notmatch '^\d{1,5}$' -or [int]$port -lt 1 -or [int]$port -gt 65535) {
  throw "Invalid port: $port"
} ##endof: port validation
if (-not (Test-Path -LiteralPath $launchDir -PathType Container)) {
  throw "Directory not found: $launchDir"
} ##endof: directory validation
if (-not (Get-Command conda -ErrorAction SilentlyContinue)) {
  throw 'Conda is not on PATH. Initialize Conda first.'
} ##endof: conda availability

Push-Location -LiteralPath $launchDir
try {
  if ($ensureKernel) {
    & conda run --no-capture-output -n $envName python -m ipykernel install --user --name $envName --display-name "Python ($envName)"
    if ($LASTEXITCODE -ne 0) { throw 'Kernel registration failed.' }
  } ##endof: kernel registration
  $labArgs = @('run', '--no-capture-output', '-n', $envName, 'python', '-m', 'jupyterlab', '--port', $port)
  if ($noBrowser) { $labArgs += '--no-browser' }
  & conda @labArgs
  if ($LASTEXITCODE -ne 0) { throw "JupyterLab exited with code $LASTEXITCODE." }
} finally {
  Pop-Location
} ##endof: launch
