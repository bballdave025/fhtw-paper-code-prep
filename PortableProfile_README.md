# Optional portable shell profiles

These profile helpers live in this repository. Pass `--include-portable-profiles` to `structure.sh` or `-IncludePortableProfiles` to `structure.ps1` to copy them into each experiment directory. This option defaults off, and no shell startup file is changed automatically.

## PowerShell

To load the helpers for the current session from the repository root:

```powershell
. .\portable_profile.ps1
```

For automatic loading, add a dot-source line for this repository path to `$PROFILE` yourself. The profile file can remain in the repository; it does not need to be copied to `$HOME`.

## Bash

From the repository root, load the helpers into the current shell with:

```bash
source ./.portable.bashrc
```

The Bash file sets aliases, functions, prompt-related variables, and may source the system `/etc/bash.bashrc`. Some optional user-specific helper-file imports are commented out; the color setup function can source `$HOME/.bballdave025_color4commands_set` if that file exists.

These are convenience profiles, not required dependencies for the experiments. Review the profile before sourcing it in a new environment.
