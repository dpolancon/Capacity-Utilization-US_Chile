---
type: editing_pass
status: held
depends_on:
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/02_MANUSCRIPT_V5_DISCREPANCY_AUDIT.md
  - chapter2_vault/100_editing/00_control/OPEN_GATES_AND_HOLDS.md
  - chapter2_vault/100_editing/09_handoffs_and_review_gates/PARKED_WORKFLOW_GATE.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-04
updated_by: ACADEMIC_PIPELINE_PASS02_TRACK_A_LOCK
layer: editing
role: execution_blueprint
stage: documentation
tags:
  - chapter2/editing
  - chapter2/passes
  - chapter2/pass02
  - chapter2/blueprint
  - chapter2/open-gate
---

# 03 Parked Tracks B, C, and D Precision Implementation Blueprint

This note serves as the high-precision engineering blueprint for **Parked Tracks B, C, and D** in `chapter2_paper/Chapter2_5.0/`. Each track is compartmentalized with explicit entry gates, line-numbered file targets, exact replacement specifications, and verification checks so that the author can unpark and execute them one track at a time with full auditability.

---

## TRACK B: Econometric & Measurement Table–Prose–Figure Reconciliation (`Stage 2.5`)

- **Current Status:** `PARKED — AWAITING AUTHOR AUTHORIZATION GATE B`
- **Objective:** Eliminate the internal collision between Candidate C4 tables/paragraphs and the canonical S50/S61 GPIM series in `Chapter2_5.0`, disentangle the Chile parsimonious vs. full-model presentation, and enforce the scientific gate on physical-stock re-estimation.

