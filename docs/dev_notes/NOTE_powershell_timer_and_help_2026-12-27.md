# PowerShell timer and help checkpoint - 2026-12-27

## Changes

The timer now preserves the existing state on a duplicate start and emits one warning. Checking or stopping a missing timer produces a short warning. Invalid or future state files are preserved for inspection. Unexpected I/O errors produce a warning. The warning cases return to the prompt without terminating the session.

The capture and selective-tree scripts now accept -Help, -h and --help. The lab launcher accepts the same forms, including through its preset wrappers. Help exits before capture or launch.

## Verification

Windows PowerShell 5.1 temporary-fixture checks passed for timer start, duplicate start without overwrite, check, stop, missing state, invalid state preservation, and help for capture, tree and the three launchers. A capture without an active environment wrote the expected skipped-Python diagnostic.

The user's named Conda capture produced valid system_info.json. Review generated logs before sharing and keep them out of the PR.

## Commands

From the repository root:

~~~powershell
. .\bin\helpers.ps1
elapsed --help
elapsed --start
elapsed --check
elapsed --stop

.\bin\sys_capture.ps1 -Help
.\bin\dwb_selective_tree.ps1 --help
.\bin\start_lab.ps1 --help
~~~

## TODO

- [ ] Dave to review the commands in his own PowerShell session.
- [ ] Review the PR 003 checklist and stage intended files before committing.
- [ ] Finish any outstanding clean heatmap environment and Bash scaffold checks within the next agreed work session. The previous Bash scaffold test encountered a temporary-directory permission error.
- [ ] Negotiate further deadlines with Anastasia. No new deadline has been set.
