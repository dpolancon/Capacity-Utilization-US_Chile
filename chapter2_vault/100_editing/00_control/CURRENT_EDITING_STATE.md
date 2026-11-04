---
type: editing_control
status: active
depends_on:
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/02_MANUSCRIPT_V5_DISCREPANCY_AUDIT.md
  - chapter2_vault/100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-04
updated_by: ACADEMIC_PIPELINE_PASS02_TRACK_A_LOCK
layer: editing
role: current_state
stage: documentation
tags:
  - chapter2/editing
  - chapter2/current-state
---

# Current editing state

The workflow is at **Pass 02 Control-Plane Closure (`parked_at_track_B_C_D_gate`)**. Governance synchronization (Track A) and the publication figure overhaul are complete; manuscript table/prose reconciliation (**Track B**), section-by-section architecture and prose surgery (**Track C**), and final integrity/committee verification (**Track D**) are formally parked with line-numbered blueprints awaiting modular author execution.

## Settled working direction and completed actions (through Pass 02)

- **Native authority synchronized (D1–D3):** Root `AGENTS.md`, [[06_paper_facing/00N_Chapter2_PaperFacing_MAP]], and [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]] are harmonized with the locked chapter title, six-section functional mapping, growth notation ($g_Y, g_K$ alongside dot notation; $A/a, B/b, Q/q$; depletion $z$ vs. depreciation $\delta$), and productive investment-weighted wage pressure ($C = \omega s_P$).
- **Active manuscript target established (`D7`):** `chapter2_paper/Chapter2_5.0/` is branched from `Chapter2_4.0` as the active editing workspace, preserving `Chapter2_3.0/` and `Chapter2_4.0/` as immutable historical baselines.
- **Publication figures overhauled (`D8`):** All 7 core empirical figures were regenerated via `codes/US_S60_publication_figures_overhaul.R` ($9.5 \times 5.2\text{ in}$, zero truncation, `coord_cartesian(..., expand = FALSE)`) and synced across `Chapter2_5.0/figures/` and vault/output directories.
- **Core theoretical and empirical locks:**
  - R1 is the principal repair route; the normal path is a theoretically constructed counterfactual ($g_{Y^p}^{N}=\theta^{N}(\omega)g_K^{N}$ at $\mu^N=1$), not an assumed historical attractor.
  - The argumentative chain is: internally divided firm and market anarchy → distributive conflict → technique choice and reinvestment → capacity formation → realization through effective demand.
  - Empirical estimands unpack in layers from **Specification A** ($\theta_K(\omega)$) to **Specification B** ($\theta(\kappa, \omega)$); Specification C (total R1 capacity response including endogenous $\chi$) is discarded from Chapter 2 (`D6`).
  - Chile remains an exploratory peripheral application; parsimonious main-table estimates lead and stay distinct from the 5-term full-model capacity trajectory.
  - Physical capital in operation is the binding theoretical measurement principle, while existing US regressions rely on net current-cost GPIM stocks pending completion of physical-stock admissibility gates.

## Current boundary and parked repair tracks

A forensic audit of `chapter2_paper/Chapter2_5.0/` ([[100_editing/07_editing_passes/2026-11-04_pass02/02_MANUSCRIPT_V5_DISCREPANCY_AUDIT]]) identified an internal split in which unadmitted **Candidate C4** estimates were injected into `Chapter2_5.0/tables/table_specA_set2_nva_main.tex`, `table_specB_set2_nva_main.tex`, and lines 26, 1170, and 1282–1290 of `section4.tex`, colliding with the canonical S50/S61 GPIM estimates reported in the rest of `section4.tex`, the Abstract, the Conclusion, and Figures 1–7.

All pending manuscript repairs are organized into three modular, parked tracks in [[100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT]]:
1. **Parked Track B:** Econometric & Measurement Table–Prose–Figure Reconciliation (`Stage 2.5`).
2. **Parked Track C:** Section-by-Section Prose & Architecture Surgery (`Stage 2 / Stage 4`).
3. **Parked Track D:** Integrity Verification, Simulated Committee Review & Final Compilation (`Stages 2.5, 3, 4.5, 5`).

See [[100_editing/09_handoffs_and_review_gates/PARKED_WORKFLOW_GATE]], [[100_editing/00_control/OPEN_GATES_AND_HOLDS]], and [[100_editing/07_editing_passes/2026-11-04_pass02/01_PASS02_EXECUTION_AND_PROVENANCE_LOG]].
