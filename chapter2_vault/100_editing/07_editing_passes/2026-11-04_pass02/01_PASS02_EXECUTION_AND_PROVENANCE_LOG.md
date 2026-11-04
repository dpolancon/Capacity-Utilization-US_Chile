---
type: editing_pass
status: active
depends_on:
  - chapter2_vault/100_editing/07_editing_passes/2026-11-03_pass01/04_AUTHOR_HANDOFF.md
  - chapter2_vault/100_editing/00_control/CURRENT_EDITING_STATE.md
  - chapter2_vault/100_editing/00_control/AUTHORITY_RECONCILIATION.md
  - chapter2_vault/100_editing/00_control/AUTHORIAL_DECISION_REGISTER.md
  - chapter2_vault/100_editing/00_control/OPEN_GATES_AND_HOLDS.md
  - chapter2_vault/100_editing/00_control/PASS_REGISTER.md
  - chapter2_vault/100_editing/06_authorial_voice/PROSE_ADOPTION_LEDGER.md
  - chapter2_vault/100_editing/09_handoffs_and_review_gates/PARKED_WORKFLOW_GATE.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-04
updated_by: ACADEMIC_PIPELINE_PASS02_TRACK_A_LOCK
layer: editing
role: execution_and_provenance_log
stage: documentation
tags:
  - chapter2/editing
  - chapter2/passes
  - chapter2/pass02
  - chapter2/provenance
---

# 01 Pass 02 Execution and Provenance Log

This note records the procedural execution, authorial ratifications, manuscript branching, figure overhaul, and SHA-256 cryptographic provenance completed between the closure of [[100_editing/07_editing_passes/2026-11-03_pass01/04_AUTHOR_HANDOFF|Pass 01 (2026-11-03_pass01)]] and the **Pass 02 Control-Plane Synchronization (`2026-11-04_pass02`)**.

---

## 1. Chronological Procedure Log (Pass 01 Handoff $\rightarrow$ Pass 02 Track A)

### 1.1 Track 1 Governance Synchronization & Authorial Ratifications (D1–D8)
Following the author's review of [[100_editing/07_editing_passes/2026-11-03_pass01/04_AUTHOR_HANDOFF|04 Author Handoff]], the following decisions were formally ratified and executed:
- **D1 (Title & Identity Lock):** Harmonized root `AGENTS.md` to the locked dissertation chapter title: *"The Internally Divided Firm and Market Anarchy: Distribution and Productive Capacity"* (retaining the historical Fordist-era title for git/archive continuity).
- **D2 (Six-Section Architecture Mapping):** Endorsed the 1-to-1 mapping between the constitutional functional burdens in [[06_paper_facing/00N_Chapter2_PaperFacing_MAP]] and the six reader-facing manuscript sections (*1. Introduction; 2. The Internally Divided Firm and Productive Capacity; 3. Measurement and Empirical Construction; 4. Capacity Utilization in the United States and Chile; 5. Unbalanced Growth and Historical Realization; 6. Conclusion*).
- **D3 (Symbology & Notation Lock):** Harmonized [[06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock]] to formally encode $g_Y, g_K$ alongside dot notation, level/growth pairs ($A/a, B/b, Q/q$), physical depletion rate $z$ vs. net economic depreciation $\delta$, and the productive investment-weighted wage-pressure index $C = \omega s_P$ ($s_P = (I_{\text{ME}} + I_{\text{NRC}})/I_{\text{total}}$) alongside raw $\omega$.
- **D4 & D5 (Scoped Passage Adoptions):** Ratified the adoption of the Capital Measurement passage (Section 3.1a) and Productive Reinvestment accounting exposition (Section 3.1b, using checked 1959–1960 BEA NFC accounts: $s_P = 84.6\%$, $\omega = 63.9\%$, $C = 54.0\%$). *(Note: Pass 02 audit uncovered an unauthorized `(Candidate C4)` alteration on line 26 of `Chapter2_5.0/section4.tex`; restoration of the verified net current-cost disclosure is queued in [[100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT|Parked Track B.1]]).*
- **D6 (Layered Empirical Estimand Lock):** Locked the empirical progression from **Specification A** (proportional aggregate expansion $\theta_K(\omega)$) to **Specification B** (composition-mediated response $\theta(\kappa, \omega)$), formally discarding Specification C (total R1 capacity response incorporating endogenous reinvestment $\chi$) from the Chapter 2 empirical scope.
- **D7 (Active Manuscript Target `Chapter2_5.0`):** Created `chapter2_paper/Chapter2_5.0/` branched from `chapter2_paper/Chapter2_4.0/` as the active editing workspace, preserving `Chapter2_3.0/` and `Chapter2_4.0/` as immutable historical baselines.
- **D8 (Publication Figure Overhaul):** Authorized and executed `codes/US_S60_publication_figures_overhaul.R` to resolve visual overlap, enforce zero series truncation (`coord_cartesian(..., expand = FALSE)`), and standardize all 7 publication figures to CJE/JPKE layout standards ($9.5 \times 5.2\text{ in}$).