### Sub-Task B.1 — US Spec A & Spec B Table–Prose–Figure Alignment
- **Author Decision Gate B.1:** Choose between:
  - **Option B.1a (Recommended — Canonical GPIM Restoration + Appendix Physical-Stock Gate):** Restore the canonical S50/S61 GPIM tables into `Chapter2_5.0/tables/` and align the three C4-altered passages in `section4.tex` so that Abstract, Main Text, Main Tables 4 & 5, Conclusion, and Figures 1–7 are 100% mathematically and numerically unified, while documenting the 11 physical-stock candidates (and Candidate C4's pre-1955 structures contraction diagnostic) in `appendixA.tex`.
  - **Option B.1b (Side-by-Side Diagnostic Framing):** Keep canonical GPIM as the primary baseline in Tables 4 & 5 and Figures 1–7, and add an explicit diagnostic subsection/table comparing GPIM net stocks against preliminary Weibull survival stocks (`Candidate C4`) with full disclosure of the structures initialization distortion.
- **Exact File & Line Targets (under Option B.1a):**
  1. `chapter2_paper/Chapter2_5.0/tables/table_specA_set2_nva_main.tex`:
     - Replace with canonical GPIM table from `chapter2_paper/Chapter2_3.0/tables/table_specA_set2_nva_main.tex` (SHA-256: `E4310B18280A172DB59D572159235E2E9290F2801DEDBF6CE1BED0ADFD4446CE`, reporting $\hat{\theta}_0 = 0.58^{***}$ / $0.65^{***}$, $\hat{\theta}_1 = -0.30^{**}$, $T = 97$).
  2. `chapter2_paper/Chapter2_5.0/tables/table_specB_set2_nva_main.tex`:
     - Replace with canonical GPIM table from `chapter2_paper/Chapter2_3.0/tables/table_specB_set2_nva_main.tex` (SHA-256: `05B6ACB0D3FD083517BA2D6322E4C607879FB32BED7EBC1C9F53011C2B666014`, reporting $\hat{\theta}_{\text{NRC}} \in [0.51, 0.61]$, $\hat{\theta}_{\omega\kappa} = -10.13^{**}, -7.93^{**}, -16.76^{***}$).
  3. `chapter2_paper/Chapter2_5.0/section4.tex` **lines 25–34** (Passage 1 — Capital Measurement):
     - Replace the unauthorized `(Candidate C4)` sentence on line 26 with the verified wording from [[100_editing/07_editing_passes/2026-11-03_pass01/03_PASSAGE_REVIEW]]:
       > *"Productive capacity depends on capital goods that remain physically in operation. A machine whose accounting value has fallen to zero still contributes to capacity so long as it has not been retired from the production line. In principle, the capital variable entering the capacity relation should therefore be a gross real stock weighted by a physical survival schedule rather than by economic depreciation \citep[p.~31]{OECD2001}. Productive capacity $Y^p_t$ remains latent and is recovered through the transformation elasticity $\theta$; the capital series $k_t$ enters the cointegrating relation as the accumulation regressor rather than as a proxy for capacity itself. The aggregate and heterogeneous-capital US estimates reported below use net current-cost GPIM stocks as the empirical baseline, while Appendix~\ref{app:data} documents the physical survival stock candidates and the historical initialization gates required before gross physical series can replace the baseline regressions."*
  4. `chapter2_paper/Chapter2_5.0/section4.tex` **lines 1164–1175** (US Spec A Estimation Discussion):
     - Replace the C4 coefficients ($\hat{\theta}_0 = 4.07, \hat{\theta}_1 = -0.32$) on line 1170 with the canonical GPIM estimates from Table `\ref{tab:us_specA_main}` ($\hat{\theta}_0 = 0.58^{***}$ under NVA and $0.65^{***}$ under GVA; $\hat{\theta}_1 = -0.30^{**}$, $p < 0.05$, $T = 97$), restoring seamless continuity with lines 1212–1255 ($\theta_{1960} = 0.371$, $\theta_{2024} = 0.429$) and Figure 1.
  5. `chapter2_paper/Chapter2_5.0/section4.tex` **lines 1282–1290** (US Spec B Paragraphs C–E):
     - Replace the C4 numbers ($\hat{\theta}_\kappa = 0.42, 1.06, 1.65$; $\hat{\theta}_{\kappa p} = 1.99, 2.51, 4.41$) with the canonical GPIM Spec B estimates from `Chapter2_3.0/section4.tex` and Table `\ref{tab:us_specB_main}`, restoring mathematical consistency with Paragraph B (line 1280: $\hat{\theta}_{\text{NRC}} \in [0.51, 0.61]$), Paragraph F (lines 1291–1294: $\hat{\theta}_{\omega\kappa} = -10.13^{**}, -7.93^{**}, -16.76^{***}$), Section 4.5.2 (lines 1301–1360: $\theta_\kappa^{\text{str}} = 0.39$), and Figures 3–6.

### Sub-Task B.2 — Chile Parsimonious vs. Full-Model Disentanglement
- **Exact File & Line Targets:**
  - `chapter2_paper/Chapter2_5.0/section4.tex` **lines 1493–1554**:
    - Explicitly frame the Chilean empirical section as an **exploratory peripheral application** per [[100_editing/04_empirical_cases/Chile/CHILE_EMPIRICAL_STATUS]].
    - On **line 1526**, remove the false attribution *"Using the point estimates from Column 2 of Table `\ref{tab:chile_distributive_comparison_main}`"* for the 5-term vector ($\hat{\theta}_1 = +0.6970, \hat{\theta}_2 = -0.1293, \hat{\theta}_3 = +0.9583, \hat{\theta}_4 = +0.6645, \hat{\theta}_5 = -0.9518$). State explicitly that Column 2 of Table `\ref{tab:chile_distributive_comparison_main}` reports the parsimonious cointegrating specification ($\hat{\theta}_{\omega\kappa} = +3.29^*$, $\hat{\theta}_{\omega\kappa D} = -3.15^*$, net post-1973 slope $+0.14$), whereas the continuous capacity and utilization trajectory plotted in Figure 7 is recovered from the uncentered 5-term full interaction specification ($\hat{\theta}_3 = +0.9583$, $\hat{\theta}_5 = -0.9518$, net post-1973 slope $+0.0065$, detailed in Appendix D).

### Sub-Task B.3 — Scientific Re-Estimation Hold Gate (Strict Pre-Conditions)
- No new R estimation run may overwrite the canonical tables until the author explicitly unparks and approves a scientific repair protocol addressing:
  1. **Physical Survival & Initialization (`CANDIDATE_READINESS.md`):** Resolving the pre-1955 structures contraction in Weibull/Lognormal gross-stock candidates.
  2. **Matched-Vintage Valuation (`PRICE_SURVIVAL_AND_VALUATION.md`):** Resolving BEA NFC matched-vintage investment price deflators vs. historical-cost book ratios.
  3. **Full-Design Inference (`INFERENCE_REPAIR_PROTOCOL.md`):** Enforcing full polynomial trend design and full-system covariance matrices for interaction terms under Vogelsang (2024) IM-OLS fixed-$b$ critical values without pre-estimation FWL distortion.

---

## TRACK C: Section-by-Section Prose & Architecture Repair (`Stage 2 / Stage 4`)

- **Current Status:** `PARKED — AWAITING AUTHOR AUTHORIZATION GATE C`
- **Blocking Dependency:** Should be executed after (or jointly with) Track B so prose edits operate on reconciled numbers.

### Sub-Task C.1 — Six-Section Reader-Facing Structural Alignment
- **Author Decision Gate C.1:** Choose between:
  - **Option C.1a (Full Physical Split & Merge Matching `00N` 1-to-1):**
    1. **Section 1 (`section1.tex`):** *Introduction* (Unchanged boundary).
    2. **Section 2 (`section2.tex`):** *The Internally Divided Firm and Productive Capacity* — merges conceptual framework (`section2.tex` lines 1–373) + formal analytical derivation (`section3.tex` lines 1–285), moving the historical realization discussion (`section2.tex` lines 374–444) to Section 5.
    3. **Section 3 (`section3.tex`):** *Measurement and Empirical Construction* — extracts `section4.tex` lines 1–1126 (Capital stock measurement, Shaikh NFC accounting corrections, productive reinvestment $s_P$, and econometric identification strategy).
    4. **Section 4 (`section4.tex`):** *Capacity Utilization in the United States and Chile* — extracts `section4.tex` lines 1127–1711 (US Spec A, US Spec B, and Chile empirical estimates and recovered $\mu_t$ trajectories).
    5. **Section 5 (`section5.tex`):** *Unbalanced Growth and Historical Realization* — integrates `section2.tex` lines 374–444 with `section5.tex` comparative political economy synthesis.
    6. **Section 6 (`section6.tex`):** *Conclusion*.
  - **Option C.1b (Non-Destructive Heading & Bridge Harmonization):**
    - Keep the existing file boundaries (`section1.tex`–`section6.tex`) intact to preserve all internal `\label` andexternal cross-references, while updating section/subsection titles and transitional signposting to mirror the 6 constitutional burdens.

### Sub-Task C.2 — Formal Backbone & Counterfactual Notation Repairs in `section3.tex`
- **Exact File & Line Targets:**
  1. `chapter2_paper/Chapter2_5.0/section3.tex` **lines 162–172** (Definition 1):
     - Write the normal-path counterfactual closure explicitly as $g_{Y^p}^N = \theta^N(\omega)\,g_K^N$ evaluated at normal capacity utilization $\mu^N = 1$ per [[100_editing/01_argument_backbone/R1_CAPACITY_BRIDGE]].
  2. `chapter2_paper/Chapter2_5.0/section3.tex` **lines 180–188**:
     - Distinguish the physical depletion/discard rate $z$ of gross capital in operation from the net economic depreciation rate $\delta$ in the accumulation law $g_K^N = \chi^N r^N - z$ (or clarify the net vs. gross parameterization explicitly) per [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]].
  3. `chapter2_paper/Chapter2_5.0/section3.tex` **line 216 & line 228**:
     - Line 216: Replace `"into and extensive margin"` $\rightarrow$ `"into an extensive margin"`.
     - Line 228: Replace `"rate of accumulation of accumulation"` $\rightarrow$ `"rate of accumulation"`.

