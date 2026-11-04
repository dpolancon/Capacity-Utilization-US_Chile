---
type: editing_pass
status: draft
depends_on:
  - chapter2_vault/100_editing/10_templates_and_protocols/ANTIGRAVITY_EDITING_INTAKE.md
  - chapter2_vault/100_editing/00_control/CURRENT_EDITING_STATE.md
  - chapter2_vault/100_editing/00_control/AUTHORITY_AND_PRECEDENCE.md
  - chapter2_vault/100_editing/00_control/AUTHORITY_RECONCILIATION.md
  - chapter2_vault/100_editing/00_control/AUTHORIAL_DECISION_REGISTER.md
  - chapter2_vault/100_editing/00_control/OPEN_GATES_AND_HOLDS.md
  - chapter2_vault/100_editing/01_argument_backbone/ARGUMENTATIVE_BACKBONE.md
  - chapter2_vault/06_paper_facing/00E_Chapter2_PaperFacing_Constitution.md
  - chapter2_vault/06_paper_facing/00N_Chapter2_PaperFacing_MAP.md
  - chapter2_vault/06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-03
updated_by: ANTIGRAVITY_EDITING_PASS_01_2026_11_03
layer: editing
role: authority_and_argument_check
stage: documentation
tags:
  - chapter2/editing
  - chapter2/governance
  - chapter2/argument-check
---

# 02 Authority and Argument Check

This note compares the native paper-facing authority files with later authorial decisions, proposes exact bounded amendments for future author review (keeping native files strictly unmodified during this pass), and tests the six sections against the argumentative backbone.

---

## 1. Native Authority vs. Later Authorial Decisions

A rigorous comparison reveals substantial theoretical congruence alongside specific documentary divergences that require formal authorial reconciliation:

| Dimension | Native Repository Lock | Later Authorial Decision (Editing_Center / P9) | Reconciliation Analysis & Disposition |
|---|---|---|---|
| **Title & Identity** | *"Demand-Led Profitability and Structural Crisis of Capitalism in Chile and the United States during the Fordist Era"* (`AGENTS.md`) | *"The Internally Divided Firm and Market Anarchy: Distribution and Productive Capacity"* (`AUTHORIAL_DECISION_REGISTER`) | The later title reflects the sharp focus on the firm-level micro-foundation and the structural transformation of accumulation into capacity. Native `AGENTS.md` should be amended upon author approval. |
| **Section Architecture** | 6 conceptual sections in `00N_Chapter2_PaperFacing_MAP.md` (1. The unresolved problem, 2. The reconstruction across levels, 3. The hinge object: $\theta$, 4. Empirical reconstruction logic, 5. Comparative determination: center and periphery, 6. Bounded conclusion) | 6 reader-facing sections in P9 / `EDITING_READINESS_PACKAGE.md` (1. Introduction, 2. The Internally Divided Firm and Productive Capacity, 3. Measurement and Empirical Construction, 4. Capacity Utilization in the United States and Chile, 5. Unbalanced Growth and Historical Realization, 6. Conclusion) | The two maps correspond 1-to-1 in burden and internal sequence. `00N` defines functional burdens; the P9 headings provide standard academic paper packaging. Both preserve the 6-section constraint over the superseded 7-section outline. |
| **Growth & Variable Notation** | Dot notation for growth rates ($\dot{Y}, \dot{K}$), $q = \Delta \ln(K^{\text{ME}}/L)$, uppercase levels, lowercase log-levels (`AGENTS.md`, `00S`). | $y, k$ for log levels; $g_Y, g_K$ for growth rates; $A/a, B/b$ and $Q=K/L, q$ as level/growth pairs; $\mu, \chi, \kappa$ locked (`AUTHORIAL_DECISION_REGISTER`). | The conventions are mathematically identical. The later convention favors $g_Y, g_K$ over dot notation for typesetting clarity in empirical and regression contexts, and defines explicit level/growth pairs. |
| **Capital Measurement Principle** | Older empirical paths allowed net current-cost and gross-stock lineages side by side (`00S`, legacy notes). | **Physical capital in operation** is the sole binding measurement principle (`2_5D_PHYSICAL_CAPITAL_INPUT_AUDIT`). Price, survival, and valuation gates remain open. | Old stocks must not be relabeled as physical capacity. The distinction between monetary wealth/depreciation and physical surviving machinery in service must be explicitly maintained. |
| **Wage-Pressure Weighting** | Older models tested raw wage share $\omega_t$ or IPP-weighted constructions. | Productive investment share weighting: $C = \omega s_P$, where $s_P = (I_{\text{ME}} + I_{\text{NRC}}) / I_{\text{total}}$. Raw $\omega$ retained alongside $C$. | Author decision locked. Does not assert IP is unproductive, but restricts the capacity denominator to physical plant and equipment. |

