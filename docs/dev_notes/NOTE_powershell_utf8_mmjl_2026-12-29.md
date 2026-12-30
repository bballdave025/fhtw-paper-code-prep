# Read MMJL logs as UTF-8 in Windows PowerShell 5.1

Verified on 2026-12-29 with the preprocessing output from notebook 00 in the `imagenet-heatmaps` environment. The Markdown and HTML timelines displayed the middle dot correctly. PowerShell's `type` alias for `Get-Content` displayed `Â·` instead.

## Quick fix for the current session

Set the default for `Get-Content` only. This also applies to `type`.

```powershell
$PSDefaultParameterValues['Get-Content:Encoding'] = 'utf8'
```

With `RMMFB_LAB` set to the private lab root, read the original capture again. The sequence number below belongs to the first run. Choose the corresponding file if your log has a different sequence.

```powershell
Get-Content -Path "$env:RMMFB_LAB\logs\mmjl\jupy_log_00_environment\artifacts\000005_*_preprocessing-stdout.txt"
```

The same file produced these two readings.

**Before**

```text
PyTorch 2.3.1+cpu Â· TorchVision 0.18.1+cpu Â· NumPy 1.25.2
```

**After**

```text
PyTorch 2.3.1+cpu · TorchVision 0.18.1+cpu · NumPy 1.25.2
CUDA available False
IMAGENET1K_V2 · 1000 classes · (1, 3, 224, 224)
```

The final line also rendered correctly as `P01 PASS · environment and entry points verified`. No file conversion or notebook rerun was needed.

## Why it happened

MMJL writes UTF-8 text without a byte-order mark (BOM). Windows PowerShell 5.1 can fall back to the system ANSI code page when reading such a file. The UTF-8 bytes `C2 B7` represent one middle dot (`U+00B7`). Windows-1252 decodes those bytes separately as `Â` and `·`. Changing the read encoding fixed the display while preserving the original bytes.

## Choose the scope

- **One file or a shared script.** Specify the encoding explicitly so the command works independently of the reader's profile.

```powershell
Get-Content -Encoding UTF8 -Path "$env:RMMFB_LAB\logs\mmjl\jupy_log_00_environment\artifacts\000005_*_preprocessing-stdout.txt"
```

- **Current session.** Use the assignment above. An explicit `-Encoding` on an individual command takes precedence.
- **Future sessions.** If most of your files are UTF-8, add the same assignment to the PowerShell profile identified by `$PROFILE`. Sessions launched with `-NoProfile` skip this setting.
- **Writing files.** This preference changes reading only. Windows PowerShell 5.1 writes a BOM with `-Encoding UTF8`. PowerShell 7 defaults to UTF-8 without a BOM. Avoid rewriting a good artifact to correct a display issue.

## References

- [Microsoft Learn · Character encoding in PowerShell](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_character_encoding?view=powershell-5.1)
- [Microsoft Learn · Default parameter values](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_parameters_default_values?view=powershell-5.1)
- [Related Windows environment checks](NOTE_heatmap_environment_isolation_2026-12-29.md)
