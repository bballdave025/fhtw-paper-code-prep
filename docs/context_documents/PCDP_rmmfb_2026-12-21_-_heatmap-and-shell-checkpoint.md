# Pre-Context-Document Prompt - RMMFB continuation

> Does this need to happen before a credible first result, or can it wait while compute runs?

## Current work

Project: RMMFB / Reused Manuscript Fragments in Bindings.

We are continuing from a Cygwin and \`formatting-pass\` checkpoint in the local \`fhtw-paper-code-prep\` checkout. The immediate research goal remains a credible local inference and heatmap result. Prompt polish and code-style work are parked unless they block that result.

## Upcoming context document

The next message will be:

\`LN_rmmfb_2026-12-21_ctx01_-_heatmap-and-shell-checkpoint.md\`

Repository location: \`fhtw-paper-code-prep/docs/context_documents/\`.

It records current checkout/worktree state, completed notebook/scaffold checks, pending email and validation steps, the exact Perl closing-marker scan and its last results, and prompt/style work that should remain parked.

## Instructions for the next response

- Begin with the exact blockquote above.
- Briefly acknowledge the loaded context.
- First check for new usage-related email from FamilySearch legal, Al Viera, or Keith Prisbrey, as Dave previously directed.
- Then resume one concrete scaffold or local-inference step based on the email check and saved tree/hash comparison.
- Do not claim scaffold idempotency, PowerShell checks, environment checks, inference, profiling, or SageMaker execution are verified unless the outputs are available.
- Preserve the existing modifications and untracked files. Do not clean, overwrite, commit, or run a style refactor without a task-specific instruction.
- Keep the exact Perl scan available for deferred marker review. Inspect matches in context and do not auto-edit them.

## Scope reminders

- Conda is not a chroot. Conda indicators are typically \`CONDA_PREFIX\` / \`CONDA_DEFAULT_ENV\`; activated \`venv\` indicators are \`VIRTUAL_ENV\` / \`VIRTUAL_ENV_PROMPT\`.
- Keep built-in environment-name prefixes enabled. Dave plans only to change the static label in both Bash files.
- \`settitlestring\` remains unfixed. See the [prompt reference note](https://github.com/bballdave025/rmmfb-private/blob/main/docs/dev_notes/NOTE_conda_venv_bash_prompt_and_terminal_titles_2026-12-21.md).
- A separate Code Style Guide LN and PCDP are worthwhile when that cross-repository work resumes, but do not precede the first credible RMMFB result.
- If marker review runs past its Pomodoro, leave a concise checkpoint in \`fhtw-paper-code-prep/docs/dev_notes/\` on \`main\` and return to the RMMFB trunk.

*End of PCDP.*
