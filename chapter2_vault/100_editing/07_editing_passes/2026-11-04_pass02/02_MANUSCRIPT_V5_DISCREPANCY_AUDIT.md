---
type: editing_pass
status: active
depends_on:
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG.md
  - chapter2_vault/100_editing/01_argument_backbone/ARGUMENTATIVE_BACKBONE.md
  - chapter2_vault/100_editing/02_measurement_accounting/00M_Measurement_Accounting.md
  - chapter2_vault/100_editing/03_econometrics_inference/00M_Econometrics_Inference.md
  - chapter2_vault/100_editing/04_empirical_cases/00M_Empirical_Cases.md
  - chapter2_vault/100_editing/05_paper_architecture/00M_Paper_Architecture.md
  - chapter2_vault/100_editing/06_authorial_voice/00M_Authorial_Voice.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-04
updated_by: ACADEMIC_PIPELINE_PASS02_TRACK_A_LOCK
layer: editing
role: discrepancy_audit
stage: documentation
tags:
  - chapter2/editing
  - chapter2/passes
  - chapter2/pass02
  - chapter2/audit
---

# 02 Manuscript v5.0 Discrepancy Audit (`100_editing/` vs. `Chapter2_5.0/`)

This note preserves the complete diagnostic matrix produced by the `/academic-pipeline` Phase 2 systematic audit comparing every domain of `chapter2_vault/100_editing/` (`01_argument_backbone/` through `09_handoffs_and_review_gates/`) against the active manuscript in `chapter2_paper/Chapter2_5.0/`.

---

## 1. Executive Summary of Uncovered Discrepancies

The forensic audit revealed that during the initial creation of `Chapter2_5.0`, an unratified experimental physical-capital specification (**Candidate C4**: Weibull discard schedules applied to historical BEA investment flows) was partially injected into `Chapter2_5.0/tables/table_specA_set2_nva_main.tex`, `Chapter2_5.0/tables/table_specB_set2_nva_main.tex`, and three paragraphs of `Chapter2_5.0/section4.tex` (lines 26, 1170, and 1282–1290), while the remainder of `section4.tex` (lines 1212–1255, 1280, 1291–1360), the Abstract (`main.tex` line 86), the Conclusion (`section6.tex` line 33), and all seven publication figures (`Figures 1–7`) continue to report the **canonical S50/S61 GPIM net-stock estimates**.

In addition, the audit isolated four bounded structural/editorial discrepancies across Sections 2–5 and the Appendices:
1. **Chile Model Conflation (`section4.tex` line 1526):** Conflates Column 2 of `table_specCL_main.tex` (parsimonious specification: $\hat{\theta}_{\omega\kappa} = +3.29^*$, $\hat{\theta}_{\omega\kappa D} = -3.15^*$, net $+0.14$) with the 5-term full-model capacity trajectory ($\hat{\theta}_1 = +0.6970, \hat{\theta}_2 = -0.1293, \hat{\theta}_3 = +0.9583, \hat{\theta}_4 = +0.6645, \hat{\theta}_5 = -0.9518$, net $+0.0065$).
2. **Normal-Path Counterfactual & Depletion Notation (`section3.tex` lines 166, 183):** Omits the explicit normal-path superscripts $g_{Y^p}^N = \theta^N(\omega)g_K^N$ at $\mu^N = 1$ in Definition 1 and writes $\delta$ (net economic depreciation) without distinguishing $z$ (physical discard/depletion rate).
3. **Six-Section Boundary Alignment (`section2.tex`–`section5.tex`):** Combines Measurement (`section4.tex` lines 1–1126) and US/Chile Empirical Results (`section4.tex` lines 1127–1711) into a single 1,711-line Section 4 while splitting the conceptual and formal frameworks across `section2.tex` and `section3.tex`.
4. **Appendix Heading, Float & Voice Hygiene (`appendixB.tex`, `appendixE.tex`, `section4.tex`):** Mislabels `appendixB.tex` as `Specification B` when it holds `Specification A` tables; misses a space in `appendixE.tex` (`Inferencefor`); uses `[h]`/`[htbp]` floats on lines 413, 534, and 1177 of `section4.tex`; and leaks internal workflow tokens (`Candidate C4`, `Candidate 1`, `Protocol D03`).

---

## 2. Forensic Audit of the US Spec A & Spec B Table–Prose–Figure Collision

### 2.1 Why Candidate C4 Is Blocked by Vault Scientific Gates
Per [[100_editing/02_measurement_accounting/PHYSICAL_CAPITAL_IN_OPERATION]], [[100_editing/03_econometrics_inference/CANDIDATE_READINESS]], and [[100_editing/07_editing_passes/2026-11-03_pass01/03_PASSAGE_REVIEW]]:
- Out of 11 audited stock candidates in P8, **zero** pass all physical and valuation admissibility gates for replacing the baseline regressions without further repair.
- Specifically, **Candidate C4** suffers from a severe pre-1955 initialization and deflator distortion in which nonresidential structures ($K^{\text{NRC}}$) implode from $23.7\text{M}$ (1925) to $13.9\text{M}$ (1945), producing pathological cointegrating elasticities ($\hat{\theta}_0 = 4.07$ in Spec A; $\hat{\theta}_{\text{NRC}} = -7.72$ and reversed-sign $\hat{\theta}_{\omega\kappa} = +13.23$ in Spec B).
- Consequently, [[100_editing/07_editing_passes/2026-11-03_pass01/03_PASSAGE_REVIEW]] approved Passage 1 (Section 3.1a) **only because it explicitly disclosed**: *"The aggregate and heterogeneous-capital US estimates use net current-cost stocks."*

