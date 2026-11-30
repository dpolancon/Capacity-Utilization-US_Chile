---
type: session_handoff
status: active
depends_on:
  - chapter2_vault/100_editing/00_control/CURRENT_EDITING_STATE.md
  - chapter2_vault/100_editing/00_control/OPEN_GATES_AND_HOLDS.md
  - chapter2_vault/100_editing/09_handoffs_and_review_gates/00_HANDOFF_REGISTRY.md
  - chapter2_vault/100_editing/09_handoffs_and_review_gates/2026-11-30_session_handoff_physical_capital_pass03_to_pass05.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-30
updated_by: JMP_MICHAEL_EDITS_TRAVEL_HANDOFF
layer: editing
role: handoff
stage: documentation
tags:
  - chapter2/editing
  - chapter2/handoff
  - chapter2/jmp
  - chapter2/michael-ash-edits
  - chapter2/chile-reestimation
---

# Session Handoff & Prospecting Roadmap — Michael Ash JMP Compliance, Chile Re-Estimation & 4-Repo Travel Sync

## 1. Session Identity & 4-Repo Travel Sync Manifest

- **Handoff Date:** 2026-11-30 (pre-travel checkpoint)
- **Active JMP Manuscript:** `C:\ReposGitHub\Capacity-Utilization-US_Chile\chapter2_paper\Chapter2_5.0\main.tex`
- **Standalone JMP Wrapper:** `C:\ReposGitHub\phd-dissertation\jobmkt_paper\` (currently on the 2026-10-30 / 2026-09-30 baseline; to be refreshed once `Chapter2_5.0` completes the roadmap below)
- **Advisor Feedback Source:** `C:\ReposGitHub\phd-dissertation\editing_vault\mash_feedback\` (`03_Annotation_Ledger.md`, `04_General_Comments_Register.md`, `01_Meeting_Decision_Brief.md`) and `editing_vault\jmp_intellectual_audit_2026-10-30\` (`00_Executive_and_Decisions.md`, `05_Architecture_and_Revision_Queue.md`)
- **Chile Capital Data Provider:** `C:\ReposGitHub\paper-k-stock\data\provider\kstock\harmonized_series_2003CLP_1900_2024.csv` (locked to `K-Stock-Harmonization` commit `cc5b88a` via `provider.lock.yml`; supersedes direct cloning of `K-Stock-Harmonization`)
- **US Capital Data Provider (Reference/Audit Only):** `C:\ReposGitHub\US-BEA-Income-FixedAssets-Dataset` (synced on `main` at `af67374`; US `C4-Warmup` inputs are already staged inside `Capacity-Utilization-US_Chile`)

### Companion Prior Handoff
This note builds directly on [[100_editing/09_handoffs_and_review_gates/2026-11-30_session_handoff_physical_capital_pass03_to_pass05]], which locked:
- US physical operating capital baseline (`C4-Warmup`, pre-1901 warm-up, $s_P$ denominator fix),
- 100,000-pass fixed-$b$ Monte Carlo verification ($t^* > 2.09$),
- FWL orthogonalization preservation,
- 7 regenerated US/comparative publication figures + 3 main US tables,
- Chile parsimonious (`table_specCL_main.tex` Col. 2) vs. 5-term Figure 7 prose separation,
- Normal counterfactual notation ($g_{Y^p}^N = \theta^N(\omega)g_K^N, \mu^N = 1$) and gross discard rate $z$ vs. net depreciation $\delta$.

---

## 2. Prospecting Roadmap: Pending Tasks for a Michael-Compliant JMP

### Track 1 (P0) — Formal, Empirical & Provenance Blockers
1. **Repair Optimization Sign & Curvature (`A089`, `A090`, `R01`):**
   - **Target:** `chapter2_paper/Chapter2_5.0/section3.tex` (around line 68) and `appendixB.tex`.
   - **Action:** Substitute $a = \Phi(q)$ explicitly before optimization; reconcile cost minimization $\min_q c(q) = q(1-\omega) - \Phi(q)$ with the sign-reversed surplus maximization in subsequent equations; state feasible $q$ domain and corner conditions; justify the quadratic functional form as a tractable local parameterization (or show which comparative statics hold for any concave $\Phi(q)$).
2. **Repair Measurement-Error Attenuation Logic (`R03`):**
   - **Target:** `chapter2_paper/Chapter2_5.0/section3.tex` (around line 207).
   - **Action:** Correct the logical non-sequitur claiming that downward attenuation bias reinforces that true $\theta < 1$.
3. **Chile Re-Estimation Using `paper-k-stock` Final Dataset (`Q01`, `R07`):**
   - **Source:** `paper-k-stock/data/provider/kstock/harmonized_series_2003CLP_1900_2024.csv` (and `data/derived/exercise1/exercise1_accounting_panel_1940_2024.csv`).
   - **Action:**
     - Eliminate the upstream `NR = ME + NRC` double-counting bug (ensure $K^{\text{NRC}}$ uses pure nonresidential structures rather than total nonresidential capital, so $K^{\text{cap}} = K^{\text{ME}} + K^{\text{NRC}}$ does not count machinery twice).
     - Re-run Chile threshold/CMPR estimation, reconcile the `0.425` (prose) vs. `0.383` (profile minimum) threshold discrepancy (`R07`), verify fixed-$b$ / bootstrap critical values, and regenerate Chile tables (`table_specCL_main.tex`, `table_specCL_regimes.tex`), Chile figures, and the comparative Figure 7 (`fig_sec5_combined_mu.pdf`).
4. **Scrub Residual Net-GPIM Figure Notes (Pass 06 Carryover):**
   - **Target:** `chapter2_paper/Chapter2_5.0/section4.tex` (lines 1295–1346).
   - **Action:** Remove or update any lingering net-GPIM numbers (`0.58`, `0.60`) in figure notes so every displayed number matches `C4-Warmup`.

### Track 2 (P1) — Michael Ash's Core Substantive & Structural Edits
5. **Plain-Language Question, Contribution & Method Compression (`E03`, `E08`, `E09`, `A092`, `A094`):**
   - Rewrite `section1.tex` opening (BLUF by paragraph 2) to state the question, how Chapter 2 differs from Chapter 1, and the main US/Chile findings in plain language before methods.
   - Distinguish original theoretical/data work from established estimators (GPIM, IM-OLS, fixed-$b$); move textbook derivations and long search grids to appendices while keeping identifying assumptions, selection rules, and consequential sensitivities in the main text.
6. **Explain Time-Varying $\hat{\theta}_t$ Reconstruction (`A098`, `A103`):**
   - Explicitly show the algebraic chain from estimated constant interaction coefficients + observed shifters ($C_t, \kappa_t, p_t^\kappa$) to the reconstructed path $\hat{\theta}_t$, clarifying that it is *not* a Kalman filter or time-varying parameter state-space model.
7. **Bound Framing, Supply/Demand Separation & Scope Pruning (`A076–A080`, `A083`, `A085`, `A087`, `A088`):**
   - `A076`/`A077` (`section1.tex:17`): Drop "identically"; clarify whether Blecker & Setterfield (2019) and Kurz (1986) exemplify or critique the proportionality assumption.
   - `A078`/`A079` (`section2.tex:66`): Separate sub-unit capacity formation ($\theta < 1$) from persistent excess capacity relative to demand; trim the idle-capacity digression.
   - `A083`/`A085`: State the restricted technique-choice assumption being modeled and unpack the constant-unemployment labor-market closure.
   - `A087`/`A088` (`section2.tex:407`): Prune the out-of-scope IPP/patents/financially-reversible-assets digression; avoid implying centralized accumulation guarantees $\theta = 1$.
8. **Empirical & Methodological Clarifications (`A091`, `A099`, `A106`, `A107`):**
   - `A091`: Explain how Weibull service lives and survival schedules are assigned and validated vs. direct asset-level observation.
   - `A099` (`section4.tex:1276`): Make the Shin LM null (cointegration) explicit so "never rejects the null" cannot be misread.
   - `A106` (`section4.tex:1408`): Report the exact candidate date universe and trimming window for the "two historical break points."
   - `A107`: Audit and explain why 2007–2009 does not show a deeper drop in the US $\mu_t$ series.

### Track 3 (P2) — Michael Ash's Local Wording, Exhibits & Typo Fixes
- `A081`: Keep the praised Vidal paragraph and trim/replace the preceding paragraph.
- `A082` (`section2.tex:253`): Spell out `CU-LS` ("capital-using, labor-saving") on first appearance.
- `A084` (`section2.tex:370`): Fix `inter-departamental` $\to$ `inter-departmental` and add a concise explanation.
- `A093` (`section4.tex:215`): Fix grammar ("is might become contaminated") and clarify CFC contamination of GVA wage shares.
- `A095` (`section4.tex:603`): Clarify "household income (compensation of employees plus mixed income)" vs. capital income.
- `A096`: Define "Effective Wage Pressure" cleanly on first appearance.
- `A100`, `A101` (`appendixC.tex:83`), `A102` (`section4.tex:1301`): Fix table line spacing; label Spec B Set 2 table and regime-shading figure explicitly as **U.S.**; add a verified citation for the structural accumulation regime shading.
- `A104` (`section4.tex:1355`), `A105` (`section4.tex:1361`): Fix typo `Caiptalism` $\to$ `Capitalism`; clarify `peripheral firms` $\to$ "firms in the periphery."

### Track 4 (Pass 06) — Clean Build, Standalone JMP Sync & Merge
9. **Clean Multi-Pass LaTeX Build:** Run `pdflatex` $\to$ `bibtex` $\to$ `pdflatex` $\times 2$ in `chapter2_paper/Chapter2_5.0/` and resolve undefined references (`app:chile_grid`, `fig:chile_master_capacity_panel`).
10. **Optional Section 5 Polish:** Decide whether to adopt `_editing_ai_detrace/phase2_exp01_section5/02_CANDIDATE_SECTION5.tex`.
11. **Standalone JMP Packaging & Merge:** Emit Pass 06 Material Passport, fast-forward merge `feat/ch2-vault-100-editing-intake-2026-11-03` into `main`, and sync the finalized `Chapter2_5.0/` into `phd-dissertation/jobmkt_paper/` to rebuild `Polanco2026_JMP.pdf`.

---

## 3. Travel-Laptop Resumption Prompt

Copy and paste on the travel laptop after pulling `Capacity-Utilization-US_Chile`, `phd-dissertation`, `paper-k-stock`, and `US-BEA-Income-FixedAssets-Dataset`:

```markdown
Resume Chapter 2 JMP finalization on branch `feat/ch2-vault-100-editing-intake-2026-11-03` from:
- `chapter2_vault/100_editing/09_handoffs_and_review_gates/2026-11-30_session_handoff_jmp_michael_edits_roadmap.md`
- `chapter2_vault/100_editing/09_handoffs_and_review_gates/2026-11-30_session_handoff_physical_capital_pass03_to_pass05.md`
- Michael Ash feedback ledger in `phd-dissertation/editing_vault/mash_feedback/03_Annotation_Ledger.md` (`A076–A107`)

Priority order:
1. Track 1 (P0): Re-estimate Chile using `paper-k-stock/data/provider/kstock/harmonized_series_2003CLP_1900_2024.csv` (fixing `Q01` NR=ME+NRC double-counting and `R07` 0.425 vs 0.383 threshold); fix `A089`/`A090`/`R01` optimization sign/curvature and `R03` attenuation logic in `section3.tex`; scrub residual net-GPIM notes in `section4.tex:1295-1346`.
2. Track 2 (P1) & Track 3 (P2): Execute Michael Ash's `E03`, `E08–E09`, and `A076–A107` edits in `chapter2_paper/Chapter2_5.0/`.
3. Track 4 (Pass 06): Multi-pass clean LaTeX build, Material Passport, merge to `main`, and sync into `phd-dissertation/jobmkt_paper/` to rebuild `Polanco2026_JMP.pdf`.
```
