# PR 003 — After formatting, before MVP main complete

## Status

Working draft for review. GitHub assigns the PR number when a PR is opened. Confirm that it is 3 before finalizing the filename and links. PR #2 was previously merged.

## Formatting and MVP work completed

- [x] Preserve portable profiles and add Bash and PowerShell scaffold support.
- [x] Add notebook stubs, validation, and base Conda and pip specifications.
- [x] Add shared lab launchers and CIFAR and heatmap presets.
- [x] Add optional launcher copying to both scaffold scripts.
- [x] Add experiment dependency extras, Bash capture and elapsed timing.
- [x] Check both scaffold implementations for idempotence with all launcher presets.
- [x] Check launcher argument routing with mock Conda commands.
- [x] Prepare the generic ResNet-50 Grad-CAM and hash-verified batch pilot scripts.
- [x] Run synthetic pilot smoke tests. Official-weight inference remains unverified.
- [x] Record historical vanillacnn dependency issues in the separate dev note.

## MVP main completion checklist

- [ ] Open PR 3, confirm its number, review it and merge it to main after committing the formatting and shared tooling changes, including this note.
- [x] Add PowerShell system capture, selective tree and sourced elapsed helpers. Smoke-test on temporary fixtures.
- [x] Align Bash and PowerShell preset wrapper names and update scaffold references.
- [ ] Validate the heatmap environment and PyTorch imports in a clean target environment. Record resolved versions and limitations.
- [ ] Record the merged main commit as the experiment starting point.
- [ ] After confirming the PR number and merge commit, annotate the merged main commit with mvp-main-v1 and experiment-base-v1, then push those tags.
- [ ] Validate the base and experiment specifications in a clean environment and record any platform-specific limitations.

## Experiment baseline

Start each new experiment from the tagged MVP main commit. Create an experiment-specific branch before running the scaffold. Record the baseline commit and tag in the experiment README. The two annotated tags identify the same commit as the MVP release and the experiment starting point.

Use the scaffold's optional launcher copying when the experiment needs a local bin directory. It copies the shared launcher and, for a named preset, its wrapper. The pilot Python scripts remain in the repository's scripts directory unless copied deliberately. Additional template copying can wait until an experiment needs it.

## Next branch

Start the heatmap experiment from the merged MVP main. Prepare a separate PR 4 plan for experiment-specific changes and results. The pilot should use official default torchvision ResNet-50 weights and record the weight and source hashes. Run one local development image, then the same image and four more on SageMaker. Plan the full seven-eleven-less-seven run after the pilots succeed and cloud cost and access are confirmed.

Keep private images, manifests and outputs in approved private locations. Preserve the sealed test partition. Record actual results and failures as they occur.

## Time and review

The user will review bounded steps before further execution. Confirm the next session start and deadlines together. No real heatmap or SageMaker run has been completed in this work.
