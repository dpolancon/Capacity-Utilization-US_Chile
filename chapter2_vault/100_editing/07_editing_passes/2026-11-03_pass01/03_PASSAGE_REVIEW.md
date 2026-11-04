---
type: editing_pass
status: draft
depends_on:
  - chapter2_vault/100_editing/10_templates_and_protocols/ANTIGRAVITY_EDITING_INTAKE.md
  - chapter2_vault/100_editing/00_control/CURRENT_EDITING_STATE.md
  - chapter2_vault/100_editing/00_control/AUTHORIAL_DECISION_REGISTER.md
  - chapter2_vault/100_editing/00_control/OPEN_GATES_AND_HOLDS.md
  - chapter2_vault/100_editing/06_authorial_voice/AUTHORIAL_CONSTITUTION_BRIDGE.md
  - chapter2_vault/100_editing/06_authorial_voice/PROSE_ADOPTION_LEDGER.md
  - chapter2_vault/100_editing/90_source_record/raw_payloads/JMP_2_5B_R_2026-11-01/bfd908ab1706add0__AUTHORIAL_CONSTITUTION_v0_1.md.txt
  - chapter2_vault/100_editing/90_source_record/raw_payloads/JMP_2_5B_R_2026-11-01/45cd08befa01ef0d__MEASUREMENT_BEFORE_AFTER.md.txt
  - chapter2_vault/100_editing/90_source_record/raw_payloads/JMP_2_5B_R_2026-11-01/99e6a27c920809c6__PRODUCTIVE_REINVESTMENT_BEFORE_AFTER.md.txt
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-03
updated_by: ANTIGRAVITY_EDITING_PASS_01_2026_11_03
layer: editing
role: passage_review
stage: documentation
tags:
  - chapter2/editing
  - chapter2/passage-review
  - chapter2/authorial-voice
---

# 03 Passage Review: Capital Measurement and Productive Reinvestment

This note reviews the two candidate passage proposals staged in Editing_Center against their exact originals and the Authorial Constitution (`AUTHORIAL_CONSTITUTION v0.1`). Both passages are currently classified as **Pending Author Adjudication** in [[100_editing/06_authorial_voice/PROSE_ADOPTION_LEDGER]].

---

## 1. Passage 1: Capital in Operation (Section 3.1a)

### Text Comparison

| Baseline Manuscript (`section4.tex`, lines 25–34) | Proposed Revision (`MEASUREMENT_BEFORE_AFTER.md`) |
|---|---|
| Productive capacity depends on capital goods still physically in operation. The capital stock measure adequate for estimating capacity is the gross real stock $K^{G,R}_{j,t}$, weighted exclusively by a physical survival schedule. Productive capacity $Y^p_t$ is itself a latent variable, recovered through the estimation of the transformation elasticity $\theta$ [section reference]; the gross real GPIM stock is the accumulation variable $k_t$ included in my estimation equation, not a measure of capacity itself. A machine whose book value has fallen to zero, but remains in service until it is physically retired, still should be counted as physical capital in operation. | Productive capacity depends on capital goods still physically in operation. A machine whose book value has fallen to zero, but remains in service until it is physically retired, should still be counted as physical capital in operation. I therefore distinguish the surviving stock from its depreciated monetary value.<br><br>A gross real stock weighted by a physical survival schedule would measure accumulated capital still in operation. Its construction requires real investment for the same producing sector, with explicit prices and retirement assumptions. The aggregate and heterogeneous-capital US estimates use net current-cost stocks.<br><br>Productive capacity itself remains unobserved. Its construction also depends on the technique implemented, potential productivity and labor services under normal operating conditions. |

### Analysis of Semantic and Structural Changes

1. **Movement of Concrete Exemplar:** The machine-in-service exemplar ("A machine whose book value has fallen to zero...") is moved forward to directly follow the opening thesis sentence. This grounds the physical-capital principle in an intuitive concrete image before introducing technical distinctions.
2. **First-Person Responsibility:** The explicit authorial voice ("I therefore distinguish the surviving stock from its depreciated monetary value") is introduced, maintaining continuity with nearby manuscript sentences ("I therefore distinguish two types of measurement...").
3. **Substantive Qualification of Gross Stock:** The original draft claimed that the gross real GPIM stock is the accumulation variable $k_t$ included in the estimation equation. However, the forensic source audits (P4/P7/2.5C) established that the older S50/S61 empirical regressions actually used BEA net current-cost stock sources. The revision replaces an inaccurate empirical assertion with a conditional conceptual statement: *"A gross real stock weighted by a physical survival schedule would measure accumulated capital still in operation. Its construction requires real investment for the same producing sector, with explicit prices and retirement assumptions."*
4. **Empirical Input Disclosure:** The sentence *"The aggregate and heterogeneous-capital US estimates use net current-cost stocks"* provides essential empirical transparency. It correctly qualifies the staged results without improperly relabeling them.
5. **Specification of Latent Capacity:** The revision replaces the vague assertion that estimating $\theta$ recovers latent capacity with the explicit structural conditions: capacity construction depends on the technique implemented, potential productivity, and labor services under normal operating conditions.

### Constitutional and Voice Evaluation

- **Semantic Invariance (Constitution §4):** The revision corrects an empirical inaccuracy (the actual stock used in regressions) while preserving the core economic proposition: capacity depends on surviving physical assets in service, not financial valuation.
- **Claim-Ceiling Protection (§6):** The revision respects the claim ceiling: it admits that existing US regressions rely on net current-cost series, preventing an unvalidated gross-capacity claim.
- **Authorial Restraint:** The tone remains direct, sober, and first-person responsible. It avoids synthetic, overly fluent marketing language.

