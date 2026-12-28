# Capture local run metadata. Review the output before sharing.
[CmdletBinding()]
param(
  [string]$Project = '.',
  [string]$OutRoot,
  [string]$Note = '',
  [string]$CondaEnv,
  [string]$CondaExe,
  [string]$PythonExe,
  [switch]$UsePathPython,
  [Alias('h')][switch]$Help
)

if ($Help -or $Project -in '--help', '-help', '-h') {
  @(
    'Usage: sys_capture.ps1 [-Project DIR] [-OutRoot DIR] [-Note TEXT]'
    '       [-CondaEnv NAME [-CondaExe PATH] | -PythonExe PATH | -UsePathPython]'
    ''
    'Capture Git, Python and available environment metadata in a new log directory.'
    'The default uses an active venv or Conda prefix. Without one, Python is skipped.'
    'Use -CondaEnv to capture a named environment without activating it.'
    'Use -Help, -h or --help to show this message.'
  ) -join [Environment]::NewLine
  return
}

$ErrorActionPreference = 'Stop'
if (@($CondaEnv, $PythonExe, $(if ($UsePathPython) { 'path' })).Where({ $_ }).Count -gt 1) {
  throw 'Choose only one of -CondaEnv, -PythonExe or -UsePathPython.'
}
$projectPath = (Resolve-Path -LiteralPath $Project).ProviderPath
if (-not (Test-Path -LiteralPath $projectPath -PathType Container)) { throw "Not a directory: $Project" }

if (-not $CondaExe) {
  if ($env:CONDA_EXE -and (Test-Path -LiteralPath $env:CONDA_EXE -PathType Leaf)) {
    $CondaExe = $env:CONDA_EXE
  } else {
    $condaCommand = Get-Command conda.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($condaCommand) { $CondaExe = $condaCommand.Source }
  }
}
if ($CondaEnv -and -not $CondaExe) {
  throw 'Conda executable not found. Supply -CondaExe with the full path to conda.exe.'
}
if ($CondaExe -and -not (Get-Command $CondaExe -ErrorAction SilentlyContinue)) {
  throw "Conda executable not found: $CondaExe"
}

$pythonPrefix = @()
if ($CondaEnv) {
  $pythonCommand = $CondaExe
  $pythonPrefix = @('run', '--no-capture-output', '-n', $CondaEnv, 'python', '-s')
} elseif ($PythonExe) {
  if (-not (Test-Path -LiteralPath $PythonExe -PathType Leaf)) { throw "Python executable not found: $PythonExe" }
  $pythonCommand = (Resolve-Path -LiteralPath $PythonExe).ProviderPath
  $pythonPrefix = @('-s')
} elseif ($UsePathPython) {
  $pythonCommand = 'python'
  $pythonPrefix = @('-s')
} elseif ($env:VIRTUAL_ENV) {
  $pythonCommand = Join-Path $env:VIRTUAL_ENV 'Scripts/python.exe'
  $pythonPrefix = @('-s')
} elseif ($env:CONDA_PREFIX) {
  $pythonCommand = Join-Path $env:CONDA_PREFIX 'python.exe'
  $pythonPrefix = @('-s')
} else {
  $pythonCommand = $null
}

