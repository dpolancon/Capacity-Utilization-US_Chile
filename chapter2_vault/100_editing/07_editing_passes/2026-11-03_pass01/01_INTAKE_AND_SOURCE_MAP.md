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
  - chapter2_vault/100_editing/06_authorial_voice/AUTHORIAL_CONSTITUTION_BRIDGE.md
  - chapter2_vault/100_editing/06_authorial_voice/PROSE_ADOPTION_LEDGER.md
  - chapter2_vault/100_editing/09_handoffs_and_review_gates/PARKED_WORKFLOW_GATE.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-03
updated_by: ANTIGRAVITY_EDITING_PASS_01_2026_11_03
layer: editing
role: intake_and_source_map
stage: documentation
tags:
  - chapter2/editing
  - chapter2/intake
  - chapter2/source-map
---

# 01 Intake and Source Map

This note documents the actual starting state of the repository, evaluates candidate manuscripts, records the exact files read with their SHA-256 hashes, catalogs unavailable external dependencies, and demarcates the Chapter 2 empirical project from preserved historical projects.

---

## 1. Actual Repository State

A preflight inspection of `Capacity-Utilization-US_Chile` at session intake (2026-11-03) establishes the following baseline:

- **Active Git Branch:** `feat/ch2-vault-100-editing-intake-2026-11-03` (matches deployment handoff branch).
- **Head Commit:** `0032b65 docs: expand comprehensive self-contained readme with upstream fetcher architectures`.
- **Working-Tree Modifications:**
  - `chapter2_vault/DEPENDENCY_MANIFEST.md` (modified: records editing layer hierarchy and link to [[100_editing/00_control/AUTHORITY_RECONCILIATION]]).
  - `chapter2_vault/_INDEX.md` (modified: records editing and human-mediation layer navigation).
- **Untracked Directories:**
  - `chapter2_vault/100_editing/` (staged deployment of Editing_Center documentation, controls, and raw payloads; preserved without modification).
- **Manuscript and Scientific Integrity:** All empirical code (`codes/`), data pipeline directories (`data/`), estimation output tables and figures (`output/`), LaTeX manuscripts (`chapter2_paper/`), and reports (`reports/`) remain clean, unmodified, and untouched.

---

## 2. Authoritative Manuscript Candidates

`AGENTS.md` directs that paper source versions reside under `chapter2_paper/01_Versions/` and reports under `reports/`. However, inspection of the native directory tree reveals multiple active and historical manuscript versions under `chapter2_paper/`:

| Candidate Directory | Main Source File | Date Modified | Status & Architectural Context |
|---|---|---|---|
| `chapter2_paper/Chapter2_3.0/` | `main.tex`, `section[1-6].tex` | 2026-08-18 / 2026-08-21 | Complete Chapter 2 build as of August 2026; compiled PDF `Chapter2_V3.0.pdf` (2,006,862 bytes). Lines 25–36 of `section4.tex` match the historical baseline passage identically. |
| `chapter2_paper/Chapter2_4.0/` | `main.tex`, `section[1-6].tex` | 2026-09-30 | Candidate created in commit `b87bb40` incorporating `_editing_ai_detrace` experiments and patches in sections 2, 4, and 5; compiled PDF `main.pdf` (2,003,366 bytes). Lines 25–36 of `section4.tex` remain identical to v3.0. |
| `chapter2_paper/WP_Chapter2_2.0/` | `WP_Chapter2_2.0.tex` | 2026-08-14 | Working Paper format variant; includes standalone and dual-axis figure assets. |
| `chapter2_paper/paper_tex_3.0/` | `main.tex` | 2026-08-16 | Earlier intermediate LaTeX build structure. |

### Source Provenance of the Baseline Passage (`jobmkt_paper/section4.tex`)
In the Editing_Center raw payloads (e.g. `45cd08befa01ef0d__MEASUREMENT_BEFORE_AFTER.md.txt`), the baseline capital measurement passage is referenced as `jobmkt_paper/section4.tex`, lines 25–34. Verification against `EXTERNAL_DEPENDENCY_MAP.csv` (lines 46–57) confirms that `jobmkt_paper` was the author's path in `C:\ReposGitHub\phd-dissertation\jobmkt_paper\`, whose contents map directly to `chapter2_paper/Chapter2_3.0/` (and `Chapter2_4.0/`) within this repository. 