---

## 2. Proposed Exact Bounded Amendments

In accordance with instructions, **native authority files remain unchanged in this session**. The exact text deltas below are prepared for future author adoption:

### Amendment A: Title and Repo Identity in `AGENTS.md`
```markdown
<<<< EXISTING
## Repo identity

Chapter 2 dissertation pipeline: "Demand-Led Profitability and Structural Crisis of Capitalism
in Chile and the United States during the Fordist Era."
====
## Repo identity

Chapter 2 dissertation pipeline: "The Internally Divided Firm and Market Anarchy: Distribution
and Productive Capacity." (Historical project title: "Demand-Led Profitability and Structural
Crisis of Capitalism in Chile and the United States during the Fordist Era.")
>>>>
```

### Amendment B: Section Mapping Bridge in `00N_Chapter2_PaperFacing_MAP.md`
Insert a synchronization table in `00N` linking the constitutional functional burdens to the reader-facing paper sections:
```markdown
### Reader-Facing Section Title Harmonization

| Functional Burden (`00N`) | Reader-Facing Section Title (P9 / Manuscript) |
|---|---|
| Section 1 — The unresolved problem | Section 1 — Introduction |
| Section 2 — The reconstruction across levels | Section 2 — The Internally Divided Firm and Productive Capacity |
| Section 3 — The hinge object: $\theta$ | Section 3 — Measurement and Empirical Construction |
| Section 4 — Empirical reconstruction logic | Section 4 — Capacity Utilization in the United States and Chile |
| Section 5 — Comparative determination: center and periphery | Section 5 — Unbalanced Growth and Historical Realization |
| Section 6 — Bounded conclusion | Section 6 — Conclusion |
```

### Amendment C: Notation Bridge in `00S_Chapter2_Symbology_and_Notation_Lock.md`
Add explicit dual representation for growth rates to Section 1 Master Notation Table:
```markdown
| Role | Symbol | Description & Usage Constraints |
| :--- | :--- | :--- |
| **Output Growth Rate** | $g_Y$ or $\dot{y}$ | Proportional growth rate of real output $\Delta \ln Y_t$. In paper prose and empirical specifications, $g_Y$ is preferred over dot notation. |
| **Capital Growth Rate** | $g_K$ or $\dot{k}$ | Proportional growth rate of productive capital stock $\Delta \ln K_t$. In paper prose and empirical specifications, $g_K$ is preferred over dot notation. |
| **Labor Productivity & Growth** | $A$ / $a$ | Level $A = Y/L$; proportional growth rate $a = \Delta \ln A$. |
| **Capital Productivity & Growth** | $B$ / $b$ | Level $B = Y/K$; proportional growth rate $b = \Delta \ln B$. |
| **Mechanization & Growth** | $Q$ / $q$ | Level $Q = K/L$; proportional growth rate $q = \Delta \ln Q$. |
| **Wage-Pressure Index** | $C_t$ | $C_t = \omega_t \cdot s_{P,t}$, where $s_{P,t} = \frac{I_{t}^{\text{ME}} + I_{t}^{\text{NRC}}}{I_{t}^{\text{total}}}$ is the productive investment share of nonresidential investment. Raw wage share $\omega_t$ remains reported alongside $C_t$. |
```

---

## 3. Testing Section Burdens Against the Argumentative Backbone

The locked argumentative backbone is:
$$\text{internally divided firm and market anarchy} \longrightarrow \text{distributive conflict} \longrightarrow \text{technique choice and productive reinvestment} \longrightarrow \text{capacity formation} \longrightarrow \text{realization through effective demand}$$

Below, each of the six sections is tested against this chain:

