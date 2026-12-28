# PowerShell Conda capture checkpoint — 2026-12-26

## Status

The shared MVP work remains on `mvp-lab-tools`. Review and commit the agreed changes when work resumes. No commit or PR was made at this checkpoint.

The sourced PowerShell `elapsed` helper worked in the user's terminal. System capture without an active environment encountered the Windows Store Python alias. Capturing a named Conda environment produced the Python version, pip freeze, Conda history export and explicit package list. The `system_info.json` probe failed because Windows PowerShell stripped embedded quotes from the Python command.

The capture script now runs the Python probe from a temporary file and removes it afterward. A Windows PowerShell 5.1 test with a named Conda environment produced valid JSON with the expected interpreter. The test's Git capture encountered the sandbox's repository ownership restriction.

## PowerShell and Conda

PowerShell activation requires Conda's shell integration. A batch file launched from PowerShell cannot modify the parent PowerShell environment. To initialize the current session without editing a profile, use the installed Conda executable.

```powershell
(& 'C:\ProgramData\miniconda3\Scripts\conda.exe' shell.powershell hook) |
  Out-String | Invoke-Expression
conda activate fhtw-paper-code-prep-test
python -c "import sys; print(sys.executable)"
```

For persistent integration, `conda.exe init powershell` writes initialization code to the PowerShell profile. Reopen PowerShell afterward. This profile change is optional and has been deferred.

Capture a named environment without activating it.

```powershell
.\bin\sys_capture.ps1 -Project . -CondaEnv fhtw-paper-code-prep-test `
  -CondaExe 'C:\ProgramData\miniconda3\Scripts\conda.exe'
```

Review generated logs for local paths and package URLs before sharing. Keep run logs out of the PR.

## Next review

- [x] Verify the capture JSON with Windows PowerShell 5.1 and a named environment.
- [ ] Review the shared tooling changes and complete clean heatmap environment checks.
- [ ] Review the outstanding Bash scaffold verification and PR 003 checklist.
- [ ] Stage only intended files and commit when ready.
- [ ] Negotiate the next session's deadlines with Dave and Anastasia on December 27. No deadlines are set yet.
- [ ] Keep the historical `vanillacnn` repair separate from the heatmap MVP checks.
