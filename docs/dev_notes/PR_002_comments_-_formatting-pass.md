# Formatting pass and lab tools — PR comments

## PR numbering

This filename preserves the requested working label. [PR #2](https://github.com/bballdave025/fhtw-paper-code-prep/pull/2), “Simplify RMMFB MVP scaffold,” was merged on 2026-09-18. GitHub will assign a new number to the next PR. Rename this note to match that number when preparing the PR.

## Formatting pass completed

- [x] Preserve the portable Bash and PowerShell profiles.
- [x] Add Bash and PowerShell scaffolding, portable-profile copying, notebook stubs and environment validation.
- [x] Add base Conda and pip specifications and check the Windows Conda environment.
- [x] Record the heatmap and shell checkpoint and deferred work.
- [x] Verify four JSON notebooks and scaffold idempotence using tree and SHA-256 snapshots in the earlier PowerShell and Cygwin runs.

## Lab tools completed on `mvp-lab-tools`

- [x] Add shared Bash and PowerShell launchers and CIFAR and heatmap presets.
- [x] Add optional launcher copying to both scaffold scripts without overwriting existing files.
- [x] Add experiment extras and document platform-specific lock generation.
- [x] Add elapsed timing and Bash system capture helpers.
- [x] Leave sprint-specific backup, first-line repair and local header scripts out of the MVP.
- [x] Check shell syntax, launcher argument routing with mock Conda, and scaffold idempotence for all three presets.
- [x] Prepare a hash-verified, development-only ResNet-50 Grad-CAM pilot runner.
- [ ] Run the pilot with official default weights. The checked local cache lacked the weights.
- [ ] Validate a clean heatmap environment and generate a real platform lock.
- [ ] Add PowerShell system capture and selective tree tools if time permits.
- [ ] Review staged and unstaged changes, commit, and open the PR.

## Proposed priorities

1. Review the formatting and launcher changes and open the PR when the user starts the session.
2. Obtain the official weights and run one local development image. Record the source and weight hashes and outputs privately.
3. Validate SageMaker role, region, private input and output, instance choice and cost. Run the same image plus four more.
4. Review results and negotiate scope at 20:00 Mountain time. Stop by 22:00 unless a new deadline is agreed.
5. Complete PowerShell capture and tree tools if time remains.

## Timebox

The preparation branch was created on 2026-12-26 at 11:34 Mountain time. The proposed work session has not started. On the user's return, record a fresh start time and set the branch target at 90 minutes, with a two-hour cap and three planned pomodoro sessions. Set the local and cloud milestones after the new time check. Home emergencies take priority.

After the merge, verify the PR number and create the next numbered plan. Keep private images, heatmaps, manifests and cloud credentials outside this public repository.
