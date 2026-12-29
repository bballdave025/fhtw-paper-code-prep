*BEGIN: Context Document Header*

# CONTEXT DOCUMENT - Heatmaps locally and on SageMaker

## Project

**Name:** RMMFB / Reused Manuscript Fragments in Bindings  
**Description:** Computer-vision research on reused manuscript material in historical bindings.  
**Prepared at:** 1798560588_2026-12-29T09:09:48-0700  
**IANA timezone:** America/Denver  
**Continued from chat:** RMMFB Big Boss kamMA — MVP and heatmap continuation (exact session title not recorded)

**Also involving**
- Shared experiment launcher and PR 004
- Separate rights workstreams and research contacts

*ENDOF: Context Document Header*

## Intent for this context

Resume the Ruthlessly MVP RMMFB heatmap work in a fresh chat. Aim for a local single-image pilot, a matching five-image SageMaker pilot, then the approved seven-eleven-less-seven development cohort and a bounded transfer-learning experiment.

## Usage instructions

Read the [PCDP](PCDP_rmmfb_2026-12-29_-_heatmaps-local-and-sagemaker.md), [PR 004 plan](../dev_notes/PR_004_plan_heatmaps_locally_and_sagemaker.md) and [launcher guide](../dev_notes/NOTE_experiment_launcher_2026-12-29.md). Check live Git status before editing. Work in bounded batches, report consequential choices and let Dave review them. Preserve existing changes. Keep raw data, manifests, identifying paths, rights evidence and cloud credentials out of public commits.

## Baseline and implementation

- PR 3 is merged. At preparation, main and heatmap-pilot both pointed to f71233485b568e0f09294de3f3e0815972ee8a15. The experiment branch tracked origin/heatmap-pilot and the working tree was clean. Tags included mvp-main-v1 and experiment-base-v1. Recheck rather than assuming these remain current.
- The shared launcher, shell helpers, system capture, scaffold scripts, environment files and environment validator are present. See the launcher guide for options and shell examples.
- scripts/run_heatmap_pilot.py selects development rows from a TSV, verifies staged image hashes, and invokes scripts/imagenet_resnet50_gradcam.py. Its output directory must be new. It writes a pilot index after each completed image.
- The single-image script uses torchvision ResNet-50 DEFAULT weights, checks the official hash prefix and records the full weights hash. It uses the weights transform and ordinary Grad-CAM on layer4[-1] for the top predicted ImageNet class. Outputs include the exact model crop, heatmap, overlay and report.
- These scripts do not train a reuse classifier, compute reuse metrics or launch SageMaker. The ImageNet class and a reuse label answer different questions. No real-image pilot or cloud result was verified in this session.
- The shared Python 3.10 base pins torch 2.3.1 and torchvision 0.18.1. Verify installation, imports, device and exact resolved packages on each platform. A named environment must exist before launching JupyterLab.

## Dataset and experiment boundaries

The planned seven-eleven-less-seven cohort is 711 minus 7, or 704 development images. Confirm the private manifest, exclusions, unique hashes and permitted uses before processing. The sealed test remains untouched. A local permission does not automatically authorize restricted cloud compute, display or sharing trained weights. A completed rights investigation does not establish clearance.

Use the same first authorized image locally and in the five-image cloud pilot. Compare source and weights hashes, target, preprocessing and outputs. Record runtime, device and failures. A visual match across devices may require numeric tolerance. The full run is conditional on permissions, pilot success and cost approval. The current runner has no resume flag. Use fresh batch directories and reconcile hashes after interruptions.

For transfer learning, agree on targets and train/dev splits first. Prefer grouping by binding or source to reduce leakage. Train a frozen-backbone head first, record seeds and preprocessing, then consider limited unfreezing only if justified. Report validation loss and relevant class metrics, checkpoint selection and development Grad-CAMs for the trained reuse target. Keep the sealed test out of selection and tuning.

## Three-day sprint plan

These are proposed work blocks. A sprint is roughly 25 minutes with a short break. Cloud runtime may extend across blocks. Reassess with Dave at the end of each day and after any blocker.

| Day | Sprint | Outcome |
| --- | --- | --- |
| 1 | 1 | Check branch, launcher, environment and approved input boundaries. |
| 1 | 2 | Run one local pilot; inspect crop, heatmap and report. |
| 1 | 3 | Check repeatability and record the exact weights and code. |
| 1 | 4 | Prepare the five-image cloud manifest and review job configuration and cost. |
| 2 | 1 | Launch only the approved SageMaker pilot and check logs. |
| 2 | 2 | Compare five outputs with local first image; stop the job and record cost. |
| 2 | 3 | Prepare bounded full-cohort batches and reconciliation. |
| 2 | 4 | Start approved development inference; monitor completion and failures. |
| 3 | 1 | Reconcile cohort coverage and retry approved missing items. |
| 3 | 2 | Define transfer-learning targets, splits and metrics. |
| 3 | 3 | Train the frozen head if data and compute are ready; record validation results. |
| 3 | 4 | Generate development heatmaps, document results and update PR 4. |

If time or approvals run short, preserve the completed pilot and record the remaining steps. A small approved in-the-wild retrieval pilot is optional after the core work. Save ranked candidates and provenance for human review. Broad search and additional architectures are deferred.

## Rights work and contacts

Keep the three proposed workstreams distinct. Wild Rights concerns scalable source grouping for the in-the-wild collection. FamilySearch Provenance concerns identifying original and current custodians behind records. 3331 Rights 2 concerns unresolved permissions and cases needing private catalog access or institutional correspondence. None is automatically authorized by a heatmap run. Record separate permissions and provenance privately. Do not begin new rights searches here.

For coordination, preserve the intended discussion topics. Dr. Beullens and Dr. Fagin Davis may be useful scholarly contacts for manuscript fragments and research framing. Confirm the intended Dr. Clement and the relevant expertise before outreach. For FamilySearch, identify the appropriate rights or collections contact through the established relationship. No contact details or permissions are recorded here. FHTW 2027 timing and submission requirements remain to be confirmed. Keep publication, preregistration and outreach decisions separate from this pilot.

See the existing [private continuation](https://github.com/bballdave025/rmmfb-private/blob/main/docs/context_documents/LN_rmmfbp_2026-12-26_ctx01_-_mvp-main-and-heatmap-continuation.md) and [private rights reference](https://github.com/bballdave025/rmmfb-private/blob/main/docs/context_documents/LN_rmmfbr_2026-12-24_rightsrefend2026_-_rights-reference-section-document.md) for restricted context. Consult those records only with appropriate access.

## Immediate next steps

1. Review the PR 004 checklist and launcher guide with Dave.
2. Verify the local environment and approved input selection.
3. Run and inspect one local pilot before requesting the cloud job.
4. Record actual outcomes, blockers and artifacts privately. Update this handoff as work progresses.

## Scope and deferred work

Keep the MVP focused on the default-weight pilot and one transfer-learning baseline. Guided Grad-CAM, perturbation studies, resolution sweeps, expanded retrieval and new rights investigations remain separate future decisions. No cloud jobs, training runs, rights searches or outreach were performed while preparing this document.