Lines 25–36 of `chapter2_paper/Chapter2_3.0/section4.tex` and `chapter2_paper/Chapter2_4.0/section4.tex` read:
> *"Productive capacity depends on capital goods still physically in operation. The capital stock measure adequate for estimating capacity is the gross real stock $K^{G,R}_{j,t}$, weighted exclusively by a physical survival schedule. Productive capacity $Y^p_t$ is itself a latent variable, recovered through the estimation of the transformation elasticity $\theta$ (\cref{sec:3:analytical_framework}); the gross real GPIM stock is the accumulation variable $k_t$ included in my estimation equation, not a measure of capacity itself. A machine whose book value has fallen to zero, but remains in service until it is physically retired, still should be counted as physical capital in operation. The OECD manual confirms that the gross stock, valued at 'as new' prices, 'is widely used as a broad indicator of the productive capacity of a country' \citep[p.31]{OECD2001}."*

Because neither `Chapter2_3.0` nor `Chapter2_4.0` has been ratified by a formal authorial lock as the sole sovereign manuscript, **both candidates are held as competing references**. In accordance with Section 1 of [[100_editing/10_templates_and_protocols/ANTIGRAVITY_EDITING_INTAKE]], documentation comparisons proceed directly against the preserved original excerpts without prematurely privileging either candidate.

---

## 3. Evidence Read and Source Hashes

Every file examined during this intake has been verified and hashed using SHA-256:

| File Path | SHA-256 Hash | Category / Role |
|---|---|---|
| `chapter2_vault/100_editing/10_templates_and_protocols/ANTIGRAVITY_EDITING_INTAKE.md` | `E3E5DB79DCE2D84AE79D98A62A66B5EBB249884E70087BCCCA67197FD38492E5` | Launcher & Intake Protocol |
| `chapter2_vault/100_editing/00M_Editing_Home.md` | `CEDC37E088F75A978F66AC34C90AED1C77829EBED5B97FCCC70A33E3275467FD` | Editing Map of Content |
| `chapter2_vault/100_editing/00_control/CURRENT_EDITING_STATE.md` | `71BFEAEEAA07FA68855C8898A831DF6B2C718566798EE4CEF0097D7C2B0B0A0C` | Current State Control |
| `chapter2_vault/100_editing/00_control/AUTHORITY_AND_PRECEDENCE.md` | `FC9CE12EA817E14A89AE7F38AC80A4EEFE43E64DE93261616058129AF07025A2` | Governance & Precedence |
| `chapter2_vault/100_editing/00_control/AUTHORITY_RECONCILIATION.md` | `BF81C2A3306DFC331FB2D7E899633E10E17EFB9D5221DD1FA6A1EF5253DBCC29` | Reconciliation Gate |
| `chapter2_vault/100_editing/00_control/AUTHORIAL_DECISION_REGISTER.md` | `8B1EAF63D11DF092F87B19A4223007BC513802A6D4C30AE0B78DE152EA81A5AF` | Author Decisions Register |
| `chapter2_vault/100_editing/00_control/OPEN_GATES_AND_HOLDS.md` | `85A177D478BF6660B7DE6C4A999C5F70D3FCD5894F2EB1719666DC477D49D075` | Open Scientific Gates |
| `chapter2_vault/100_editing/01_argument_backbone/ARGUMENTATIVE_BACKBONE.md` | `93A79EAB35A9DD619D55BD57B4550938769894C36428166129DA92F9E55F2FC7` | Core Backbone Definition |
| `chapter2_vault/100_editing/06_authorial_voice/AUTHORIAL_CONSTITUTION_BRIDGE.md` | `3816BE624257B9E0C96E6F5E7B5629FFE110E5BB24B9F9A58EA66C7BF22C7772` | Procedural Bridge |
| `chapter2_vault/100_editing/06_authorial_voice/PROSE_ADOPTION_LEDGER.md` | `F05E19A3E3ECE1346BF40FFA6B296EC622000A10871B624B3FC31C2BB3C5C4E7` | Adoption Ledger |
| `chapter2_vault/100_editing/09_handoffs_and_review_gates/PARKED_WORKFLOW_GATE.md` | `C0910AD1308241B71CCCD0E1B9C136223C0BA3CB56A9807175BD68DA48F006DC` | Resumption Point Gate |
| `chapter2_vault/06_paper_facing/00E_Chapter2_PaperFacing_Constitution.md` | `1B53D161902E1F7B2955C1AE82F34C5BF44D296A731FE772E21D58A6359D5D7A` | Native Constitution |
| `chapter2_vault/06_paper_facing/00N_Chapter2_PaperFacing_MAP.md` | `80E72ADF38F235C9686A1FF14A6987FA10CA3F756DEE6E0E32BFA8CC5DE005D3` | Native Section Map |
| `chapter2_vault/06_paper_facing/00S_Chapter2_Symbology_and_Notation_Lock.md` | `CA805DDEE606D2B32AE43358CB86193618EDCD42423E8377A76D3D15DAF577DE` | Native Symbology Lock |
| `.../JMP_2_5B_R_2026-11-01/243abeeaa617211a__FINAL_REVIEW_GATE.md.txt` | `243ABEEAA617211A028C116CDE616876E5ED425A87CCE897B06086119BDBD34A` | P10 Review Gate Payload |
| `.../JMP_2_5B_R_2026-11-01/9c4c46860a689745__EDITING_READINESS_PACKAGE.md.txt` | `9C4C46860A689745D27EDD43E5DB7489256E7A31E274BF857AB9FFEF5CC011E1` | P9 Editing Readiness |
| `.../JMP_2_5B_R_2026-11-01/bfd908ab1706add0__AUTHORIAL_CONSTITUTION_v0_1.md.txt` | `BFD908AB1706ADD07951F6826BE171C43F073BEB07CC0878B8181912542E788D` | Authorial Constitution |
| `.../JMP_2_5B_R_2026-11-01/45cd08befa01ef0d__MEASUREMENT_BEFORE_AFTER.md.txt` | `45CD08BEFA01EF0D2C1E304E1BAA59F695000AC47EC904199FD67B847E90C028` | Measurement Proposal |
| `.../JMP_2_5B_R_2026-11-01/99e6a27c920809c6__PRODUCTIVE_REINVESTMENT_BEFORE_AFTER.md.txt` | `99E6A27C920809C610B2CAD11B6650EF379E9D382FCA8C8C394F1E3FE0B10A66` | Reinvestment Proposal |
| `chapter2_paper/Chapter2_3.0/section4.tex` | `2E97B366A5D6DACDFEF8A7AE0BBB8D5B42668C1218BE928FDED1DC1F28C80353` | Manuscript v3.0 Section 4 |
| `chapter2_paper/Chapter2_4.0/section4.tex` | `98FAE31DD71DCA7C6988930A16F50EA8B4E5B13E6AC091B38BF378F96DB06074` | Manuscript v4.0 Section 4 |

