---
type: pass_audit_report
pass_id: pass03
date: 2026-11-04
status: completed
scope: tracks_b_c_d_reconciliation
authority: AUTHORIAL_CONSTITUTION v0.1
governed_by: AGENTS.md
---

# Pass 03 Audit Report: Quantitative Re-Estimation, Tables-Prose Reconciliation & LaTeX Build Verification

## 1. Executive Summary
Pass 03 successfully executed the implementation plan across Tracks B, C, and D for Chapter 2 (`chapter2_paper/Chapter2_5.0/`):
1. **Track B.1 & B.2 (Physical Capital Re-Estimation):** Executed `codes/US_S29_stage_physical_capital_panel.R`, `codes/US_S50_physical_imols_specA.R`, and `codes/US_S61_physical_imols_specB.R` on Candidate C4-Warmup ($N = 94$, 1931--2024), establishing the strictly sub-Harrodian baseline ($\hat{\theta}_0 = 0.83$, $\hat{\theta}_1 = -0.08$) and preserving Frisch-Waugh-Lovell orthogonalization to place level restrictions into $(\hat{\alpha}, \hat{\boldsymbol{\gamma}})$.
2. **Track B.3 (Publication Figures & Tables Suite):** Executed `codes/US_S60_physical_capacity_recovery_and_plots.R`, generating all 7 publication figures (PDF + 300-DPI PNG) and 3 LaTeX tables (`table_specA_set2_nva_main.tex`, `table_specB_set2_nva_main.tex`, and `table_candidate_readiness_audit.tex`).
3. **Track C (Prose & Architecture Surgery):** Updated `section4.tex` (reconciling empirical text with tables/figures and disentangling Chile's parsimonious vs. full-model specifications), `section3.tex` (adding normal counterfactual $g_{Y^p}^N = \theta^N(\omega)g_K^N$ and replacing net depreciation $\delta$ with gross discard rate $z$), and `appendixA.tex` (integrating the candidate readiness audit table).
4. **Track D (LaTeX Compilation):** Compiled `chapter2_paper/Chapter2_5.0/main.tex` with pdfLaTeX; verified **0 errors** across 101 output pages.

## 2. Quantitative Ledger Summary
- **Specification A (NFC NVA Baseline, M1.35b):**
  - $\hat{\theta}_0 = 0.83^{***}$ ($SE = 0.09$)
  - $\hat{\theta}_1 = -0.08$ ($SE = 0.07$)
  - $t_{\text{ADF}} = -3.76^{**}$, $C_{\text{Shin}} = 0.024$, $S_{\text{Type 2}} = 3.54$
  - $\theta_t^A \in [0.776, 0.801]$
- **Specification B (NFC NVA Baseline, M2.55b):**
  - $\hat{\theta}_{\text{NRC}} = 1.45^{***}$ ($SE = 0.40$)
  - $\hat{\theta}_{\kappa} = 0.07$ ($SE = 0.26$)
  - $\hat{\theta}_{\omega\kappa} = -0.84$ ($SE = 1.33$)
  - $\hat{\theta}_{\kappa p} = 0.39$ ($SE = 0.27$)
  - $t_{\text{ADF}} = -4.69^{**}$, $C_{\text{Shin}} = 0.029$, $S_{\text{Type 2}} = 7.20$
- **Candidate Readiness Audit (Table 3):**
  - Admissible: `C4_WARMUP` ($\hat{\theta}_{\text{NRC}} = 1.59$), `C2_WARMUP` ($\hat{\theta}_{\text{NRC}} = 1.26$), `C6_WARMUP` ($\hat{\theta}_{\text{NRC}} = 1.65$), `C3_COHORT_GEOMETRIC` ($\hat{\theta}_{\text{NRC}} = 1.83$).
  - Rejected: `C4_EARLIEST_ANCHOR` (contracts, $\hat{\theta}_{\text{NRC}} = -5.01$), `C2_FULL_HISTORY` (contracts, $\hat{\theta}_{\text{NRC}} = -5.82$).
  - Diagnostic Only: `C1_FULL_NET_KERNEL` (double-counts retirement).

## 3. Verified Artifacts
- **Manuscript PDF:** `chapter2_paper/Chapter2_5.0/main.pdf` (101 pages, 0 errors).
- **Publication Figures:** `figures/fig_us_specA_dual_theta_mu.pdf`, `fig_us_specA_subregimes_omega_iota.pdf`, `fig_us_specB_dual_theta_mu.pdf`, `fig_us_specB_driving_forces.pdf`, `fig_us_specB_aggregate_elasticity.pdf`, `fig_us_specB_dkappa_slope.pdf`, `fig_sec5_combined_mu.pdf`.
