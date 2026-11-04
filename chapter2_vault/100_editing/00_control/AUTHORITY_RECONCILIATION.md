---
type: editing_control
status: active
depends_on:
  - AGENTS.md
  - chapter2_vault/06_paper_facing/00N_Chapter2_PaperFacing_MAP.md
  - chapter2_vault/06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-04
updated_by: ACADEMIC_PIPELINE_PASS02_TRACK_A_LOCK
layer: editing
role: reconciliation_gate
stage: documentation
tags:
  - chapter2/editing
  - chapter2/governance
  - chapter2/reconciled
---

# Authority reconciliation ledger

Following the author's ratification of Decisions D1–D6 after [[100_editing/07_editing_passes/2026-11-03_pass01/04_AUTHOR_HANDOFF|Pass 01]], the governance and notation locks from the `100_editing` layer have been formally reconciled with the repository's native authority files, while empirical measurement and inference gates remain bound by explicit holds.

| Area | Native vault / repo authority | `100_editing` record | Pass 02 Disposition & Status |
|---|---|---|---|
| **Project identity and title (D1)** | `AGENTS.md` | *The Internally Divided Firm and Market Anarchy: Distribution and Productive Capacity* | **Reconciled & Locked (2026-11-03):** `AGENTS.md` updated to the locked chapter title (historical title retained for archive continuity). |
| **Six-section structure (D2)** | [[06_paper_facing/00N_Chapter2_PaperFacing_MAP]] | Six reader-facing sections (*Introduction; Firm & Capacity; Measurement; US & Chile Results; Unbalanced Growth & Realization; Conclusion*) | **Reconciled in Authority (2026-11-03):** 1-to-1 functional mapping endorsed in `00N`; `.tex` section boundary implementation in `Chapter2_5.0` is queued under **Parked Track C.1**. |
| **Growth & wage-pressure notation (D3)** | [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]] | $y,k$ log levels; $g_Y,g_K$ alongside dot notation; $A/a, B/b, Q/q$ level/growth pairs; $z$ vs. $\delta$; $C = \omega s_P$ | **Reconciled & Locked (2026-11-03):** Encoded in `00S`; remaining `section3.tex` counterfactual superscript and $z/\delta$ edits queued under **Parked Track C.2**. |
| **Capital measurement (D4)** | `Chapter2_3.0` / `Chapter2_5.0` (`section4.tex`) | Physical capital in operation is binding in principle; existing US regressions rely on net current-cost GPIM stocks | **Governed by Parked Track B.1:** Verified disclosure passage ratified, but `Chapter2_5.0/section4.tex` line 26 requires restoration to remove unauthorized `(Candidate C4)` wording. |
| **Empirical readiness & tables** | `Chapter2_3.0/tables/` vs. `Chapter2_5.0/tables/` | P8 found 11 physical-stock definitions with 0 currently passing all fitting gates | **Governed by Parked Track B.1 & B.3:** `Chapter2_5.0` main tables must be reconciled back to canonical GPIM to match Figures 1–7 until physical-stock gates are cleared. |
| **Inference & covariance** | `codes/` & estimator protocols | Full trend design, full-system covariance, and specification-matched Vogelsang (2024) IM-OLS critical values required | **Held under Parked Track B.3:** Pre-condition for any future scientific re-estimation run. |

See [[100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG]] and [[100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT]].
