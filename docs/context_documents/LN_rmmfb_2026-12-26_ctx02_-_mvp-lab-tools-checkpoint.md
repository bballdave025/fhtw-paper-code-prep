# Continuation context — MVP lab tools

## State

The local `mvp-lab-tools` branch was created from `formatting-pass` on 2026-12-26. Existing staged and unstaged work was preserved. The broader work session has not started.

The branch includes shared lab launchers, CIFAR and heatmap presets, scaffold copy options, experiment dependency extras and Bash capture and timing tools. Both scaffold implementations passed tree and hash idempotence checks for default, CIFAR and heatmap. Launcher argument routing was checked with a mock Conda command.

## Heatmap pilot

The scripts in `scripts/` implement standard Grad-CAM with torchvision ResNet-50's default ImageNet weights. The batch runner selects only development rows and checks hashes. A synthetic model smoke test passed. A real local attempt stopped because the official weights were absent from the checked cache. No real heatmap or SageMaker result exists yet.

Keep images, manifests and outputs private. Preserve the sealed test partition. Use the same source hash for the first local and cloud image, then add four development images for the cloud pilot. Record the weights hash and environment versions.

## Next session

- Record a fresh start time after the user returns. Plan three pomodoros, target 90 minutes for branch work and cap it at two hours.
- Review the staged and unstaged formatting and lab changes, then prepare the PR. PR #2 is already merged, so use the number GitHub assigns.
- Obtain official weights and run the local pilot. The proposed local milestone was 17:00 and must be renegotiated after the next time check.
- Confirm private SageMaker input and output, execution role, region, instance and budget before running five images. Review at 20:00 and stop by 22:00 unless the user sets a new schedule.
- Leave PowerShell capture and selective tree tools until the other work is complete.

See `docs/dev_notes/NOTE_lab_launchers_and_heatmap_pilot_2026-12-26.md` for commands and limitations.
