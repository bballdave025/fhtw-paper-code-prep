# PR 003 — Establish the MVP main and shared experiment tools

## Summary

- Establish a shared PyTorch and Jupyter environment with Conda and pip specifications. Keep historical TensorFlow dependencies in separate CIFAR-10 specifications.
- Extend the Bash and PowerShell scaffolds with optional notebook stubs, portable profiles and lab launcher copying. Preserve existing files when rerunning the scaffold.
- Add shared lab launchers, environment selection, system capture, elapsed timing and PowerShell selective tree tools. Keep experiment-specific exploration in notebooks.
- Include the shared ResNet-50 Grad-CAM and hash-verified pilot runner. Keep private images, manifests and generated results outside the public repository.
- Document launcher behavior, environment setup, historical vanillacnn dependency issues and the experiment baseline workflow.

## Validation

- [x] Record earlier scaffold idempotence and mock launcher-routing checks on temporary fixtures.
- [ ] Repeat the Bash scaffold checks on the target Linux platform after the temporary-directory permission issue.
- [x] Smoke-test PowerShell timer and help behavior, including missing and invalid timer state.
- [x] Smoke-test the pilot with synthetic inputs.
- [ ] Record the clean base and heatmap environment checks, including pip check and PyTorch imports, for the target platform.
- [ ] Record any remaining platform limitations. Linux and SageMaker execution remain to be validated.

## Scope and follow-up

The shared launcher copies are optional. Pilot scripts remain under the repository's scripts directory. Automatic experiment-template copying and historical per-notebook shell, PowerShell and CMD placeholders are deferred. The historical normalize_eol.py remains in the CIFAR branch history. Repository line-ending policy is maintained in .gitattributes.

The heatmap experiment will start from the merged MVP main on its own branch. PR 4 should record the official-weight local pilot, the five-image SageMaker pilot and subsequent decisions about the full development set. Preserve the sealed test partition and keep private inputs and outputs in approved locations.

After merge, record the merge commit and add the annotated tags `mvp-main-v1` and `experiment-base-v1` to that commit. Confirm the actual GitHub PR number before finalizing the document name.
