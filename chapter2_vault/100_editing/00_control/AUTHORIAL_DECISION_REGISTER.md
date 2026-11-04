---
type: decision_record
status: active
depends_on:
  - chapter2_vault/100_editing/07_editing_passes/2026-11-03_pass01/04_AUTHOR_HANDOFF.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-04
updated_by: ACADEMIC_PIPELINE_PASS02_TRACK_A_LOCK
layer: editing
role: authorial_control
stage: documentation
tags:
  - chapter2/editing
  - chapter2/decisions
---

# Authorial decision register

## 1. Standing theoretical, measurement, and presentation locks

| Decision | Status |
|---|---|
| R1 is the principal repair route | Author-directed working lock |
| Normal path is a constructed counterfactual ($g_{Y^p}^N = \theta^N(\omega)g_K^N, \mu^N = 1$); historical realization remains open | Author-directed working lock |
| Endogenize $\theta$ to distribution $\omega$ | Author-directed working lock |
| Use $y,k$ for log levels and $g_Y,g_K$ (alongside dot notation) for growth | Ratified & reconciled in [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]] (2026-11-03) |
| Use $Q=K/L$ and $q$ for its growth; $A/a$ and $B/b$ as level/growth pairs | Ratified & reconciled in [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]] (2026-11-03) |
| Use productive investment share $s_P$ for the wage-pressure weighting ($C = \omega s_P$) | Ratified & reconciled in [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]] (2026-11-03) |
| Unpack empirical estimands from Spec A ($\theta_K$) to Spec B ($\theta(\kappa,\omega)$); discard Spec C (endogenous $\chi$) | Ratified authorial lock (2026-11-03) |
| Keep Chile exploratory | Author-directed empirical boundary |
| Retain conditional evidence now; develop structural identification later | Author-directed empirical boundary |
| Parsimonious Chile coefficients lead; full-model capacity illustration stays separate | Author-directed presentation lock (enforced in **Parked Track B.2**) |
| Do not lock prose solely through the rewrite model | Constitutional authorial boundary |

---

## 2. Chronological Authorial Ratification Log (Pass 01 $\rightarrow$ Pass 02)

| ID & Date | Decision Object | Alternatives Considered | Evidence Consulted | Downstream Files Affected |
|---|---|---|---|---|
| **D1** (2026-11-03) | Chapter 2 Identity & Title Lock | (a) Keep historical Fordist title; (b) Adopt *The Internally Divided Firm and Market Anarchy: Distribution and Productive Capacity* | [[100_editing/07_editing_passes/2026-11-03_pass01/02_AUTHORITY_AND_ARGUMENT_CHECK]], [[100_editing/05_paper_architecture/TITLE_CONTRIBUTION_ABSTRACT]] | `AGENTS.md`, `Chapter2_5.0/main.tex` |
| **D2** (2026-11-03) | 6-Section Functional & Reader-Facing Mapping | (a) Retain legacy 7-section or merged Section 4 map; (b) Endorse 1-to-1 mapping with 6 named reader-facing sections | [[06_paper_facing/00N_Chapter2_PaperFacing_MAP]], [[100_editing/05_paper_architecture/SIX_SECTION_STRUCTURE]] | `00N_Chapter2_PaperFacing_MAP.md`, queued in **Parked Track C.1** |
| **D3** (2026-11-03) | Symbology & Growth/Wage-Pressure Lock | (a) Dot notation only; (b) Harmonize $g_Y,g_K$, $A/a, B/b, Q/q$, $z$ vs. $\delta$, and $C = \omega s_P$ | [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]], [[100_editing/02_measurement_accounting/INVESTMENT_WEIGHTED_WAGE_PRESSURE]] | `00S_Chapter2_Symbology_and_Notation_Lock.md`, queued in **Parked Track C.2** |
| **D4** (2026-11-03) | Section 3.1a Capital Measurement Passage Adoption | (a) Keep v3.0/v4.0 claim that regressions use gross physical stocks; (b) Adopt scoped passage disclosing net current-cost GPIM baseline while maintaining physical survival in principle | [[100_editing/07_editing_passes/2026-11-03_pass01/03_PASSAGE_REVIEW]], [[100_editing/02_measurement_accounting/PHYSICAL_CAPITAL_IN_OPERATION]] | `Chapter2_5.0/section4.tex` (lines 25–34; restoration of exact verified wording queued in **Parked Track B.1**) |
| **D5** (2026-11-03) | Section 3.1b Productive Reinvestment Passage Adoption | (a) Omit numerical accounting example; (b) Adopt checked 1959–1960 BEA NFC exposition ($s_P = 84.6\%, \omega = 63.9\%, C = 54.0\%$) | [[100_editing/07_editing_passes/2026-11-03_pass01/03_PASSAGE_REVIEW]], [[100_editing/02_measurement_accounting/PRODUCTIVE_REINVESTMENT]] | `Chapter2_5.0/section4.tex` (Section 3.1b), [[100_editing/06_authorial_voice/PROSE_ADOPTION_LEDGER]] |
| **D6** (2026-11-03) | Empirical Estimand Selection | (a) Spec A only; (b) Spec B only; (c) Spec A + Spec B layered progression, discarding Spec C | [[100_editing/03_econometrics_inference/EMPIRICAL_ESTIMANDS]] | `Chapter2_5.0/section3.tex`, `section4.tex` |
| **D7** (2026-11-03) | Active Manuscript Workspace Branch (`Chapter2_5.0`) | (a) Edit `Chapter2_4.0` in place; (b) Create `Chapter2_5.0` branched from `Chapter2_4.0` | [[100_editing/07_editing_passes/2026-11-03_pass01/01_INTAKE_AND_SOURCE_MAP]] | `chapter2_paper/Chapter2_5.0/` |
| **D8** (2026-11-04) | Publication Figure Overhaul & Truncation Repair | Regenerate all 7 publication figures in R with `coord_cartesian(..., expand = FALSE)` and CJE/JPKE styling | `codes/US_S60_publication_figures_overhaul.R` | `Chapter2_5.0/figures/*.pdf` and synced output/vault figure folders |
| **D9** (2026-11-04) | Modular Track A Completion & Parking of Tracks B, C, D | Complete Vault Control-Plane Sync (Track A) with Pass 02 audit logs first; park Tracks B, C, and D with high-precision blueprints | [[100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT]] | `chapter2_vault/100_editing/` control & Pass 02 notes |