---

## 2. Publication Figure Overhaul Provenance (`codes/US_S60_publication_figures_overhaul.R`)

All seven core empirical figures were regenerated directly from canonical S60/S61 CSV series in R with zero `ggplot2` truncation warnings and synchronized across four target directories (`chapter2_paper/Chapter2_5.0/figures/`, `output/US/PHYSICAL_CAPITAL_IN_OPERATION/figures/`, `output/US/S60_CAPACITY_RECOVERY/fig/`, and `chapter2_vault/06_paper_facing/figures/`):

| Figure File (`.pdf` & `.png`) | Manuscript Role | Key Visual & Series Fixes Enforced | SHA-256 Hash (`Chapter2_5.0/figures/*.pdf`) |
|---|---|---|---|
| `fig_us_specA_dual_theta_mu.pdf` | Fig. 1: US Spec A $\theta_t$ & $\mu_t$ | Full 1929–2024 axis (`expand = FALSE`), distinct Okabe-Ito palette, non-colliding callouts | `611C591B9FA2F115C2257540D78CCBEC69AE33D7EADD67455A520FA8FB17DE64` |
| `fig_us_specA_subregimes_omega_iota.pdf` | Fig. 2: US Spec A Sub-regimes ($\omega_t, \iota_t$) | Dual-panel vertical alignment with regime shading and explicit axis bounds | `49762D1501C935DF6E0BCB4A319A202F3719BB9B59069277D61FD663DC7B4D05` |
| `fig_us_specB_dual_theta_mu.pdf` | Fig. 3: US Spec B $\theta_t$ & $\mu_t$ | Complete post-war/long-run trajectory without upper/lower ribbon clipping | `C2281BED7A7134DB4C6E4AE2C94019BDCBCBABB3744D0A9ADE684293B3A90FB3` |
| `fig_us_specB_driving_forces.pdf` | Fig. 4: US Spec B Driving Forces ($\kappa_t, \omega_t, p^\kappa_t$) | Clean facet/dual-axis separation and explicit legend hierarchy | `A14128E02809EABC4B492A3455AEF31377C541B4BAA3EA778D93D52631F495B1` |
| `fig_us_specB_aggregate_elasticity.pdf` | Fig. 5: US Spec B Aggregate Elasticity $\theta_{\text{agg},t}$ | Complete series plotted with structural benchmark reference line | `1BDE0178897C3A1D7DCDED22E8C76F9D04E8F71FF5277337DBD49C19F7D9596A` |
| `fig_us_specB_dkappa_slope.pdf` | Fig. 6: Marginal Composition Effect $\partial \theta / \partial \kappa$ | Full $\omega_t$-mediated slope schedule with zero label overlap | `8DA271BE21D606736A0D917CA29E7FE22B1B82C0CEC1859D2DBD82A66C69AB42` |
| `fig_sec5_combined_mu.pdf` | Fig. 7: Comparative US & Chile $\mu_t$ | Complete 1929–2024 US and 1960–2024 Chile utilization trajectories | `718FAD0130FF14531F81900FC99DD4E546130D24C25F931EB0677F5F29802252` |

---

## 3. Cryptographic Provenance Ledger (Pass 02 Snapshot)

Every authority file, R script, and active manuscript file inspected at the Pass 02 Track A gate is recorded below with its SHA-256 hash:

| File Path | SHA-256 Hash | Status at Pass 02 Gate |
|---|---|---|
| `AGENTS.md` | `723A2A54A32D5BE1EBB1D3EAC12D02B4B060D652513E9B9DB05991AB68CB7015` | Synchronized (D1 Title Lock) |
| `chapter2_vault/06_paper_facing/00E_Chapter2_PaperFacing_Constitution.md` | `1B53D161902E1F7B2955C1AE82F34C5BF44D296A731FE772E21D58A6359D5D7A` | Unchanged Native Authority |
| `chapter2_vault/06_paper_facing/00N_Chapter2_PaperFacing_MAP.md` | `45418E4CB07E5DD6EEFB146ABB7BC87AD3AC7769DFEEE196125D39C8669201E4` | Synchronized (D2 6-Section Map) |
| `chapter2_vault/06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock.md` | `D88EFB1937D00B642E0BFFFAAFBD0FE92F112A3043E88939FC27C59502C38C46` | Synchronized (D3 Notation Lock) |
| `codes/US_S60_publication_figures_overhaul.R` | `4F0E1EAB8BA0B3FAD83A3C0733D7F1F4DA79E40DD8B3C26B918EBA87844D5CB2` | Executed Cleanly (0 warnings) |
| `chapter2_paper/Chapter2_5.0/main.tex` | `89EF041E6A2B63178F3B410E5FAC0446BE085918BA8F98DBDF10D820DA14277B` | Active Manuscript Root |
| `chapter2_paper/Chapter2_5.0/main.pdf` | `3D098FB0C2B80A3FA196924C02E1424BF55512BC4371699F750DA33EBE516561` | Compiled Build (101 pp., 0 errors) |
| `chapter2_paper/Chapter2_5.0/section1.tex` | `A5FA59ADD498AB08EB4CF74EEFB4002D54F7206D0EB3077E857647151E0A7A13` | Audited (Clean) |
| `chapter2_paper/Chapter2_5.0/section2.tex` | `C5D9488AC776E86FBED813FD88A306460C7C2F34F786A7F1F1BA0CB0EEBFF380` | Queued for Track C.1 |
| `chapter2_paper/Chapter2_5.0/section3.tex` | `0DA64886326CD6D943C872EC34826CEF57FDD99DCF9D8D205CD660DB499FA5D4` | Queued for Track C.1 & C.2 |
| `chapter2_paper/Chapter2_5.0/section4.tex` | `C41B4B7877FE01A1E8F3A5921072284FBC2DCDD1493EFB181B4B33068367334A` | **CRITICAL:** Queued for Track B.1, B.2 & C.3 |
| `chapter2_paper/Chapter2_5.0/section5.tex` | `F360A65246FBC9BB586D9B3E848FB7E3E2FC19172493403BF6440D4F674D4021` | Queued for Track C.1 |
| `chapter2_paper/Chapter2_5.0/section6.tex` | `D810F673020C654EB09E67BEC18AF726D4F30C2FE61524ED7155B018270D54F0` | Audited (Matches GPIM Baseline) |
| `chapter2_paper/Chapter2_5.0/appendixA.tex` | `2758EBC2CDCCB60B2986986C09389D703E5146A7269500E52D968B3A2409CC91` | Audited |
| `chapter2_paper/Chapter2_5.0/appendixB.tex` | `6BF199CC0E322C7517F297BB57784AC6B075B89076AD2FF8F7CD72F2EA3DD00E` | Queued for Track C.3 (Title Bug) |
| `chapter2_paper/Chapter2_5.0/appendixC.tex` | `697A9445B2574A27529C10757FC2A1EA661369EB7B00C59B916BF75D72901042` | Audited |
| `chapter2_paper/Chapter2_5.0/appendixD.tex` | `9D7AAF1486BA6A761A5CD00D38EC421E1B9A1EBA302C5E4CDCD887BFE29CC1E3` | Audited |
| `chapter2_paper/Chapter2_5.0/appendixE.tex` | `4E3037505BAA9791A41FB3AF762FF9C15D79193DBC62EC61CEAD010C79B89317` | Queued for Track C.3 (Heading Typo) |
| `chapter2_paper/Chapter2_5.0/appendixF.tex` | `1A64BB9E63ED1931A775182D5F58AA40375193D589561EB35C02A7C8D7F7F8BA` | Audited |
| `chapter2_paper/Chapter2_5.0/tables/table_specA_set2_nva_main.tex` | `B1DB9810C77D210F2CEFF2229541E947B2346BC4C3B7CCC6CF7A179419C68847` | **Contaminated (Candidate C4)** — Queued for Track B.1 |
| `chapter2_paper/Chapter2_5.0/tables/table_specB_set2_nva_main.tex` | `DC3065A8E0A534302D31AB3F8B32D05824E2675078FBFFAA2143D89D3C30BB6F` | **Contaminated (Candidate C4)** — Queued for Track B.1 |
| `chapter2_paper/Chapter2_3.0/tables/table_specA_set2_nva_main.tex` | `E4310B18280A172DB59D572159235E2E9290F2801DEDBF6CE1BED0ADFD4446CE` | Canonical GPIM Reference Table (Spec A) |
| `chapter2_paper/Chapter2_3.0/tables/table_specB_set2_nva_main.tex` | `05B6ACB0D3FD083517BA2D6322E4C607879FB32BED7EBC1C9F53011C2B666014` | Canonical GPIM Reference Table (Spec B) |
| `chapter2_paper/Chapter2_5.0/tables/table_specCL_main.tex` | `5E747B76435C39F09412F9B692ED6A2C140E6BDEEC09AE5F893FF5E5DAA98F99` | Canonical Chile Main Table (Parsimonious) |

---

## Navigation

- [[100_editing/07_editing_passes/2026-11-04_pass02/02_MANUSCRIPT_V5_DISCREPANCY_AUDIT|Next: 02 Manuscript v5.0 Discrepancy Audit]]
- [[100_editing/07_editing_passes/2026-11-04_pass02/03_PARKED_TRACKS_B_C_D_BLUEPRINT|Jump to: 03 Parked Tracks B, C, and D Blueprint]]
- [[100_editing/07_editing_passes/00M_Editing_Passes|Return to Editing Passes MOC]]
- [[100_editing/00M_Editing_Home|Return to Editing Home]]
