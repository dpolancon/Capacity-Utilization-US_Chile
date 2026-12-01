---
type: setup_checklist
status: active
depends_on:
  - chapter2_vault/100_editing/00M_Editing_Home.md
  - chapter2_vault/100_editing/09_handoffs_and_review_gates/00_HANDOFF_REGISTRY.md
  - chapter2_vault/100_editing/09_handoffs_and_review_gates/2026-11-30_session_handoff_jmp_michael_edits_roadmap.md
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-30
updated_by: NEW_LAPTOP_SYNC_CHECKLIST
layer: editing
role: travel_setup
stage: documentation
tags:
  - chapter2/editing
  - chapter2/setup
  - chapter2/sync
  - chapter2/jmp
---

# New Laptop Sync & Setup Checklist (JMP Wrap-Up)

Use this checklist on the new/travel laptop to replicate the exact 4-repository workspace needed to complete the Michael-Ash-compliant JMP (`Chapter2_5.0`), re-estimate Chile using `paper-k-stock`, audit US BEA inputs if needed, and rebuild `Polanco2026_JMP.pdf`.

---

## 1. Pre-Clone Git Prerequisite (Windows)

Run once before cloning so long vault paths in `paper-k-stock` check out without errors:

```powershell
git config --global core.longpaths true
mkdir C:\ReposGitHub -Force
cd C:\ReposGitHub
```