### Sub-Task C.3 — Appendix Headings, Float Specifiers & Authorial Voice Cleanup
- **Exact File & Line Targets:**
  1. `chapter2_paper/Chapter2_5.0/appendixB.tex` **line 2**:
     - Replace `\section{Appendix: United States Specification B --- Full Estimation Results}` $\rightarrow$ `\section{Appendix: United States Specification A --- Full Estimation Results}`.
  2. `chapter2_paper/Chapter2_5.0/appendixE.tex` **line 1**:
     - Replace `\section{Appendix: Critical Values and Inferencefor the Cointegration Diagnostics}` $\rightarrow$ `\section{Appendix: Critical Values and Inference for the Cointegration Diagnostics}`.
  3. `chapter2_paper/Chapter2_5.0/section4.tex` **lines 413, 534, 1177**:
     - Enforce `AGENTS.md` float lock by changing `\begin{table}[h]` (lines 413, 534) and `\begin{figure}[htbp]` (line 1177) to `[h!]`.
  4. `chapter2_paper/Chapter2_5.0/section4.tex` **lines 1376, 1604**:
     - Line 1376: Replace `Peripheral Caiptalism` $\rightarrow$ `Peripheral Capitalism`.
     - Line 1604: Replace `productive capacitieis` $\rightarrow$ `productive capacities`.
  5. `chapter2_paper/Chapter2_5.0/section4.tex` **lines 1164, 1274, 1296, 1302–1325**:
     - Remove `% AUTHOR NOTE` comment blocks (lines 1305, 1320–1325) and replace internal pipeline labels (`Candidate C4`, `Candidate 1`, `Set 2`, `Protocol D03`) with self-contained economic descriptions per [[100_editing/06_authorial_voice/VOICE_PROFILE_AND_LIMITS]].