if (-not $OutRoot) { $OutRoot = Join-Path $projectPath 'logs' }
New-Item -ItemType Directory -Path $OutRoot -Force | Out-Null
$out = Join-Path (Resolve-Path -LiteralPath $OutRoot).ProviderPath ("system_{0}_{1}" -f (Get-Date -Format 'yyyyMMddTHHmmss'), [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $out | Out-Null
$utf8 = [Text.UTF8Encoding]::new($false)

function Write-CaptureText {
  param([string]$Name, [string]$Text)
  [IO.File]::WriteAllText((Join-Path $out $Name), $Text, $utf8)
}

function Invoke-CaptureCommand {
  param([string]$Command, [string[]]$Arguments, [string]$Name)
  $resolved = Get-Command $Command -ErrorAction SilentlyContinue | Select-Object -First 1
  if (-not $resolved) { return $false }
  try {
    # Windows PowerShell can treat native stderr as an error when redirected.
    $ErrorActionPreference = 'Continue'
    $global:LASTEXITCODE = 0
    $lines = & $resolved @Arguments 2>&1 | ForEach-Object { $_.ToString() }
    $code = $LASTEXITCODE
    if ($code -ne 0) {
      Write-CaptureText "$Name.error.txt" ("Exit code: $code`n" + ($lines -join "`n"))
      return $false
    }
    Write-CaptureText $Name (($lines -join "`n") + "`n")
    return $true
  } catch {
    Write-CaptureText "$Name.error.txt" $_.ToString()
    return $false
  }
}

function Invoke-CapturePython {
  param([string[]]$Arguments, [string]$Name)
  if (-not (Get-Command $pythonCommand -ErrorAction SilentlyContinue)) {
    Write-CaptureText "$Name.error.txt" "Selected Python launcher not found: $pythonCommand"
    return $false
  }
  return (Invoke-CaptureCommand $pythonCommand ($pythonPrefix + $Arguments) $Name)
}

Write-CaptureText 'note.txt' $Note
Write-CaptureText 'platform.txt' ([Environment]::OSVersion.VersionString + "`n")
if (Invoke-CaptureCommand git @('-C', $projectPath, 'rev-parse', 'HEAD') 'git_commit.txt') {
  $null = Invoke-CaptureCommand git @('-C', $projectPath, 'status', '--porcelain=v1') 'git_status.txt'
}
if (-not $pythonCommand) {
  Write-CaptureText 'python_version.txt.error.txt' 'No active Python environment. Supply -CondaEnv, -PythonExe or -UsePathPython.'
} elseif (Invoke-CapturePython @('--version') 'python_version.txt') {
  $null = Invoke-CapturePython @('-m', 'pip', 'freeze') 'requirements.txt'
  # A file avoids loss of embedded quotes in Windows PowerShell native arguments.
  $code = @'
import json
import os
import platform
import sys

print(json.dumps({
    "python": sys.version,
    "executable": sys.executable,
    "platform": platform.platform(),
    "prefix": sys.prefix,
    "conda_prefix": os.getenv("CONDA_PREFIX"),
    "virtual_env": os.getenv("VIRTUAL_ENV"),
}, indent=2))
'@
  $probe = Join-Path $out 'system_info_probe.py'
  Write-CaptureText 'system_info_probe.py' $code
  try {
    $null = Invoke-CapturePython @($probe) 'system_info.json'
  } finally {
    Remove-Item -LiteralPath $probe -ErrorAction SilentlyContinue
  }
}
if ($CondaEnv) {
  $null = Invoke-CaptureCommand $CondaExe @('env', 'export', '-n', $CondaEnv, '--from-history') 'environment.yml'
  $null = Invoke-CaptureCommand $CondaExe @('list', '-n', $CondaEnv, '--explicit') 'conda-explicit.lock'
} elseif ($env:CONDA_PREFIX -and -not $PythonExe -and -not $UsePathPython -and -not $env:VIRTUAL_ENV) {
  if ($CondaExe) {
    $null = Invoke-CaptureCommand $CondaExe @('env', 'export', '-p', $env:CONDA_PREFIX, '--from-history') 'environment.yml'
    $null = Invoke-CaptureCommand $CondaExe @('list', '-p', $env:CONDA_PREFIX, '--explicit') 'conda-explicit.lock'
  } else {
    Write-CaptureText 'conda.error.txt' 'Conda executable not found; supply -CondaExe to capture Conda metadata.'
  }
}
$null = Invoke-CaptureCommand nvidia-smi @() 'nvidia_smi.txt'
"Capture saved to $out"
