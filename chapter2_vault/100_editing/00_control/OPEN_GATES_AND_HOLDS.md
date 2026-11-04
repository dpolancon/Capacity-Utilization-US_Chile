---
type: editing_control
status: active
depends_on:
  - chapter2_vault/100_editing/00_control/AUTHORITY_RECONCILIATION.md
  - chapter2_vault/100_editing/00_control/AUTHORIAL_DECISION_REGISTER.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/02_MANUSCRIPT_V5_DISCREPANCY_AUDIT.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-04
updated_by: ACADEMIC_PIPELINE_PASS02_TRACK_A_LOCK
layer: editing
role: open_problem_register
stage: documentation
tags:
  - chapter2/editing
  - chapter2/open-gate
---

# Open gates and holds

This ledger tracks the active scientific, measurement, and manuscript holds governing `chapter2_paper/Chapter2_5.0/`, separated into governance items resolved during Pass 02 (Track A) and active holds mapped to **Parked Tracks B, C, and D** ([[100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT]]).

---

## 1. Governance Gates Resolved in Pass 02 (Track A)

- **Gate 1 — Native Authority Reconciliation (Closed 2026-11-03/04):** Title (`D1`), six-section functional mapping (`D2`), and growth/wage-pressure notation (`D3`) are formally reconciled across `AGENTS.md`, [[06_paper_facing/00N_Chapter2_PaperFacing_MAP]], and [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]].
- **Gate 5 — Empirical Estimand Selection (Closed 2026-11-03):** Author ratified the layered progression from **Specification A** (proportional aggregate expansion $\theta_K(\omega)$) to **Specification B** (composition-mediated response $\theta(\kappa,\omega)$) and formally discarded Specification C (total R1 capacity response including endogenous reinvestment $\chi$) from Chapter 2 (`D6`).
- **Gate 7 (Partial) — Productive Reinvestment Passage Adoption (`D5`, Closed 2026-11-03):** The verified 1959–1960 BEA NFC accounting exposition ($s_P = 84.6\%, \omega = 63.9\%, C = 54.0\%$) is ratified and installed in `Chapter2_5.0/section4.tex` (Section 3.1b).

---

## 2. Active Manuscript & Scientific Holds (Mapped to Parked Tracks B, C, and D)

1. **Hold 10 (CRITICAL) — US Spec A & Spec B Candidate C4 vs. GPIM Collision (`Parked Track B.1`):**
   - `Chapter2_5.0/tables/table_specA_set2_nva_main.tex`, `table_specB_set2_nva_main.tex`, and lines 26, 1170, and 1282–1290 of `Chapter2_5.0/section4.tex` currently contain unadmitted **Candidate C4** estimates that contradict the canonical S50/S61 GPIM estimates in the rest of `section4.tex`, the Abstract, the Conclusion, and Figures 1–7. Must be reconciled via **Track B.1** before any downstream editing.
2. **Hold 9 — Chile Parsimonious vs. Full-Model Disentanglement & Exploratory Boundary (`Parked Track B.2`):**
   - `Chapter2_5.0/section4.tex` line 1526 conflates Column 2 of `table_specCL_main.tex` (parsimonious coefficients $+3.29^* / -3.15^*$, net $+0.14$) with the 5-term full-model capacity illustration ($\hat{\theta}_1 = +0.6970, \dots, \hat{\theta}_5 = -0.9518$, net $+0.0065$). Both models must be separated and Chile framed explicitly as an exploratory peripheral application.
3. **Hold 2 — Price and Vintage Valuation (`Parked Track B.3` Pre-Condition):**
   - Matched-vintage NFC investment-price evidence remains unresolved (`PRICE_SURVIVAL_AND_VALUATION.md`).
4. **Hold 3 — Physical Survival & Initialization (`Parked Track B.3` Pre-Condition):**
   - Parameter transfer, value kernel, timing, and pre-1955 structures initialization (where Candidate C4 structures contract from $23.7\text{M}$ to $13.9\text{M}$) remain conditional (`CANDIDATE_READINESS.md`).
5. **Hold 4 — Normal Reinvestment Accounting (`Parked Track B.3` / Future Work):**
   - Surplus concept and the link from nominal ratios to real accumulation and physical withdrawal $z$ remain to be specified (`PRODUCTIVE_REINVESTMENT.md`).
6. **Hold 6 — Full-Design Inference & Covariance (`Parked Track B.3` Pre-Condition):**
   - Preserve full polynomial trend design and full-system covariance matrices for interaction terms; resolve common trends, calibration, and pre-estimation FWL contradictions (`INFERENCE_REPAIR_PROTOCOL.md`).
7. **Hold 8 — Missing Corrected 2.5A Package:**
   - Remains pinned as a documented historical gap rather than reconstructed from inference.
8. **Hold 11 — Six-Section `.tex` Boundary, Counterfactual Notation & Voice Hygiene (`Parked Track C.1–C.3`):**
   - Implementation of the 6-section split (`C.1`), explicit $g_{Y^p}^N = \theta^N(\omega)g_K^N, \mu^N = 1$ and $z$ vs. $\delta$ notation in `section3.tex` (`C.2`), and cleanup of `appendixB.tex` / `appendixE.tex` headings, float specifiers, and workflow jargon (`C.3`).