---

## 4. Unavailable Dependencies and Bounded Scope

Inspection of `EXTERNAL_DEPENDENCY_MAP.csv` reveals several external dependencies referenced in the historical Editing_Center work that are external to this workspace:

1. **`C:\Users\User\OneDrive\Documents\ChatGPT\Editing_Center\...`**: The upstream multi-run work directory where runs `000` through `010` were executed. Preserved payloads in `90_source_record/raw_payloads/` serve as the frozen local evidence; external paths are not accessed.
2. **`C:\ReposGitHub\phd-dissertation\`**: Historical location of the dissertation repository.
3. **Independent Investment Deflators**: BEA NIPA Table investment price indexes by vintage for NFC nonresidential investment remain blocked by external API availability or unconfigured credentials. Staged files preserve existing series, but new deflator series are unavailable locally.
4. **Missing Corrected 2.5A Package**: Remains pinned as a documented gap; not reconstructed by assumption.

---

## 5. Demarcation of Chapter 2 vs. ROPE Historical Work

Preserved under `chapter2_vault/100_editing/90_source_record/` are extensive files and payloads originating from a parallel project: `ROPE` (*Review of Political Economy* article: *The Reconstruction of Capacity Utilization in Historical Perspective*).

- **Chapter 2 Empirical Paper (Primary Object):**
  - Title: *The Internally Divided Firm and Market Anarchy: Distribution and Productive Capacity* (or historical title in `AGENTS.md`).
  - Scope: Post-war United States (NFC nonresidential sector) and Chile (peripheral economy). Econometric identification of transformation elasticity $\theta(\omega)$, structural reconstruction of potential capacity $Y^p$, and derivation of utilization $\mu = Y / Y^p$.
- **ROPE Historical Paper (Methodological / Evidentiary Reference Only):**
  - Scope: Conceptual and historiographical reconstruction across Shaikh, Okishio, and McElhattan traditions; historical validation tests for 1990s capacity debates.
  - Role in this Intake: Governed strictly as a secondary methodological reference and craft calibration resource. Its files under `90_source_record/projects/ROPE_*` and `90_source_record/raw_payloads/ROPE_*` are not incorporated into Chapter 2 prose, tables, or model architecture unless explicitly authorized by the author.

---

## Navigation

- [[100_editing/07_editing_passes/2026-11-03_pass01/02_AUTHORITY_AND_ARGUMENT_CHECK|Next: Authority and Argument Check]]
- [[100_editing/07_editing_passes/00M_Editing_Passes|Return to Editing Passes MOC]]
- [[100_editing/00M_Editing_Home|Return to Editing Home]]