### Section 1: Introduction
- **Chain Responsibilities:** Opens with capacity utilization as an unresolved structural problem rather than an empirical residual or given ratio. Poses the fundamental question: how does accumulation translate into productive capacity under capitalist disequilibrium?
- **Progression:** Introduces the central contribution (endogenizing transformation elasticity $\theta$ to distribution $\omega$), the structural causal proposition, and the progression from aggregate accumulation to heterogeneous capital in the United States, and then to balance-of-payments external constraints in Chile.
- **Burden Test:** **PASS.** Directly advances the backbone without detouring into long literature catalogues or premature estimator debates.

### Section 2: The Internally Divided Firm and Productive Capacity
- **Chain Responsibilities:** Derives the micro-to-macro link. Inside the firm, conflicting managerial imperatives (labor control vs. technical coordination) establish that technique choice is governed by class conflict and wage pressure. Market anarchy prevents smooth macroeconomic proportionality.
- **Normal Path Closure:** Explicitly constructs the counterfactual normal path:
  $$g_{Y^p}^N = \theta^N(\omega) g_K^N, \qquad \mu^N = 1$$
  Normal utilization is a theoretical benchmark whose reproduction conditions may fail historically, not an empirical attractor.
- **Burden Test:** **PASS.** Carries the movement from the internally divided firm to technique choice, productive reinvestment, and capacity formation. Keeps assumptions and essential derivations in the main body.

### Section 3: Measurement and Empirical Construction
- **Chain Responsibilities:** Translates the theoretical concepts into measurement discipline. Governed by the principle of **physical capital in operation** (gross surviving plant and equipment in service), strictly distinct from financial asset value or depreciated book value.
- **Observable vs. Recovered:** $Y, K, \omega$ are observed; $\theta(\omega), Y^p, \mu$ are structurally recovered. Defines the productive investment share $s_P$ and wage-pressure index $C = \omega s_P$ while keeping raw $\omega$ visible. Pinch-year normalization ($\mu_{t_0} = 1$) anchors the index level without defining the object.
- **Burden Test:** **PASS.** Clarifies that capacity is latent and recovered downstream of $\theta$; avoids treating gross stock as capacity itself.

### Section 4: Capacity Utilization in the United States and Chile
- **Chain Responsibilities:** Reports the empirical recovery across structural contexts:
  1. US aggregate accumulation: linear baseline and distributive interaction.
  2. US heterogeneous capital: plant scale ($k^{\text{NRC}}$) and mechanization composition ($\kappa = k^{\text{ME}} - k^{\text{NRC}}$).
  3. Chile peripheral economy: structural foreign-exchange bottlenecks and import constraints.
- **Empirical Boundaries:** Maintains contrary signs and model tensions visible. Treats Chile as strictly exploratory. Separates parsimonious regression coefficients from full-model capacity illustrations.
- **Burden Test:** **PASS.** Preserves empirical discipline without claiming unvalidated capacity estimates as final truth.

### Section 5: Unbalanced Growth and Historical Realization
- **Chain Responsibilities:** Investigates the realization of capacity through effective demand. Shows that disequilibrium is constitutive of capitalist accumulation. Distributive conflict conditions technique choice and capacity growth, while autonomous demand and investment determine realized output.
- **Causal Demarcation:** Emphasizes that $\theta \neq 1$ does not alone prove demand failure; realization failure requires demonstrating the breakdown of reproduction conditions and the tension between capacity formation and effective demand.
- **Burden Test:** **PASS.** Connects capacity formation to realization through effective demand, grounded in concrete institutional and class dynamics rather than generic "structural mechanism" prose.

### Section 6: Bounded Conclusion
- **Chain Responsibilities:** Restates the core reconstruction and stops cleanly. Summarizes what was reconstructed (capacity utilization as a structurally mediated object), what was clarified (endogenization of $\theta$ to distribution and composition), and what comparison was enabled (center vs. periphery under distinct structural determinations).
- **Scope Ceilings:** Strictly refrains from claiming a complete crisis theory, full profitability system, or complete dependency model. Leaves broader architectures for subsequent dissertation chapters.
- **Burden Test:** **PASS.** Maintains scientific restraint and respects the constitutional boundary.

---

## Navigation

- [[100_editing/07_editing_passes/2026-11-03_pass01/01_INTAKE_AND_SOURCE_MAP|Previous: Intake and Source Map]]
- [[100_editing/07_editing_passes/2026-11-03_pass01/03_PASSAGE_REVIEW|Next: Passage Review]]
- [[100_editing/00M_Editing_Home|Return to Editing Home]]
