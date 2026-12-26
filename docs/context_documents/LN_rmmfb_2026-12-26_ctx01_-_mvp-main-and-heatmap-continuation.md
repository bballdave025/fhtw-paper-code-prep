*BEGIN: Context Document Header*

# CONTEXT DOCUMENT — MVP main and heatmap continuation

## Project

**Project:** RMMFB — Reused Manuscript Fragments in Bindings  
**Short ID:** `rmmfb`  
**Prepared at:** 1798315180_2026-12-26T12:59:40-0700  
**Timezone:** America/Denver (MST, UTC−07:00)  
**Continued from:** RMMFB Big Boss kamMA

*ENDOF: Context Document Header*

## Purpose and scope

Resume the shared MVP baseline and the ResNet-50 Grad-CAM pilot with a clear separation between completed work and proposed work. This document contains public tooling and planning context. The [private evidence and rights continuation](https://github.com/bballdave025/rmmfb-private/blob/main/docs/context_documents/LN_rmmfbp_2026-12-26_ctx01_-_mvp-main-and-heatmap-continuation.md) carries restricted details. Its [PCDP](https://github.com/bballdave025/rmmfb-private/blob/main/docs/context_documents/PCDP_rmmfbp_2026-12-26_-_mvp-main-and-heatmap-continuation.md) provides the corresponding handoff.

Read the [public PCDP](PCDP_rmmfb_2026-12-26_-_mvp-main-and-heatmap-continuation.md) with this LN. Check current branches, PRs and local working-tree status before changing anything.

## Baseline and current state

- The formatting work was merged in PR 2. The subsequent MVP tools and environment work remains to be reviewed and merged through PR 3. The local work was on `mvp-lab-tools`; verify the live branch and remote state before acting.
- Shared tooling includes the scaffold scripts, portable profiles, environment validation, base Conda and pip specifications, and the lab launcher work. Inspect the actual branch for the current inventory and tests.
- The intended shared pilot scripts are `scripts/imagenet_resnet50_gradcam.py` and `scripts/run_heatmap_pilot.py`. Preserve existing work and review it with Dave before merging. A synthetic smoke test was reported; a real pretrained ImageNet pilot has yet to be verified.
- The PowerShell system capture and selective-tree tools remain planned work. Record their status in the PR 3 comments and plan, together with validation and any deferred items. Keep experiment-specific configurations and outputs out of the shared baseline.
- `vanillacnn` dependency issues were documented separately. Check that note and test in a clean environment before treating the branch as reproducible. Keep CIFAR-10 history intact.

## Next bounded steps

1. Review PR 3's checklist, shared scripts, environment specifications and remaining PowerShell tools with Dave. Check `pip check`, imports and the documented smoke tests in the intended environment. Do not overwrite local changes.
2. Open and review PR 3, then merge the agreed shared baseline to `main`. Record the resulting commit and PR number. Check out that commit for the heatmap experiment.
3. Use PyTorch ResNet-50 with `ResNet50_Weights.DEFAULT` and ordinary Grad-CAM. Record the resolved weights, preprocessing, target class, dependency versions, code commit and reproducibility checks. Confirm access and permissions before using an image.
4. Run one authorized local pilot. After review, run the same image plus four more in the authorized SageMaker pilot. Assess the full authorized cohort only after the pilot works and Dave approves the next step. Keep the sealed test set untouched.
5. Put experiment-specific code and reports in PR 4. Record failures and limitations alongside results. No completed real-image or cloud result is established by this handoff.

## Research and publication

The 2024 FHTW work was coauthored with Keith Prisbrey. Preserve that credit and distinguish the joint work from subsequent contributions. See the [original project](https://github.com/bballdave025/manuscript-waste-reuse-finder) and [versioned archive](https://doi.org/10.5281/zenodo.25586547).

The existing technical draft outlines model comparisons, resolution, tiling and explainability. Review it against actual results before drafting claims. A bounded paper can describe the problem, ontology, corpus and splits, methods, obtained results, limitations and proposed experiments. Consider a prospective OSF plan after separating exploratory work from future tests. No new deposit, registration or outreach is authorized here.

The [Cambridge announcement](https://www.eng.cam.ac.uk/news/safer-workplaces-medieval-manuscripts-two-new-projects-put-ai-work-real-world-problems) describes fragment matching, a related downstream task. The augmentation paper identified in the research handoff may inform later controlled experiments. Verify the paper before citing its findings. Keep glyph first attestation and NTEC as separate projects.

## Rights and evidence

Check permissions separately for local processing, restricted cloud computation, display and model-weight sharing. An investigation being complete does not establish clearance. Consult the [private rights reference](https://github.com/bballdave025/rmmfb-private/blob/main/docs/context_documents/LN_rmmfbr_2026-12-24_rightsrefend2026_-_rights-reference-section-document.md) and the private continuation before selecting material. New Rights workstreams require separate authorization.

## Working agreement

Offer bounded independent steps and let Dave review consequential choices. Report what was checked, what remains and the exact commit when applicable. Keep private manifests, image paths, rights evidence and cloud details in the private repository.