### 2.2 Line-by-Line Map of the Split inside `Chapter2_5.0`

| Location in `Chapter2_5.0` | Currently Reported Numbers / Claims | Source Lineage | Conflict with Adjacent Text & Figures |
|---|---|---|---|
| `main.tex` line 86 (Abstract) | $\theta$ ranges from $0.37$ to $0.43$; $\theta_{\omega\kappa} < 0$; $\mu_t$ peaks in 1966 | **Canonical GPIM** (`Chapter2_3.0`) | Contradicts C4 tables in `Chapter2_5.0/tables/` |
| `section4.tex` line 26 (Sec 3.1a) | Claims US estimates use *"physical operating capital surviving under maintained Weibull discard schedules (Candidate C4)"* | **Corrupted C4 Edit** | Violates [[100_editing/07_editing_passes/2026-11-03_pass01/03_PASSAGE_REVIEW]] & [[100_editing/06_authorial_voice/VOICE_PROFILE_AND_LIMITS]] |
| `tables/table_specA_set2_nva_main.tex` | $\hat{\theta}_0 = 4.07^{**}$, $\hat{\theta}_1 = -0.32^{**}$, $T = 93$ (1928–2020) | **Candidate C4** | Contradicts `section4.tex` lines 1212–1255 and **Figure 1** |
| `section4.tex` line 1170 (Spec A intro) | Cites $\hat{\theta}_0 = 4.07$ and $\hat{\theta}_1 = -0.32$ ($p < 0.05$) | **Candidate C4** | Directly contradicts the very next subsection (`lines 1212–1255`) |
| `section4.tex` lines 1212–1255 (Spec A recovery) | Cites $\hat{\theta}_0 = 0.58^{***}$ / $0.65^{***}$, $\hat{\theta}_1 = -0.30^{**}$, $\theta_{1960} = 0.371$, $\theta_{2024} = 0.429$, $T = 97$ | **Canonical GPIM** (`Chapter2_3.0`) | Matches **Figure 1** & **Figure 2**, but contradicts Table 4 above |
| `tables/table_specB_set2_nva_main.tex` | $\hat{\theta}_{\text{NRC}} = -7.72^{***}, -3.99^{***}$; $\hat{\theta}_{\omega\kappa} = +13.23^{***}$; $\hat{\theta}_\kappa = 0.42, 1.06, 1.65$ | **Candidate C4** | Contradicts `section4.tex` lines 1280, 1291–1360, and **Figures 3–6** |
| `section4.tex` line 1280 (Spec B Para B) | Cites $\hat{\theta}_{\text{NRC}} \in [0.51, 0.61]$ ($p < 0.01$) | **Canonical GPIM** (`Chapter2_3.0`) | Contradicts Table 5 ($\hat{\theta}_{\text{NRC}} = -7.72$) |
| `section4.tex` lines 1282–1290 (Spec B Paras C–E) | Cites $\hat{\theta}_\kappa = 0.42, 1.06, 1.65$ and $\hat{\theta}_{\kappa p} = 1.99, 2.51, 4.41$ | **Candidate C4** | Contradicts Para B (line 1280) and Para F (line 1291) |
| `section4.tex` lines 1291–1360 (Spec B Para F & Sec 4.5.2) | Cites $\hat{\theta}_{\omega\kappa} = -10.13^{**}, -7.93^{**}, -16.76^{***}$ and $\theta_\kappa^{\text{str}} = 0.39$ | **Canonical GPIM** (`Chapter2_3.0`) | Matches **Figures 3–6**, Abstract, and Conclusion |
| `section6.tex` line 33 (Conclusion) | Summarizes $\theta \in [0.37, 0.43]$ and negative $\theta_{\omega\kappa}$ | **Canonical GPIM** (`Chapter2_3.0`) | Matches Figures 1–6 and Abstract |

---

## 3. Forensic Audit of the Chile Parsimonious vs. Full-Model Conflation

Per [[100_editing/04_empirical_cases/Chile/CHILE_EMPIRICAL_STATUS]], [[100_editing/00_control/AUTHORIAL_DECISION_REGISTER]], and [[100_editing/05_paper_architecture/NUMERICAL_CLAIM_TRACE]]:
1. **Parsimonious Main Table (`tables/table_specCL_main.tex`, Column 2 — `m_parsim`):**
   - Reports $\hat{\theta}_{\text{NRC}} = 0.46^{***}$, $\hat{\theta}_\kappa = 0.72^{***}$, $\hat{\theta}_{\omega\kappa} = +3.29^*$, and Pinochet regime interaction $\hat{\theta}_{\omega\kappa D} = -3.15^*$, yielding a post-1973 net composition-distribution slope of $+3.29 - 3.15 = +0.14$.
