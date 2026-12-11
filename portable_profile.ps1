# portable_profile.ps1
# A portable PowerShell profile you can dot-source from any host profile.
# Provides timestamp, execution policy, sudo, and brightness helpers.

function Test-IsAdmin {
  try {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($id)
    return $principal.IsInRole(
      [Security.Principal.WindowsBuiltinRole]::Administrator
    )
  }
  catch {
    return $false
  }
  finally {
  }
  ##endof:  try/catch/finally (admin check)
} ##endof:  Test-IsAdmin

function Get-Timestamp {
  $epoch = [int64]([DateTimeOffset]::Now.ToUnixTimeSeconds())
  $iso = (Get-Date).ToString("yyyy-MM-dd'T'HHmmsszzz") -replace ":", ""
  return "${epoch}_${iso}"
} ##endof:  Get-Timestamp

Set-Alias timestamp Get-Timestamp
Set-Alias ttdate Get-Timestamp

function Get-IsoTimestampCompact {
  $epoch = [int64]([DateTimeOffset]::Now.ToUnixTimeSeconds())
  $iso = (Get-Date).ToString("yyyyMMdd'T'HHmmsszzz") -replace ":", ""
  return "${epoch}_${iso}"
} ##endof:  Get-IsoTimestampCompact

Set-Alias iso-timestamp Get-IsoTimestampCompact
Set-Alias ts_iso_compact Get-IsoTimestampCompact
Set-Alias ts_iso_short Get-IsoTimestampCompact

function Get-IsoTimestampWeb {
  $epoch = [int64]([DateTimeOffset]::Now.ToUnixTimeSeconds())
  $iso = (Get-Date).ToString("yyyy-MM-dd'T'HH:mm:sszzz")
  return "${epoch}_${iso}"
} ##endof:  Get-IsoTimestampWeb

Set-Alias ts_iso_webby Get-IsoTimestampWeb
Set-Alias ts_iso_long Get-IsoTimestampWeb

function Get-IsoOnlyShort {
  (Get-Date).ToString("yyyyMMdd'T'HHmmsszzz") -replace ":", ""
} ##endof:  Get-IsoOnlyShort

Set-Alias iso-only-timestamp-short Get-IsoOnlyShort

function Get-IsoOnlyLong {
  (Get-Date).ToString("yyyy-MM-dd'T'HH:mm:sszzz")
} ##endof:  Get-IsoOnlyLong

Set-Alias iso-only-timestamp-long Get-IsoOnlyLong

function Use-SessionPolicy {
  $policyMessage = (
    "Setting execution policy for THIS PowerShell process only: Bypass"
  )
  Write-Host $policyMessage -ForegroundColor Cyan
  Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
} ##endof:  Use-SessionPolicy

function Use-StrictPolicy {
  if (-not (Test-IsAdmin)) {
    Write-Warning (
      "Use-StrictPolicy changes system/user policy; re-run PowerShell " +
      "as Administrator."
    )
    return
  } ##endof:  if admin check fails

  $policyMessage = (
    "Setting LocalMachine policy to AllSigned (requires Administrator)..."
  )
  Write-Host $policyMessage -ForegroundColor Yellow
  Set-ExecutionPolicy -Scope LocalMachine -ExecutionPolicy AllSigned -Force
} ##endof:  Use-StrictPolicy

function Use-UserRemoteSigned {
  if (-not (Test-IsAdmin)) {
    Write-Host (
      "CurrentUser scope does not require Admin; proceeding..."
    ) -ForegroundColor Cyan
  } ##endof:  if not administrator

  Write-Host (
    "Setting CurrentUser policy to RemoteSigned..."
  ) -ForegroundColor Yellow
  Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
} ##endof:  Use-UserRemoteSigned

function sudo {
  param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$FilePath,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Arguments
  )

  if ($Arguments) {
    $argumentLine = $Arguments -join ' '
  }
  else {
    $argumentLine = ""
  } ##endof:  if command arguments supplied

  Write-Host "Elevating: $FilePath $argumentLine" -ForegroundColor Cyan
  Start-Process -FilePath $FilePath -ArgumentList $argumentLine -Verb RunAs
} ##endof:  sudo

function sudo-pwsh {
  $currentLocation = (Get-Location).Path
  $processParameters = @{
    FilePath = "powershell.exe"
    ArgumentList = @(
      "-NoExit",
      "-Command",
      "Set-Location -LiteralPath '$currentLocation'"
    )
    Verb = "RunAs"
  }
  Start-Process @processParameters
} ##endof:  sudo-pwsh

function Set-Brightness {
  param(
    [Parameter(Mandatory = $true)]
    [ValidateRange(0, 100)]
    [int]$Percent
  )

  try {
    $queryParameters = @{
      Namespace = "root/WMI"
      Class = "WmiMonitorBrightnessMethods"
      ErrorAction = "Stop"
    }
    $methods = Get-WmiObject @queryParameters
    foreach ($method in $methods) {
      $method.WmiSetBrightness(1, [byte]$Percent) | Out-Null
    } ##endof:  for each WMI brightness method
    Write-Host "Brightness set to $Percent%." -ForegroundColor Green
  }
  catch {
    Write-Warning (
      "Could not set brightness via WMI (external monitor? vendor driver?). " +
      "Try Windows Mobility Center or OEM utility."
    )
  }
  finally {
  }
  ##endof:  try/catch/finally (set brightness)
} ##endof:  Set-Brightness (initial WMI implementation)

function Dim-ForReading {
  Set-Brightness -Percent 30
} ##endof:  Dim-ForReading

function Max-Brightness {
  Set-Brightness -Percent 100
} ##endof:  Max-Brightness

Set-Alias ll Get-ChildItem
Set-Alias grep Select-String
Set-Alias which Get-Command

Write-Host (
  "Loaded portable_profile.ps1  -  " +
  (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
) -ForegroundColor Gray

# Added by setup-win-start: Night Light & brightness helpers
function Open-NightLightSettings {
  Start-Process "ms-settings:nightlight"
} ##endof:  Open-NightLightSettings

function Set-Brightness {
  param(
    [ValidateRange(0, 100)]
    [int]$Percent
  )

  try {
    $queryParameters = @{
      Namespace = "root/WMI"
      Class = "WmiMonitorBrightnessMethods"
      ErrorAction = "Stop"
    }
    $methods = Get-WmiObject @queryParameters
    [void]$methods.WmiSetBrightness(1, $Percent)
  }
  catch {
    Write-Warning (
      "WMI brightness unavailable; if Twinkle Tray is installed, " +
      "attempting that."
    )
    $trayCommand = Get-Command "Twinkle Tray.exe" -ErrorAction SilentlyContinue
    if ($trayCommand) {
      Start-Process $trayCommand.Path "--percent=$Percent"
    } ##endof:  if Twinkle Tray is available
  }
  finally {
  }
  ##endof:  try/catch/finally (set brightness with fallback)
} ##endof:  Set-Brightness (WMI and Twinkle Tray implementation)
