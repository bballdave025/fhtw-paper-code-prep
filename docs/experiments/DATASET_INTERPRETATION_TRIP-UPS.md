# RMMFB dataset interpretation: trip-ups worth catching early

This is a practical guardrail for reading the frozen 3,331-image RMMFB corpus, its ontology labels, rights records, and experiment cohorts. The concrete counts below are verified against the frozen master partition v2 manifest; re-check the active version before reusing them.

## Easy assumptions that fail here

1. **The first folder is not an exclusive reuse-class label.** A path can live under a primary folder such as `Connecting_or_Guard_Reuse` and its filename can carry multiple class tokens, for example `abg_scg`. Use the manifest's binary label and the filename's class tokens for label counts. Do not infer that other classes are absent from the folder name.

2. **The positive classes are multilabel, not mutually exclusive.** In frozen v2, the 735 positive images carry 987 class-label incidences. Nine single-class counts therefore sum to 987 (134.3% of 735), not to 735.

3. **An intersection count is inclusive, not an exclusive combination bucket.** A file with three labels contributes to its three pair intersections and its three-class intersection. A four-label file also contributes to every pair and triple among those four. Do not add intersection tables together as if they partitioned the files.

4. **Use the denominator that matches the question.** For the share of positive files with a class, divide by 735, not by 3,331. These are overlapping label shares, so the nine percentages sum above 100%. For corpus prevalence, use 3,331 and say so.

5. **Binary positive is not a single fine-grained class.** `binary_label=1` means positive for reuse in this frozen dataset; the class tokens describe the finer reuse labels. Several tokens may apply to one image. In frozen v2, there are 542 one-label, 141 two-label, 45 three-label, and 7 four-label positive images.

6. **A zero in this snapshot is not proof that a phenomenon does not exist.** OBR and WPR tokens occur zero times among the 735 frozen positives. That is a statement about this version of this corpus, not the entire ontology or future corpus additions.

7. **The frozen 3,331 is not the current rights-cleared or experiment-ready count.** The master manifest fixes identity/labels/split; rights snapshots evolve separately. A rights-cleared count does not by itself establish local image availability, cohort eligibility, or a verified staging/upload/run.

8. **Image rows are not independent split units.** Several images can belong to one manuscript/group. Keep group boundaries together and use the frozen master split v2; do not reshuffle images independently. Keep the sealed test set out of training and iterative decisions.

9. **A source/class folder is not a rights decision.** Rights use is governed by the row-level rights snapshot and source evidence. Do not infer private-cloud, display, or weight-sharing permission from a folder name or a positive label.

10. **A manifest path/hash is not a preprocessing recipe.** Do not assume full-resolution files, 240x240 derivatives, crops, or color variants are interchangeable or present on a given machine. Verify the selected file bytes and the chosen preprocessing code before staging.

## Frozen-v2 numbers for orientation

- 3,331 total images: 735 positive and 2,596 negative.
- 987 positive label incidences across nine represented classes.
- 48 nonzero intersections: 24 pairs, 19 triples, 5 quadruples; no five-class-or-higher intersections.
- The full count table and exact intersections are in the positive-label incidence report in the private repository's `RMMFB_Publication_Push/audit_2026-11-28/07_cohorts/` directory.

## Source

[frozen master partition v2 manifest](https://github.com/bballdave025/rmmfb-private/blob/main/RMMFB_Publication_Push/audit_2026-11-28/05_partitioning/master_partition_v2.tsv). For the report's verified read, the manifest blob SHA-1 was `013533a071640bac41c832861b58d543a5b101da`. Always confirm the current source version before reusing these counts.
