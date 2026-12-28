# Dot-source this file to use elapsed in the current PowerShell session.
function elapsed {
  [CmdletBinding()]
  param(
    [Parameter(Position = 0)]
    [ValidateSet('--start', '-s', '--check', '-c', '--status', '--stop', '-p', '--help', '-h')]
    [string]$Action,
    [Alias('s')][switch]$Start,
    [Alias('c')][switch]$Check,
    [switch]$Status,
    [Alias('p')][switch]$Stop,
    [Alias('h')][switch]$Help
  )

  if ($PSBoundParameters.Count -gt 1) {
    Write-Warning 'Choose one elapsed action. Use elapsed -Help for usage.'
    return
  }
  if ($Start) { $Action = '--start' }
  elseif ($Check -or $Status) { $Action = '--check' }
  elseif ($Stop) { $Action = '--stop' }
  elseif ($Help -or -not $Action) { $Action = '--help' }

  if ($Action -in '--help', '-h') {
    @(
      'Usage: elapsed -Start|-Check|-Status|-Stop|-Help'
      '  -Start, -s    Start a timer; preserve an existing timer. Also --start.'
      '  -Check, -c    Show elapsed time. Also --check.'
      '  -Status       Same as -Check. Also --status.'
      '  -Stop, -p     Show elapsed time and remove the state. Also --stop.'
      '  -Help, -h     Show this help. Also --help.'
      ''
      'Dot-source bin/helpers.ps1 first. Set ELAPSED_STATE_FILE to isolate timers.'
      'The default state file is .elapsed_timer in the temporary directory.'
    ) -join [Environment]::NewLine
    return
  }

  $stateFile = if ($env:ELAPSED_STATE_FILE) { $env:ELAPSED_STATE_FILE } else { Join-Path ([IO.Path]::GetTempPath()) '.elapsed_timer' }
  try {
    $stateFile = [IO.Path]::GetFullPath($stateFile)
    $now = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    if ($Action -in '--start', '-s') {
      try {
        $stream = [IO.File]::Open($stateFile, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
      } catch {
        if ([IO.File]::Exists($stateFile)) {
          Write-Warning "Timer already running. Use elapsed -Check or elapsed -Stop. State file: $stateFile"
          return
        }
        throw
      }
      try {
        $bytes = [Text.Encoding]::ASCII.GetBytes($now.ToString([Globalization.CultureInfo]::InvariantCulture))
        $stream.Write($bytes, 0, $bytes.Length)
      } finally { $stream.Dispose() }
      'Started'
      return
    }
    if (-not [IO.File]::Exists($stateFile)) {
      Write-Warning "No timer running. Use elapsed -Start. State file: $stateFile"
      return
    }
    $raw = [IO.File]::ReadAllText($stateFile).Trim()
    [long]$start = 0
    if (-not [long]::TryParse($raw, [ref]$start) -or $start -lt 0) {
      Write-Warning "Invalid timer state; file preserved: $stateFile"
      return
    }
    $seconds = $now - $start
    if ($seconds -lt 0) {
      Write-Warning "Timer starts in the future; file preserved: $stateFile"
      return
    }
    $days = [math]::Floor($seconds / 86400)
    $hours = [math]::Floor(($seconds % 86400) / 3600)
    $minutes = [math]::Floor(($seconds % 3600) / 60)
    $remainder = $seconds % 60
    if ($Action -in '--stop', '-p') { [IO.File]::Delete($stateFile) }
    '{0} ({1}d {2:00}:{3:00}:{4:00})' -f $seconds, $days, $hours, $minutes, $remainder
  } catch {
    Write-Warning "Timer operation failed for ${stateFile}: $($_.Exception.Message)"
  } ##endof: timer operations
} ##endof: elapsed
