# Display a directory tree. Include/exclude entries are directory names or
# slash-separated paths relative to the root. Directory links are not followed.
[CmdletBinding()]
param(
  [string]$Path = '.',
  [string[]]$IncludeDirs = @(),
  [string[]]$ExcludeDirs = @(),
  [switch]$IncludeHidden,
  [switch]$NoReport,
  [Alias('h')][switch]$Help
)

if ($Help -or $Path -in '--help', '-help', '-h') {
  @(
    'Usage: dwb_selective_tree.ps1 [-Path DIR] [-IncludeDirs NAMES | -ExcludeDirs NAMES]'
    '       [-IncludeHidden] [-NoReport] [-Help]'
    ''
    'Directory filters accept names or root-relative paths. Links are not followed.'
    'Use -Help, -h or --help to show this message.'
  ) -join [Environment]::NewLine
  return
}

$ErrorActionPreference = 'Stop'
if ($IncludeDirs.Count -and $ExcludeDirs.Count) { throw 'Choose IncludeDirs or ExcludeDirs.' }
$root = Get-Item -LiteralPath $Path -Force
if (-not $root.PSIsContainer) { throw "Not a directory: $Path" }
$include = @($IncludeDirs | ForEach-Object { $_.Replace('\', '/').Trim('/') })
$exclude = @($ExcludeDirs | ForEach-Object { $_.Replace('\', '/').Trim('/') })
$counts = @{ Directories = 0; Files = 0 }

function Show-TreeChildren {
  param([string]$Directory, [string]$Relative, [string]$Prefix, [bool]$Selected)

  $parameters = @{ LiteralPath = $Directory; ErrorAction = 'Stop' }
  if ($IncludeHidden) { $parameters.Force = $true }
  try { $children = @(Get-ChildItem @parameters | Sort-Object Name) }
  catch { Write-Warning "Cannot read ${Directory}: $_"; return }

  $visible = @(foreach ($child in $children) {
    $rel = if ($Relative) { "$Relative/$($child.Name)" } else { $child.Name }
    if ($child.PSIsContainer -and ($exclude -contains $child.Name -or $exclude -contains $rel)) { continue }
    $match = $Selected -or ($include -contains $child.Name) -or ($include -contains $rel)
    $ancestor = @($include | Where-Object { $_.StartsWith("$rel/", [StringComparison]::OrdinalIgnoreCase) }).Count -gt 0
    if ($child.PSIsContainer -and -not ($match -or $ancestor)) { continue }
    if (-not $child.PSIsContainer -and -not $Selected -and $Relative) { continue }
    [pscustomobject]@{ Item = $child; Relative = $rel; Selected = $match }
  })

  for ($i = 0; $i -lt $visible.Count; $i++) {
    $entry = $visible[$i]
    $last = $i -eq $visible.Count - 1
    $branch = if ($last) { '`-- ' } else { '|-- ' }
    $nextPrefix = $Prefix + $(if ($last) { '    ' } else { '|   ' })
    $child = $entry.Item
    if ($child.PSIsContainer) {
      $counts.Directories++
      $isLink = ($child.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0
      $suffix = if ($isLink) { '/ [link]' } else { '/' }
      "$Prefix$branch$($child.Name)$suffix"
      if (-not $isLink) { Show-TreeChildren $child.FullName $entry.Relative $nextPrefix $entry.Selected }
    } else {
      $counts.Files++
      "$Prefix$branch$($child.Name)"
    }
  }
}

$root.FullName
Show-TreeChildren $root.FullName '' '' ($include.Count -eq 0)
if (-not $NoReport) { "`n$($counts.Directories) directories, $($counts.Files) files" }