2. **Full-Model Capacity Recovery Specification (5-term model underlying Figure 7):**
   - Uses $\hat{\theta}_1 = +0.6970$, $\hat{\theta}_2 = -0.1293$, $\hat{\theta}_3 = +0.9583$, $\hat{\theta}_4 = +0.6645$, and $\hat{\theta}_5 = -0.9518$, yielding a post-1973 net slope of $+0.9583 - 0.9518 = +0.0065$.
3. **Current Discrepancy in `Chapter2_5.0/section4.tex` (lines 1493–1554):**
   - Lines 1493–1515 correctly discuss the parsimonious table (`+3.29` and `-3.15`, net `+0.14`).
   - However, line 1526 states: *"Using the point estimates from Column 2 of Table `\ref{tab:chile_distributive_comparison_main}` ($\hat{\theta}_1 = 0.6970$, $\hat{\theta}_2 = -0.1293$, $\hat{\theta}_3 = +0.9583$, $\hat{\theta}_4 = +0.6645$, $\hat{\theta}_5 = -0.9518$)..."* — attributing the 5-term full-model parameters to Column 2 of `table_specCL_main.tex`!

---

## 4. Complete Domain-by-Domain Discrepancy Checklist (`01`–`09`)

| Vault Domain | Target File & Lines in `Chapter2_5.0` | Exact Issue Identified | Assigned Parked Track |
|---|---|---|---|
| `01_argument_backbone` | `section3.tex` line 166 | Definition 1 writes $g_{Y^p} = \theta \, g_K$ without explicit normal-path superscripts $g_{Y^p}^N = \theta^N(\omega)g_K^N$ at $\mu^N = 1$. | **Track C.2** |
| `01_argument_backbone` | `section3.tex` line 183 | Writes $g_K^N = \chi^N r^N - \delta$ without distinguishing gross physical depletion $z$ from net economic depreciation $\delta$. | **Track C.2** |
| `01_argument_backbone` | `section3.tex` lines 216, 228 | Typos: `"into and extensive margin"` (line 216) and `"rate of accumulation of accumulation"` (line 228). | **Track C.2** |
| `02_measurement_accounting` | `section4.tex` line 26 | Unauthorized replacement of net current-cost stock disclosure with `(Candidate C4)` Weibull physical-stock claim. | **Track B.1** |
| `03_econometrics_inference` | `tables/table_specA_set2_nva_main.tex` & `section4.tex` line 1170 | Candidate C4 estimates ($\hat{\theta}_0 = 4.07, \hat{\theta}_1 = -0.32$) collide with canonical GPIM prose (lines 1212–1255) and Figure 1. | **Track B.1** |
| `03_econometrics_inference` | `tables/table_specB_set2_nva_main.tex` & `section4.tex` lines 1282–1290 | Candidate C4 estimates ($\hat{\theta}_{\text{NRC}} = -7.72, \hat{\theta}_{\omega\kappa} = +13.23$) collide with canonical GPIM prose (lines 1280, 1291–1360) and Figures 3–6. | **Track B.1** |
| `04_empirical_cases` | `section4.tex` lines 1493–1554 | Conflates Column 2 parsimonious Chile estimates ($+3.29 / -3.15$) with the 5-term full-model capacity illustration ($+0.9583 / -0.9518$). | **Track B.2** |
| `04_empirical_cases` | `section4.tex` lines 1376, 1604 | Typos: `Peripheral Caiptalism` (line 1376) and `productive capacitieis` (line 1604). | **Track C.3** |
| `05_paper_architecture` | `section2.tex`–`section5.tex` | 6-section reader-facing division (merging Sec 2+3 into Sec 2 and splitting `section4.tex` at line 1127 into Sec 3 [Measurement] and Sec 4 [Results]). | **Track C.1** |
| `05_paper_architecture` | `appendixB.tex` line 2 | Heading says `Specification B` when the file actually contains `Specification A` full tables. | **Track C.3** |
| `05_paper_architecture` | `appendixE.tex` line 1 | Missing space in section heading: `Inferencefor`. | **Track C.3** |
| `05_paper_architecture` | `section4.tex` lines 413, 534, 1177 | Uses `[h]` and `[htbp]` float specifiers instead of `AGENTS.md`-locked `[h!]` or `[H]`. | **Track C.3** |
| `06_authorial_voice` | `section4.tex` lines 26, 1164, 1274, 1296, 1302–1325 | Leaks internal workflow tokens (`Candidate C4`, `Candidate 1`, `Protocol D03`) and retains `% AUTHOR NOTE` comments. | **Track C.3** |

---

## Navigation

- [[100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG|Previous: 01 Execution and Provenance Log]]
- [[100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT|Next: 03 Parked Tracks B, C, and D Blueprint]]
- [[100_editing/07_editing_passes/00M_Editing_Passes|Return to Editing Passes MOC]]
- [[100_editing/00M_Editing_Home|Return to Editing Home]]
