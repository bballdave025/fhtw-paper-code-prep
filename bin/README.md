# Lab and capture tools

Run `bin/start_lab.sh --help` or `bin/start_lab.ps1 --help` for options. A bare `--use-launcher` selects the default CIFAR preset. The named presets are `cifar` and `heatmap`. Override the environment, working directory and port with `--launch-env`, `--launch-dir` and `--launch-port`. Kernel registration and browser suppression are opt-in.

The preset wrappers are `start_cifar_lab.sh`, `start_heatmap_lab.sh`, `start_cifar_lab.ps1` and `start_heatmap_lab.ps1`. The heatmap preset is provisional until the experiment and its environment are validated. The launchers require Conda and JupyterLab in the selected environment.

From the repository root, source `. ./bin/helpers.sh` in Bash or dot-source `. .\bin\helpers.ps1` in PowerShell. In Bash use `elapsed --start`, `elapsed --check` and `elapsed --stop`. In PowerShell use `elapsed -Start`, `elapsed -Check` and `elapsed -Stop`. PowerShell also accepts the double-hyphen forms. Use `elapsed -Help` or `elapsed --help` in PowerShell for usage. Set `ELAPSED_STATE_FILE` to isolate timers. The default timer location is the shell platform's temporary directory.

Use `bin/sys_capture.sh --project .` or `.\bin\sys_capture.ps1 -Project .` in the active environment to record run metadata. Review the output before sharing, especially package URLs and local paths.

Both capture scripts support selecting a named Conda environment without activating it, selecting a Python executable, or explicitly opting into Python on PATH. By default they use an active virtual environment or Conda prefix and skip Python when neither is active. Choose only one Python selection option.

```bash
bin/sys_capture.sh --help
bin/sys_capture.sh --project . --conda-env fhtw-base --conda-exe /path/to/conda
bin/sys_capture.sh --project . --python-exe /path/to/python
bin/sys_capture.sh --project . --use-path-python
```

The Bash options `--out-root` and `--note` correspond to PowerShell's `-OutRoot` and `-Note`. A capture can contain `.error.txt` files for unavailable or failed probes. Review those files before treating the snapshot as complete.

Use `.\bin\dwb_selective_tree.ps1 -Path . -ExcludeDirs '.git','logs'` for a selective listing. Include and exclude lists accept directory names or root-relative paths. Use `-IncludeDirs` to expand selected directories and `-IncludeHidden` to show hidden entries. Directory links are displayed without being followed.

## PowerShell capture and Conda

`sys_capture.ps1` uses the active virtual environment or Conda prefix by default. Without either, it records that Python capture was skipped. It does not silently select the Windows Store Python alias. Use `-PythonExe` for an explicit interpreter or `-UsePathPython` to opt into the first Python on PATH.

To capture a named Conda environment without activating it or initializing PowerShell, supply the Conda executable if it is not already discoverable.

```powershell
.\bin\sys_capture.ps1 -Project . -CondaEnv fhtw-paper-code-prep-test `
  -CondaExe 'C:\ProgramData\miniconda3\Scripts\conda.exe'
```

Alternatively, initialize PowerShell once with `conda init powershell` using the full path to `conda.exe` if necessary, then open a new PowerShell session and activate the environment. Conda writes shell initialization code to the PowerShell profile. To initialize only the current session, run the Conda PowerShell hook.

```powershell
& 'C:\ProgramData\miniconda3\Scripts\conda.exe' init powershell
# Or, for the current session only
(& 'C:\ProgramData\miniconda3\Scripts\conda.exe' shell.powershell hook) |
  Out-String | Invoke-Expression
conda activate fhtw-paper-code-prep-test
.\bin\sys_capture.ps1 -Project .
```

A batch file cannot activate Conda in its parent PowerShell session. The process-scoped execution policy applies only to that PowerShell process. Use your installation's actual Conda path.

For the complete scaffold, launcher options and troubleshooting workflow, see the [experiment launcher guide](../docs/dev_notes/NOTE_experiment_launcher_2026-12-29.md).