---

## TRACK D: Integrity Verification, Committee Review & Final Compilation (`Stages 2.5, 3, 4.5, 5`)

- **Current Status:** `PARKED — AWAITING COMPLETION OF TRACKS B & C`
- **Sub-Task D.1 (100% Numerical & Claim Trace):** Verify every number in `Chapter2_5.0` against [[100_editing/05_paper_architecture/CLAIM_TO_EVIDENCE_MAP]] and [[100_editing/05_paper_architecture/NUMERICAL_CLAIM_TRACE]].
- **Sub-Task D.2 (Simulated Committee & Advisor Review):** Run `academic-paper-reviewer` consuming `profiles/committees/umass-pe.md` and `profiles/advisors/michael-ash.md` (with [[07_WrittingSkills_and_Rules/C02_Advisor_Michael_Facing_Exposition_Prompt]] lexical constraints).
- **Sub-Task D.3 (Final Multi-Pass Compilation & Vault Closure):** Execute `pdflatex` $\rightarrow$ `bibtex` $\rightarrow$ `pdflatex` $\rightarrow$ `pdflatex` on `chapter2_paper/Chapter2_5.0/main.tex`, verify 0 errors and 0 undefined citations/references, and log final SHA-256 hashes in Pass 03.

---

## Navigation

- [[100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG|01 Execution and Provenance Log]]
- [[100_editing/07_editing_passes/2026-11-04_pass02/02_MANUSCRIPT_V5_DISCREPANCY_AUDIT|02 Manuscript v5.0 Discrepancy Audit]]
- [[100_editing/09_handoffs_and_review_gates/PARKED_WORKFLOW_GATE|Return to Parked Workflow Gate]]
- [[100_editing/00M_Editing_Home|Return to Editing Home]]
