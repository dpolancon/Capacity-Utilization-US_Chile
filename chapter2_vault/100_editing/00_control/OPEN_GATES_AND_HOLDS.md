---
type: editing_control
status: active
depends_on:
  - chapter2_vault/100_editing/00_control/AUTHORITY_RECONCILIATION.md
  - chapter2_vault/100_editing/00_control/AUTHORIAL_DECISION_REGISTER.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/02_MANUSCRIPT_V5_DISCREPANCY_AUDIT.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass03/PASS03_AUDIT_REPORT.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-05
updated_by: ACADEMIC_PIPELINE_PASS04_CONTROL_PLANE_SYNC
layer: editing
role: open_problem_register
stage: documentation
tags:
  - chapter2/editing
  - chapter2/open-gate
---

# Open gates and holds

This ledger tracks the scientific, measurement, and manuscript holds governing `chapter2_paper/Chapter2_5.0/`. With the successful execution of Pass 03 across Tracks B, C, and D, all primary collision, measurement initialization, and notation holds have been resolved.

---

## 1. Governance & Empirical Gates Resolved

- **Gate 1 — Native Authority Reconciliation (Closed 2026-11-03/04):** Title (`D1`), six-section functional mapping (`D2`), and growth/wage-pressure notation (`D3`) formally reconciled across `AGENTS.md`, [[06_paper_facing/00N_Chapter2_PaperFacing_MAP]], and [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]].
- **Gate 5 — Empirical Estimand Selection (Closed 2026-11-03):** Ratified layered progression from Specification A to Specification B; discarded Specification C (`D6`).
- **Gate 7 (Partial) — Productive Reinvestment Passage Adoption (`D5`, Closed 2026-11-03):** Verified 1959–1960 BEA NFC accounting exposition ($s_P = 84.6\%, \omega = 63.9\%, C = 54.0\%$) installed in `section4.tex`.
- **Hold 10 (CRITICAL) — US Spec A & Spec B Collision Resolution (Closed 2026-11-05):** Resolved via controlled re-estimation of gross physical operating capital under pre-1901 steady-state cohort warm-up (Candidate C4-Warmup, $N = 94$, 1931--2024). Eliminates Candidate C4 preliminary distortions; unifies tables (`table_specA_set2_nva_main.tex`, `table_specB_set2_nva_main.tex`), publication figures 1--7, and `section4.tex` prose under 100,000-pass Monte Carlo verified fixed-$b$ inference ($t^* > 2.09$).
- **Hold 9 — Chile Model Disentanglement (Closed 2026-11-05):** Resolved in `section4.tex` line 1526; clearly separated Column 2 of `table_specCL_main.tex` (ultra-parsimonious threshold model, net $+0.14$) from the 5-term full-model capacity trajectory plotted in Figure 7 (net $+0.0065$), while locking Chile's exploratory peripheral status.
- **Hold 3 — Physical Survival & Structures Initialization Flaw (Closed 2026-11-05):** Pre-1901 warm-up window (1801--1900) implemented in `codes/US_S29_stage_physical_capital_panel.R`, curing the 26-year monotonic contraction flaw ($K_{1931}^{\text{NRC}} > K_{1925}^{\text{NRC}}$). Full 11-candidate audit formalized in Table 3 and integrated into `appendixA.tex`.
- **Hold 11 — Six-Section Headings, Normal Counterfactual & Notation Hygiene (Closed 2026-11-05):** Enforced Option C.1b (harmonized headings and bridge signposting); added explicit normal counterfactual $g_{Y^p}^N = \theta^N(\omega)g_K^N$ at $\mu^N = 1$ and gross discard rate $z$ in `section3.tex`; corrected section titles in `appendixB.tex` and `appendixE.tex`; enforced `[h!]` float specifiers.
- **Hold 6 — Full-Design IM-OLS Covariance Preservation (Closed 2026-11-05):** Preserved Frisch-Waugh-Lovell orthogonalization to absorb level restrictions into $(\hat{\alpha}, \hat{\boldsymbol{\gamma}})$, leaving $\theta_t(C_t)$ untruncated; fitted model RDS objects export complete design matrices and parameter covariance matrices (`fit$vtheta`).

---

## 2. Documented Appendix & Robustness Specifications

The following items are preserved as documented methodological bounds and appendix extensions:

1. **Hold 2 — Price and Vintage Valuation (`appendixA.tex` & `codes/US_S29`):**
   - Relative equipment-to-structures price ratios $p_t^\kappa$ are governed by matched-vintage BEA Fixed Assets implicit price deflators (2017 = 100), documented in Appendix A as distinct from historical-cost book valuation.
2. **Hold 4 — Normal Reinvestment Accounting (`section4.tex` & `codes/US_S29`):**
   - Both the flow-reinvestment share ($C_t^{\text{flow}} = \omega_{t-1} s_{P,t-1}$) and the stock-weighted share ($C_t^{\text{stock}} = \omega_{t-1}(1 - \iota_{t-1})$) are evaluated across Net Value Added and Gross Value Added, establishing complete robustness across flow and stock metrics.
3. **Hold 8 — Missing Corrected 2.5A Package:**
   - Pinned as a documented historical archival gap; supersession ledger preserved in `90_source_record/`.

---

## 3. Active Pass Tasks (Pass 05 & Pass 06)

1. **Pass 05 (Active):** Authorial voice polishing, removal of remaining `% AUTHOR NOTE` development comments, replacement of internal candidate tokens in reader-facing prose, and political economy BLUF enforcement.
2. **Pass 06:** Final pre-defense multi-pass clean build (`pdflatex` + `bibtex`), simulated committee sign-off, and archival Material Passport emission.
