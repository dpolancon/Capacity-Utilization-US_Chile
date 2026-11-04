---
type: editing_note
status: active
depends_on:
  - chapter2_vault/06_paper_facing/00N_Chapter2_PaperFacing_MAP.md
  - chapter2_vault/100_editing/00_control/AUTHORITY_RECONCILIATION.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-04
updated_by: ACADEMIC_PIPELINE_PASS02_TRACK_A_LOCK
layer: editing
role: working_note
stage: documentation
tags:
  - chapter2/editing
  - chapter2/architecture
---

# Locked six-section reader-facing structure

Ratified by Author Decision **D2** (2026-11-03) and reconciled in [[06_paper_facing/00N_Chapter2_PaperFacing_MAP]], the six reader-facing sections of Chapter 2 are:

1. **Introduction**
2. **The Internally Divided Firm and Productive Capacity**
3. **Measurement and Empirical Construction**
4. **Capacity Utilization in the United States and Chile**
5. **Unbalanced Growth and Historical Realization**
6. **Conclusion**

## Implementation Status in `Chapter2_5.0`

- **Authority Lock:** Completed in `00N_Chapter2_PaperFacing_MAP.md`.
- **Manuscript `.tex` Implementation (`Parked Track C.1`):** Currently in `chapter2_paper/Chapter2_5.0/`, Measurement (`section4.tex` lines 1–1126) and US/Chile Empirical Results (`section4.tex` lines 1127–1711) remain combined inside a single 1,711-line `section4.tex` while the conceptual and formal frameworks are split across `section2.tex` and `section3.tex`. Exact structural alignment options (**Option C.1a** physical split/merge vs. **Option C.1b** non-destructive heading harmonization) are specified in [[100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT]].
