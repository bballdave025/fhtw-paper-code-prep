# Positive reuse-class incidence in the frozen RMMFB corpus

**Verified:** 2026-12-04  
**Corpus:** frozen 3,331-row partition manifest, master partition v2  
**Purpose:** describe positive-label composition for planning; this is not a cohort manifest.

## Denominator and interpretation

The frozen manifest contains 3,331 images: **735 positive** and **2,596 negative**. Each positive image can carry more than one reuse-class label. Single-class totals and intersections below are overlapping counts; do not sum them as if they were exclusive categories.

The nine represented positive classes contribute **987 label incidences**, or **134.3% of the 735 positive images**. Across individual positive images, the number of labels is: 542 with one, 141 with two, 45 with three, and 7 with four. No positive filename in this frozen manifest carries an OBR or WPR token.

These are counts from the full frozen corpus. They are **not** counts of rights-cleared images, training/dev availability, or a proposed 600-650 image experiment cohort. Cohort membership still has to respect rights status, the frozen group-aware split, and the sealed test boundary.

## Single-class counts

Percentages use 735 positive images as the denominator. Because labels overlap, the percentages sum to more than 100%.

| Class | Positive files | Share of positive files |
|---|---:|---:|
| ABG | 67 | 9.1% |
| CWA | 60 | 8.2% |
| FMR | 225 | 30.6% |
| GNI | 84 | 11.4% |
| ORC | 72 | 9.8% |
| SCG | 156 | 21.2% |
| SPR | 30 | 4.1% |
| TBR | 147 | 20.0% |
| UCR | 146 | 19.9% |

## Nonzero two-class intersections

Each value counts positive images carrying both labels, including any images carrying additional labels.

| Combination | Files | Combination | Files |
|---|---:|---|---:|
| ABG ∩ CWA | 7 | ABG ∩ FMR | 54 |
| ABG ∩ GNI | 1 | ABG ∩ SCG | 16 |
| ABG ∩ TBR | 8 | ABG ∩ UCR | 14 |
| CWA ∩ FMR | 21 | CWA ∩ SCG | 12 |
| CWA ∩ TBR | 5 | CWA ∩ UCR | 9 |
| FMR ∩ SCG | 30 | FMR ∩ TBR | 15 |
| FMR ∩ UCR | 30 | GNI ∩ SCG | 1 |
| GNI ∩ UCR | 1 | ORC ∩ SCG | 5 |
| ORC ∩ SPR | 2 | ORC ∩ TBR | 5 |
| ORC ∩ UCR | 20 | SCG ∩ SPR | 1 |
| SCG ∩ TBR | 4 | SCG ∩ UCR | 33 |
| SPR ∩ UCR | 2 | TBR ∩ UCR | 22 |

## Nonzero three-class intersections

Each value counts positive images carrying all three labels, including any images carrying a fourth label.

| Combination | Files | Combination | Files |
|---|---:|---|---:|
| ABG ∩ CWA ∩ FMR | 5 | ABG ∩ CWA ∩ SCG | 1 |
| ABG ∩ CWA ∩ TBR | 2 | ABG ∩ CWA ∩ UCR | 2 |
| ABG ∩ FMR ∩ SCG | 12 | ABG ∩ FMR ∩ TBR | 2 |
| ABG ∩ FMR ∩ UCR | 8 | ABG ∩ SCG ∩ TBR | 1 |
| ABG ∩ SCG ∩ UCR | 5 | ABG ∩ TBR ∩ UCR | 2 |
| CWA ∩ FMR ∩ SCG | 5 | CWA ∩ FMR ∩ TBR | 4 |
| CWA ∩ FMR ∩ UCR | 5 | CWA ∩ SCG ∩ UCR | 2 |
| FMR ∩ SCG ∩ UCR | 5 | FMR ∩ TBR ∩ UCR | 4 |
| ORC ∩ SCG ∩ UCR | 3 | ORC ∩ TBR ∩ UCR | 2 |
| SCG ∩ TBR ∩ UCR | 3 |  |  |

## Nonzero four-class intersections

| Combination | Files |
|---|---:|
| ABG ∩ CWA ∩ FMR ∩ SCG | 1 |
| ABG ∩ CWA ∩ FMR ∩ TBR | 1 |
| ABG ∩ CWA ∩ FMR ∩ UCR | 2 |
| ABG ∩ FMR ∩ SCG ∩ UCR | 2 |
| ABG ∩ SCG ∩ TBR ∩ UCR | 1 |

There are no nonzero five-class-or-higher intersections in the frozen positive set. The 48 nonzero intersections comprise 24 pairs, 19 triples, and 5 quadruples.

## Class key

| Code | Reuse class |
|---|---|
| ABG | Across-book gutter |
| CWA | Cover wraparound |
| FMR | Front-back matter |
| GNI | General not in situ |
| ORC | Outside cover |
| SCG | Connecting or guard |
| SPR | Spine protection |
| TBR | Tiny background |
| UCR | Under cover reuse |

## Source and verification

Source: [frozen master partition v2 manifest](https://github.com/bballdave025/rmmfb-private/blob/main/RMMFB_Publication_Push/audit_2026-11-28/05_partitioning/master_partition_v2.tsv), read from the repository's default branch. Manifest blob SHA-1: `013533a071640bac41c832861b58d543a5b101da`.

Verification parsed all 3,331 data rows, selected rows with `binary_label=1`, extracted the nine positive class codes as filename tokens, and recomputed every nonzero combination. The supplied nine single-class totals and all 48 listed intersections match exactly; no additional nonzero intersections were found. OBR and WPR token counts among positive rows are zero.