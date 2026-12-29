# PR 004 plan — Heatmaps locally and on SageMaker

**Scope** — Ruthlessly MVP RMMFB. Start from the merged MVP main baseline. Produce a traceable ResNet-50 Grad-CAM pilot, then the approved development runs. This is a plan, and unchecked items remain unverified.

Read the [launcher guide](NOTE_experiment_launcher_2026-12-29.md) and [continuation LN](../context_documents/LN_rmmfb_2026-12-29_ctx01_-_heatmaps-local-and-sagemaker.md).

## Baseline and permissions

- [x] PR 3 merged into main at `f712334`; baseline tags include `mvp-main-v1` and `experiment-base-v1` at the time of review.
- [x] `heatmap-pilot` tracks `origin/heatmap-pilot` and started at the merged baseline.
- [ ] Check current branch, clean status, baseline commit and tags before working. Preserve any local changes.
- [ ] Confirm the local development image and five-image cloud selection against the private manifest and separate permissions for local processing, restricted cloud processing, display and sharing. Record approval and exclusions privately.
- [ ] Confirm the 704-image seven-eleven-less-seven development cohort against the private manifest. The sealed test set stays untouched. If permissions limit the cohort, report the actual eligible count and exclusions.
- [ ] Keep raw images, paths, manifests, identifying metadata, credentials and unapproved visualizations outside this public repository.

## Local smoke test

- [ ] Create or select the Python 3.10 shared environment. Run `pip check`, `validate_env.py` and PyTorch/torchvision imports. Record versions and commit.
- [ ] Obtain the official `ResNet50_Weights.DEFAULT` weights through an approved route. Record resolved weight identifier and full SHA-256. Confirm preprocessing and device.
- [ ] Run `run_heatmap_pilot.py` with one authorized development image and a new output directory. Verify `model_input.png`, `gradcam.png`, `overlay.png`, `report.json` and `pilot_index.json`.
- [ ] Inspect the actual center crop and heatmap locally. Record failures and note that the target is the predicted ImageNet class. A heatmap alone does not establish reuse detection.
- [ ] Check repeatability on the same image and weights, allowing for device-dependent numeric differences.

## Pilot command pattern

Set the variables to approved local paths and a verified official weights file. The manifest is a private TSV with §partition§, §staged_path§ and §sha256§ columns. Select a development manifest with the desired approved rows. The output directory must not already exist.

~~~powershell
$Stage = $env:RMMFB_STAGE_ROOT
$Manifest = $env:RMMFB_MANIFEST
$Weights = $env:RESNET50_WEIGHTS
$FirstHash = $env:RMMFB_FIRST_SHA256
$Out = $env:RMMFB_PILOT_OUTPUT
if (-not ($Stage -and $Manifest -and $Weights -and $FirstHash -and $Out)) {
  throw 'Set the approved paths and first image hash before running.'
}
conda run --no-capture-output -n imagenet-heatmaps python scripts/run_heatmap_pilot.py `
  --stage-root $Stage --manifest $Manifest --weights-file $Weights `
  --first-sha256 $FirstHash --output-dir $Out --count 1 --device cpu
if ($LASTEXITCODE -ne 0) { throw 'Pilot failed.' }
~~~

~~~bash
: "${RMMFB_STAGE_ROOT:?}" "${RMMFB_MANIFEST:?}" "${RESNET50_WEIGHTS:?}" "${RMMFB_FIRST_SHA256:?}" "${RMMFB_PILOT_OUTPUT:?}"
conda run --no-capture-output -n imagenet-heatmaps python scripts/run_heatmap_pilot.py \
  --stage-root "$RMMFB_STAGE_ROOT" --manifest "$RMMFB_MANIFEST" \
  --weights-file "$RESNET50_WEIGHTS" --first-sha256 "$RMMFB_FIRST_SHA256" \
  --output-dir "$RMMFB_PILOT_OUTPUT" --count 1 --device cpu
~~~

For the cloud pilot, use a separately approved manifest, new output directory, §--count 5§ and the same first hash. Use §--device cuda§ only after verifying GPU availability. The runner takes the first eligible rows after the specified first image, so curate the manifest before running. Alternatively, §--allow-download§ permits fetching official weights when absent. Use it only when approved.

## SageMaker pilot

- [ ] Review permissions, region, execution role, storage access, retention, instance type, estimated cost and shutdown procedure before starting paid compute.
- [ ] Prepare an authorized private manifest and stage only approved development inputs. Verify hashes and use the same first image as the local pilot plus four distinct approved images.
- [ ] Record code commit, dependencies, resolved weights, device and runtime. Run the five-image pilot in the approved environment.
- [ ] Verify five completed records, expected artifacts, same first source hash and weights hash. Compare local and cloud outputs with appropriate numeric tolerance.
- [ ] Record cost and shut down compute. Stop here if the pilot fails or permissions are unclear.

## Seven-eleven-less-seven

- [ ] Reconcile the planned 711 minus 7 equals 704 development images with the approved manifest. Check unique hashes, paths, exclusions and no sealed-test overlap.
- [ ] Run the approved cohort in bounded batches with separate new output directories. The current runner rejects existing output directories and has no resume flag.
- [ ] Reconcile completed hashes, failures and duplicates against the manifest. Retry only missing items with a new approved manifest and output directory.
- [ ] Summarize coverage, timing, failures, weight identity and representative authorized observations. Preserve private outputs and stop compute.

## Transfer learning and development heatmaps

- [ ] Define binary or chosen ontology targets and train/dev splits with Dave. Group by binding/source where possible to prevent leakage. Preserve the sealed test.
- [ ] Record preprocessing, seeds, class balance, training budget and metric choices before training.
- [ ] Train a frozen-backbone ResNet-50 head first. Consider limited unfreezing only if justified by development results and budget.
- [ ] Record training curves, checkpoints, selected epoch, validation loss, precision, recall, F1 and confusion matrix where applicable.
- [ ] Generate development Grad-CAMs for the trained RMMFB target class. The current ImageNet pilot does not implement this training or target selection.
- [ ] Review errors and representative examples under the relevant display permissions. Avoid interpreting saliency as proof of a causal feature.
- [ ] Record reproducibility details, limitations, cost and any incomplete work in the next LN and PR 4 description.

## Optional after the core run

- [ ] Begin a small approved in-the-wild inference/search pilot with provenance and review status. Treat rankings as candidates for human review.
- [ ] Defer broad search, additional architectures, resolution sweeps and new rights investigations until explicitly scoped.