*(Keeping the directory root at `C:\ReposGitHub\` preserves path compatibility across R scripts and vault links.)*

---

## 2. Core 4 Repositories to Clone & Checkout

| # | Repository | Branch to Checkout | Verified Sync Commit (2026-11-30) | Role in JMP Wrap-Up |
|---|---|---|---|---|
| 1 | `Capacity-Utilization-US_Chile` | `feat/ch2-vault-100-editing-intake-2026-11-03` | `3b573d3` *(+ this note)* | Active JMP manuscript (`chapter2_paper/Chapter2_5.0/`), US `C4-Warmup` pipeline, Chile estimation scripts, and editing vault |
| 2 | `phd-dissertation` | `feat/jmp-extraction` | `03491af` | Michael Ash's 111 annotations & JMP audit (`editing_vault/`), plus standalone JMP wrapper (`jobmkt_paper/`) |
| 3 | `paper-k-stock` | `main` | `36c63b4` | Final harmonized Chile capital stock dataset (`data/provider/kstock/harmonized_series_2003CLP_1900_2024.csv`, locked to `K-Stock-Harmonization` `cc5b88a`) |
| 4 | `US-BEA-Income-FixedAssets-Dataset` | `main` *(optional: `docs/sync-research-report-2026-11-30`)* | `af67374` (`c432406` on docs branch) | Upstream US BEA provider menu & staged tables for US data audits if needed |

### PowerShell Clone & Branch Setup (Fresh Laptop)

```powershell
cd C:\ReposGitHub

# 1. Active JMP & Chapter 2 repo
git clone https://github.com/dpolancon/Capacity-Utilization-US_Chile.git
git -C Capacity-Utilization-US_Chile checkout feat/ch2-vault-100-editing-intake-2026-11-03

# 2. Dissertation shell, Michael Ash feedback vault & standalone JMP wrapper
git clone https://github.com/dpolancon/phd-dissertation.git
git -C phd-dissertation checkout feat/jmp-extraction

# 3. Chile final capital stock provider & accounting panels
git clone https://github.com/dpolancon/paper-k-stock.git

# 4. US BEA provider dataset (read-only audit reference; never push directly to main)
git clone https://github.com/dpolancon/US-BEA-Income-FixedAssets-Dataset.git
```

### If Repos Already Exist on the New Laptop (Pull Update)

```powershell
git -C C:\ReposGitHub\Capacity-Utilization-US_Chile fetch origin
git -C C:\ReposGitHub\Capacity-Utilization-US_Chile checkout feat/ch2-vault-100-editing-intake-2026-11-03
git -C C:\ReposGitHub\Capacity-Utilization-US_Chile pull --ff-only origin feat/ch2-vault-100-editing-intake-2026-11-03

git -C C:\ReposGitHub\phd-dissertation fetch origin
git -C C:\ReposGitHub\phd-dissertation checkout feat/jmp-extraction
git -C C:\ReposGitHub\phd-dissertation pull --ff-only origin feat/jmp-extraction

git -C C:\ReposGitHub\paper-k-stock pull --ff-only origin main

git -C C:\ReposGitHub\US-BEA-Income-FixedAssets-Dataset fetch origin
git -C C:\ReposGitHub\US-BEA-Income-FixedAssets-Dataset pull --ff-only origin main
```

---

## 3. Optional / Non-Git Items to Transfer Separately

- **`academic-research-skills` (Optional Git Clone):**
  ```powershell
  git clone https://github.com/dpolancon/academic-research-skills.git C:\ReposGitHub\academic-research-skills
  ```
  Useful if you want the exact same local skills/review profiles (`umass-applied-econometrics`, `academic-paper-reviewer`, `irf-plotting`) on the new laptop (`main` at `1cf4900`).
- **`jobmkt_2026-2027` (NOT a Git Repo):**
  - Lives locally at `C:\ReposGitHub\jobmkt_2026-2027` on the main laptop (contains `bucknell_app/` and `jmkt_vault/`). Copy via Drive/OneDrive/USB if submitting job applications while away.
- **`US-BEA-Income-FixedAssets-Dataset/.env` (Local Secret — Excluded from Git):**
  - Contains `BEA_API_KEY`. **Not required** to inspect staged BEA CSVs or run `Capacity-Utilization-US_Chile` scripts; only copy it securely if you plan to re-fetch live BEA API tables.
- **Not Needed on Travel Laptop:**
  - `K-Stock-Harmonization` (already embedded & locked inside `paper-k-stock/data/provider/kstock/`).
  - `Critical-Replication-Shaikh` (Chapter 1; only needed if also editing Chapter 1).
  - `dpolancon.github.io` (only needed later when publishing the final JMP PDF to your website).

---

## 4. Toolchain & Post-Sync Verification

Run this smoke test on the new laptop to confirm the environment and key files are in place:

```powershell
# Verify toolchain
Rscript --version
pdflatex --version | Select-Object -First 2
bibtex --version | Select-Object -First 1
python --version

# Verify critical cross-repo files exist
$required = @(
    "C:\ReposGitHub\Capacity-Utilization-US_Chile\chapter2_paper\Chapter2_5.0\main.tex",
    "C:\ReposGitHub\phd-dissertation\editing_vault\mash_feedback\03_Annotation_Ledger.md",
    "C:\ReposGitHub\phd-dissertation\editing_vault\jmp_intellectual_audit_2026-10-30\05_Architecture_and_Revision_Queue.md",
    "C:\ReposGitHub\paper-k-stock\data\provider\kstock\harmonized_series_2003CLP_1900_2024.csv",
    "C:\ReposGitHub\paper-k-stock\data\derived\exercise1\exercise1_accounting_panel_1940_2024.csv",
    "C:\ReposGitHub\US-BEA-Income-FixedAssets-Dataset\data\staged\us_bea_variable_menu_long.csv"
)
foreach ($f in $required) {
    if (Test-Path $f) { Write-Host "OK: $f" } else { Write-Host "MISSING: $f" }
}
```

---

## 5. Where to Resume After Syncing

Once all 6 `OK:` checks pass, open [[100_editing/09_handoffs_and_review_gates/2026-11-30_session_handoff_jmp_michael_edits_roadmap]] and paste its **Section 3 Travel-Laptop Resumption Prompt** to start Track 1 (Chile re-estimation + `section3.tex` P0 fixes) followed by Michael Ash's `A076–A107` / `E03–E09` edits.