---

## 2. Passage 2: Productive Reinvestment and Distribution (Section 3.1b)

### Text Comparison

| Before: P5 Synthetic Audit Report | Proposed Reader-Facing Revision (`PRODUCTIVE_REINVESTMENT_BEFORE_AFTER.md`) |
|---|---|
| From 1959 to 1960, productive investment rises from $30.805 to $33.516 billion. NOS falls from $49.776 to $47.915 billion; GOS falls from $76.464 to $75.475 billion. Investment relative to NOS rises from 61.89% to 69.95%, and investment relative to GOS rises from 40.29% to 44.41%. Both a larger numerator and a smaller denominator contribute. | In 1960, equipment and structures received $84.6 of every $100 of nonfinancial corporations' nonresidential investment. Compensation accounted for 63.9% of their gross value added. I weight this compensation share by the share of investment going to equipment and structures, giving an investment-weighted wage-pressure index of 54.0%. The index combines distribution with the allocation of investment.<br><br>Between 1959 and 1960, the compensation share rose from 62.9% to 63.9%, while nominal productive investment increased from $30.805 billion to $33.516 billion. Net operating surplus fell from $49.776 billion to $47.915 billion. Investment relative to net surplus therefore rose from 61.9% to 69.9%. With consumption of fixed capital included in surplus, the corresponding ratio rose from 40.3% to 44.4%. The rise reflects both a larger investment flow and a smaller surplus. |

### Upstream Definition Required Before Passage

As recorded in `PRODUCTIVE_REINVESTMENT_BEFORE_AFTER.md`, this narrative example must be immediately preceded by its formal accounting definitions:
> *"I define productive investment as expenditure on equipment and nonresidential structures. Its share of nonfinancial corporations' nonresidential investment is $s_P = (I_{\text{ME}} + I_{\text{NRC}}) / I_{\text{total}}$. The investment-weighted measure is $C = \omega s_P$, where $\omega$ is compensation divided by gross value added. Intellectual-property investment remains in the denominator."*

### Analysis of Semantic and Structural Changes

1. **Shift from Internal Audit to Reader-Facing Exposition:** The "before" text was an internal numerical checkpoint. The proposed text transforms raw numbers into an economic exposition that clarifies how distributive shares interact with investment allocation.
2. **Grounding the Wage-Pressure Index ($C$):** Introduces the 1960 baseline values: equipment and structures received $\$84.6$ per $\$100$ ($s_P = 84.6\%$), compensation share was $63.9\%$, yielding $C = 54.0\%$. This makes the new index intuitively transparent.
3. **Dual Ratio Tracking:** Explains the investment/surplus movement across both net (NOS: $61.9\% \rightarrow 69.9\%$) and gross (GOS: $40.3\% \rightarrow 44.4\%$) concepts, tracing both numerator expansion ($\$30.805\text{B} \rightarrow \$33.516\text{B}$) and denominator contraction ($\$49.776\text{B} \rightarrow \$47.915\text{B}$).
4. **Admissibility and Evidentiary Boundaries:** The proposal strictly distinguishes an observed historical accounting ratio from a behavioral reinvestment response ($\chi$) or a capacity elasticity ($\theta$). It avoids claiming that IP investment is unproductive, noting that IP remains included in total investment.

### Numerical Verification Trace

Every numerical value reported in the proposed text has been verified against the R-produced tables (`selected_examples.csv` from run 004):
- 1960 Productive investment share: $84.63\% \rightarrow \$84.6$ per $\$100$.
- 1960 Compensation share ($\omega$): $63.85\% \rightarrow 63.9\%$.
- 1960 Weighted index ($C = \omega s_P$): $54.04\% \rightarrow 54.0\%$.
- 1959 Compensation share: $62.89\% \rightarrow 62.9\%$.
- 1959 Nominal productive investment: $\$30.805$ billion.
- 1960 Nominal productive investment: $\$33.516$ billion.
- 1959 Net Operating Surplus (NOS): $\$49.776$ billion.
- 1960 Net Operating Surplus (NOS): $\$47.915$ billion.
- Investment / NOS: $61.89\% \rightarrow 61.9\%$ (1959) to $69.95\% \rightarrow 69.9\%$ (1960).
- Investment / GOS: $40.29\% \rightarrow 40.3\%$ (1959) to $44.41\% \rightarrow 44.4\%$ (1960).

*Numerical drift across all displayed values: 0.00.*

---

## 3. Authorial Governance and Independent Review Caveat

In strict accordance with **Authorial Constitution §5**:
> *"The rewrite model must not be the sole authority certifying fidelity. Verification compares original + revision and evaluates meaning/evidence rather than style rationale."*

The findings above represent a comprehensive documentation and semantic self-check. They prepare the exact textual and quantitative evidence for human decision-making. **They do not constitute an independent certification of fidelity or authorial adoption.** 

Both passages remain classified as `Pending Author Adjudication` in [[100_editing/06_authorial_voice/PROSE_ADOPTION_LEDGER]]. The LaTeX manuscripts in `chapter2_paper/` remain untouched until the author formally approves the exact wording.

---

## Navigation

- [[100_editing/07_editing_passes/2026-11-03_pass01/02_AUTHORITY_AND_ARGUMENT_CHECK|Previous: Authority and Argument Check]]
- [[100_editing/07_editing_passes/2026-11-03_pass01/04_AUTHOR_HANDOFF|Next: Author Handoff]]
- [[100_editing/00M_Editing_Home|Return to Editing Home]]
