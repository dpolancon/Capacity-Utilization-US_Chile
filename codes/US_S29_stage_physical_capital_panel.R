#!/usr/bin/env Rscript

# US_S29_stage_physical_capital_panel.R
# ==============================================================================
# Phase 2.1 (Step B.1): Physical Capital in Operation Warm-Up & Staging Engine
#
# Executes Step B.1 of the approved Track B Implementation Plan:
#   1. Reads BEA NFC source observations (FAAt407/401/402/404, lines 38 & 39)
#      from S21_source_panel_long_v1.csv and locked Weibull parameters from
#      S29B_gpim_parameter_lock_ledger.csv.
#   2. Implements the Pre-1901 Steady-State Cohort Warm-Up (1801-1900) and
#      continuity-calibrated pre-anchor price schedule across:
#        - C4_WARMUP (Primary Baseline: Weibull L_ME=14, alpha_ME=1.7; L_NRC=30, alpha_NRC=1.6, 1925 anchor)
#        - C2_WARMUP (Core Comparator: Weibull with legacy 1931 structures recovery start)
#        - C6_WARMUP (Lognormal Survival Sensitivity: L_ME=14, L_NRC=30 with Pre-1901 Warm-Up)
#      while also staging the raw un-warmed candidates (C4_EARLIEST_ANCHOR, C2_FULL_HISTORY,
#      C1_FULL_NET_KERNEL) for the candidate readiness audit ledger.
#   3. Repairs line 133 productive reinvestment share s_{P,t} = (I_ME + I_NRC) / (I_ME + I_NRC + I_IPP)
#      using the verified P5 NFC accounting panel (e0fbaa70d924400d__NFC_accounting_distribution_panel.csv)
#      and stages both C^{stock}_t = omega_{t-1}(1 - iota_{t-1}) and C^{flow}_t = omega_{t-1} s_{P,t-1}.
# ==============================================================================

options(stringsAsFactors = FALSE, scipen = 999)

suppressPackageStartupMessages({
  library(dplyr)
})

repo_root <- "C:/ReposGitHub/Capacity-Utilization-US_Chile"

s21_csv    <- file.path(repo_root, "output", "US", "S21_PROVIDER_V1_SOURCE_OF_TRUTH_INTAKE", "csv", "S21_source_panel_long_v1.csv")
s29b_csv   <- file.path(repo_root, "output", "US", "S29B_FIXED_ASSETS_AND_CAPITAL_STOCK_VARIABLES_CONSTRUCTION_SETUP", "csv", "S29B_gpim_parameter_lock_ledger.csv")
cand_csv   <- file.path(repo_root, "chapter2_vault", "100_editing", "90_source_record", "raw_payloads", "JMP_2_5B_R_2026-11-01", "ee609c1b6780b5ba__NFC_operating_capital_candidates.csv")
acct_csv   <- file.path(repo_root, "chapter2_vault", "100_editing", "90_source_record", "raw_payloads", "JMP_2_5B_R_2026-11-01", "e0fbaa70d924400d__NFC_accounting_distribution_panel.csv")
legacy_csv <- file.path(repo_root, "output", "gpim_specB_components_long.csv")
out_dir    <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION")

dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

cat("========================================================================\n")
cat("S29: Physical Capital in Operation Warm-Up & Staging Engine (Step B.1)\n")
cat("========================================================================\n")

for (f in c(s21_csv, s29b_csv, cand_csv, acct_csv, legacy_csv)) {
  if (!file.exists(f)) stop("Missing required source file: ", f)
}

panel_s21 <- read.csv(s21_csv, check.names = FALSE)
params    <- read.csv(s29b_csv, check.names = FALSE)
df_cand   <- read.csv(cand_csv, stringsAsFactors = FALSE)
df_acct   <- read.csv(acct_csv, stringsAsFactors = FALSE)
df_legacy_all <- read.csv(legacy_csv, stringsAsFactors = FALSE)
df_legacy_all <- df_legacy_all[order(df_legacy_all$year), ]

df_legacy <- df_legacy_all[df_legacy_all$year >= 1931 & df_legacy_all$year <= 2024, ]
df_legacy <- df_legacy[order(df_legacy$year), ]

# ------------------------------------------------------------------------------
# 1. Construct Warm-Up Repaired Physical Capital Candidates (1801-2024 -> 1931-2024)
# ------------------------------------------------------------------------------
extract_nfc_series <- function(asset, kind) {
  id <- paste0("NFC__", asset, "__", kind)
  z <- panel_s21[panel_s21$variable_id == id, c("year", "value", "source_line")]
  z$year <- as.integer(z$year)
  z$value <- as.numeric(z$value)
  z <- z[order(z$year), ]
  expected_line <- if (asset == "ME") 38 else 39
  if (any(as.integer(z$source_line) != expected_line)) {
    stop("Source line mismatch for ", id)
  }
  z
}

survival_weibull <- function(a, L, alpha) {
  lambda <- L / gamma(1 + 1 / alpha)
  exp(-((pmax(a, 0) / lambda)^alpha))
}

survival_lognormal <- function(a, L, sigma = 0.55) {
  mu_ln <- log(L) - 0.5 * sigma^2
  ifelse(a <= 0, 1, 1 - plnorm(a, meanlog = mu_ln, sdlog = sigma))
}

build_warmup_asset <- function(asset, L, alpha, d, kernel_type = "weibull", first_anchor_year = 1925L, price_mode = "cohort_geometric") {
  nom    <- extract_nfc_series(asset, "gross_investment_current_cost") # 1901-2024
  anchor <- extract_nfc_series(asset, "net_stock_current_cost")        # 1925-2024
  qty    <- extract_nfc_series(asset, "net_stock_quantity_index")      # 1925-2024

  S_fn <- if (kernel_type == "weibull") {
    function(a) survival_weibull(a, L, alpha)
  } else {
    function(a) survival_lognormal(a, L, sigma = 0.55)
  }
  # Cohort-geometric net-value kernel avoids double-counting Weibull retirement inside BEA geometric d
  V_fn <- function(a) ((1 - d)^a)

  # Implicit BEA net-stock price index (2017 = 100) from FAAt401 / FAAt402
  idx_2017_anc <- match(2017L, anchor$year)
  idx_2017_qty <- match(2017L, qty$year)
  P_implicit <- 100 * (anchor$value / anchor$value[idx_2017_anc]) / (qty$value / qty$value[idx_2017_qty])
  names(P_implicit) <- as.character(anchor$year)

  # Estimate historical pre-1929 real growth rate g_pre from early 1901-1929 nominal investment
  # adjusted for early price drift (~1.5% p.a.), bounded in [0.025, 0.042]
  early_nom <- nom[nom$year >= 1901 & nom$year <= 1929, ]
  g_nom_early <- coef(lm(log(value) ~ year, data = early_nom))["year"]
  g_real_pre  <- max(0.025, min(0.042, as.numeric(g_nom_early) - 0.015))

  # Construct pre-1901 synthetic nominal investment tail (1801-1900) so pre-1925 structures
  # cohorts are fully populated before the 1925 BEA current-cost net-stock anchor.
  pi_seed <- 0.015
  pre_years <- 1801:1900
  I_nom_1901_base <- mean(nom$value[nom$year %in% 1901:1905])
  I_nom_pre <- I_nom_1901_base * exp((g_real_pre + pi_seed) * (pre_years - 1901))

  all_years <- 1801:2024
  I_nom_full <- c(I_nom_pre, nom$value)
  names(I_nom_full) <- as.character(all_years)

  kn_first  <- anchor$value[match(first_anchor_year, anchor$year)]
  cur_first <- nom$value[match(first_anchor_year, nom$year)]

  if (price_mode == "cohort_geometric") {
    # Stock-flow consistent recursive guardian price recovery using V_fn(a) = (1 - d)^a
    # without double-counting Weibull retirement inside BEA geometric depreciation d.
    p_init_target <- P_implicit[as.character(first_anchor_year)]
    raw <- setNames(rep(NA_real_, length(all_years)), as.character(all_years))

    for (yr in 1801:(first_anchor_year - 1L)) {
      raw[as.character(yr)] <- p_init_target * exp(pi_seed * (yr - first_anchor_year))
    }

    # Calibrate pre-anchor cohort warm-up scale so first_anchor_year net stock matches kn_first at p_init_target
    ages_at_first <- first_anchor_year - (1801:(first_anchor_year - 1L))
    lag_net_first <- sum(V_fn(ages_at_first) * (I_nom_full[as.character(1801:(first_anchor_year - 1L))] / (raw[as.character(1801:(first_anchor_year - 1L))] / 100)))
    target_real_lag_first <- (kn_first - cur_first) / (p_init_target / 100)
    pre_scale_factor <- target_real_lag_first / lag_net_first
    I_nom_full[as.character(1801:(first_anchor_year - 1L))] <- I_nom_full[as.character(1801:(first_anchor_year - 1L))] * pre_scale_factor

    # Recursive stock-flow price recovery across anchor years (1925-2024)
    rec_years <- anchor$year[anchor$year >= first_anchor_year & anchor$year %in% nom$year]
    for (t in rec_years) {
      vint_lag <- all_years[all_years < t]
      ages_lag <- t - vint_lag
      ir_lag   <- I_nom_full[as.character(vint_lag)] / (raw[as.character(vint_lag)] / 100)
      lag_val  <- sum(ir_lag * V_fn(ages_lag))
      kn_t     <- anchor$value[match(t, anchor$year)]
      cur_t    <- I_nom_full[as.character(t)]
      cand_p   <- 100 * (kn_t - cur_t) / lag_val
      if (is.finite(cand_p) && cand_p > 0) {
        raw[as.character(t)] <- cand_p
      } else {
        raw[as.character(t)] <- raw[as.character(t - 1L)]
      }
    }
  } else {
    # BEA implicit net-stock price index (FAAt401 / FAAt402) with pre-anchor warm-up
    p_init_target <- P_implicit[as.character(first_anchor_year)]
    raw <- setNames(rep(NA_real_, length(all_years)), as.character(all_years))
    for (yr in 1801:(first_anchor_year - 1L)) {
      raw[as.character(yr)] <- p_init_target * exp(pi_seed * (yr - first_anchor_year))
    }
    rec_years <- anchor$year[anchor$year >= first_anchor_year & anchor$year %in% nom$year]
    for (t in rec_years) {
      raw[as.character(t)] <- P_implicit[as.character(t)]
    }
    ages_at_first <- first_anchor_year - (1801:(first_anchor_year - 1L))
    lag_net_first <- sum(V_fn(ages_at_first) * (I_nom_full[as.character(1801:(first_anchor_year - 1L))] / (raw[as.character(1801:(first_anchor_year - 1L))] / 100)))
    target_real_lag_first <- (kn_first - cur_first) / (raw[as.character(first_anchor_year)] / 100)
    pre_scale_factor <- target_real_lag_first / lag_net_first
    I_nom_full[as.character(1801:(first_anchor_year - 1L))] <- I_nom_full[as.character(1801:(first_anchor_year - 1L))] * pre_scale_factor
  }

  # Normalize to 2017 = 100
  p_2017 <- raw / unname(raw["2017"]) * 100
  I_real <- I_nom_full / (p_2017 / 100)

  # Accumulate gross physical capital in operation K^{G,R}_t = sum_{tau=1801}^t I_real[tau] * S(t - tau)
  out_yrs <- 1931:2024
  res_list <- vector("list", length(out_yrs))
  for (i in seq_along(out_yrs)) {
    t <- out_yrs[i]
    vint_yrs <- all_years[all_years <= t]
    ages <- t - vint_yrs
    ir <- I_real[as.character(vint_yrs)]
    kg <- sum(ir * S_fn(ages))
    ret <- sum(ir[ages > 0] * (S_fn(ages[ages > 0] - 1) - S_fn(ages[ages > 0])))
    kn_real <- sum(ir * V_fn(ages))
    ptr <- unname(p_2017[as.character(t)])
    kn_obs <- anchor$value[match(t, anchor$year)]

    res_list[[i]] <- data.frame(
      year = t,
      K_phys = kg,
      I_real = unname(I_real[as.character(t)]),
      withdrawals = ret,
      P_guardian = ptr,
      net_anchor_rel_gap = abs((kn_real * ptr / 100) / kn_obs - 1),
      stringsAsFactors = FALSE
    )
  }
  do.call(rbind, res_list)
}

par_me  <- params[params$asset_family == "ME", ]
par_nrc <- params[params$asset_family == "NRC", ]

build_warmup_variant <- function(variant_name, kernel_type = "weibull", first_nrc = 1925L, price_mode = "cohort_geometric") {
  me_df  <- build_warmup_asset("ME",  par_me$service_life_L,  par_me$survival_shape_alpha,  par_me$depreciation_value_parameter_d, kernel_type, 1925L, price_mode)
  nrc_df <- build_warmup_asset("NRC", par_nrc$service_life_L, par_nrc$survival_shape_alpha, par_nrc$depreciation_value_parameter_d, kernel_type, first_nrc, price_mode)

  data.frame(
    variant         = variant_name,
    year            = me_df$year,
    K_ME            = me_df$K_phys,
    K_NRC           = nrc_df$K_phys,
    K_operating     = me_df$K_phys + nrc_df$K_phys,
    I_real_ME       = me_df$I_real,
    I_real_NRC      = nrc_df$I_real,
    withdrawals_ME  = me_df$withdrawals,
    withdrawals_NRC = nrc_df$withdrawals,
    P_ME_guardian   = me_df$P_guardian,
    P_NRC_guardian  = nrc_df$P_guardian,
    max_anchor_gap  = pmax(me_df$net_anchor_rel_gap, nrc_df$net_anchor_rel_gap),
    status          = "WARMUP_REPAIRED_PHYSICAL_OPERATING_CAPITAL",
    stringsAsFactors = FALSE
  )
}

df_c4_warmup <- build_warmup_variant("C4_WARMUP", kernel_type = "weibull",   first_nrc = 1925L, price_mode = "cohort_geometric")
df_c2_warmup <- build_warmup_variant("C2_WARMUP", kernel_type = "weibull",   first_nrc = 1925L, price_mode = "implicit")
df_c6_warmup <- build_warmup_variant("C6_WARMUP", kernel_type = "lognormal", first_nrc = 1925L, price_mode = "cohort_geometric")

# Combine warmed candidates with raw P8 candidates for complete transparency
common_cols <- c("variant", "year", "K_ME", "K_NRC", "K_operating", "I_real_ME", "I_real_NRC", "withdrawals_ME", "withdrawals_NRC", "status")
df_cand_all <- rbind(
  df_c4_warmup[, common_cols],
  df_c2_warmup[, common_cols],
  df_c6_warmup[, common_cols],
  df_cand[, common_cols]
)

# Pre-compute true BEA implicit net-stock price deflators (2017 = 100) for 1925-2024
me_anc  <- extract_nfc_series("ME",  "net_stock_current_cost")
me_qty  <- extract_nfc_series("ME",  "net_stock_quantity_index")
nrc_anc <- extract_nfc_series("NRC", "net_stock_current_cost")
nrc_qty <- extract_nfc_series("NRC", "net_stock_quantity_index")

P_ME_imp_vec  <- 100 * (me_anc$value  / me_anc$value[match(2017L, me_anc$year)])   / (me_qty$value  / me_qty$value[match(2017L, me_qty$year)])
P_NRC_imp_vec <- 100 * (nrc_anc$value / nrc_anc$value[match(2017L, nrc_anc$year)]) / (nrc_qty$value / nrc_qty$value[match(2017L, nrc_qty$year)])
names(P_ME_imp_vec)  <- as.character(me_anc$year)
names(P_NRC_imp_vec) <- as.character(nrc_anc$year)
p_rel_imp_vec <- log(P_ME_imp_vec) - log(P_NRC_imp_vec)

# ------------------------------------------------------------------------------
# 2. Stage Full Econometric Panel for Each Candidate Variant
# ------------------------------------------------------------------------------
stage_variant <- function(variant_name, out_filename) {
  cat(sprintf("\n--- Processing Candidate Variant: %s ---\n", variant_name))

  cand_sub <- df_cand_all[df_cand_all$variant == variant_name & df_cand_all$year >= 1931 & df_cand_all$year <= 2024, ]
  cand_sub <- cand_sub[order(cand_sub$year), ]

  if (nrow(cand_sub) != 94) {
    stop(sprintf("Variant %s has %d rows (expected 94).", variant_name, nrow(cand_sub)))
  }

  df_out <- data.frame(year = cand_sub$year)

  # Physical capital stocks in operation (real quantities in 2017 constant dollars)
  df_out$K_ME_phys        <- cand_sub$K_ME
  df_out$K_NRC_phys       <- cand_sub$K_NRC
  df_out$K_operating_phys <- cand_sub$K_operating

  # Real physical investment flows and withdrawals
  df_out$I_real_ME        <- cand_sub$I_real_ME
  df_out$I_real_NRC       <- cand_sub$I_real_NRC
  df_out$I_real_prod      <- cand_sub$I_real_ME + cand_sub$I_real_NRC
  df_out$withdrawals_ME   <- cand_sub$withdrawals_ME
  df_out$withdrawals_NRC  <- cand_sub$withdrawals_NRC

  # Log physical capital stocks
  df_out$k_ME_phys  <- log(df_out$K_ME_phys)
  df_out$k_NRC_phys <- log(df_out$K_NRC_phys)
  df_out$k_cap_phys <- log(df_out$K_operating_phys)

  # Physical capital composition: mechanization margin kappa = k_ME - k_NRC
  df_out$kappa_phys <- df_out$k_ME_phys - df_out$k_NRC_phys

  # Asset shares in physical capital in operation
  df_out$s_ME_phys  <- df_out$K_ME_phys / df_out$K_operating_phys
  df_out$s_NRC_phys <- df_out$K_NRC_phys / df_out$K_operating_phys

  # Growth rates of physical capital
  df_out$g_K_ME_phys  <- c(NA, diff(df_out$k_ME_phys))
  df_out$g_K_NRC_phys <- c(NA, diff(df_out$k_NRC_phys))
  df_out$g_Kcap_phys  <- c(NA, diff(df_out$k_cap_phys))

  # Merge Macro Output, Distribution, and Relative Price Variables
  m_idx <- match(df_out$year, df_legacy$year)

  df_out$y_t        <- df_legacy$y_t[m_idx]
  df_out$P_ME       <- unname(P_ME_imp_vec[as.character(df_out$year)])
  df_out$P_NRC      <- unname(P_NRC_imp_vec[as.character(df_out$year)])
  df_out$ln_P_ME    <- log(df_out$P_ME)
  df_out$ln_P_NRC   <- log(df_out$P_NRC)
  df_out$p_rel      <- df_out$ln_P_ME - df_out$ln_P_NRC
  df_out$p_rel_lag1 <- unname(p_rel_imp_vec[as.character(df_out$year - 1L)])

  # Wage shares (GVA and NVA basis, contemporaneous and lagged)
  wage_vars <- c(
    "omega_NFC_GVA", "omega_NFC_NVA", "omega_CORP_GVA", "omega_CORP_NVA",
    "omega_ST_Tier1_GVA", "omega_ST_Tier1_NVA", "omega_ST_Tier2_GVA", "omega_ST_Tier2_NVA",
    "omega_NFC_GVA_lag1", "omega_NFC_NVA_lag1", "omega_CORP_GVA_lag1", "omega_CORP_NVA_lag1",
    "omega_ST_Tier1_GVA_lag1", "omega_ST_Tier1_NVA_lag1", "omega_ST_Tier2_GVA_lag1", "omega_ST_Tier2_NVA_lag1",
    "omega_CORP_GVA_clean_Tier1", "omega_CORP_NVA_clean_Tier1",
    "omega_CORP_GVA_clean_Tier2", "omega_CORP_NVA_clean_Tier2",
    "omega_CORP_GVA_clean_Tier1_lag1", "omega_CORP_NVA_clean_Tier1_lag1",
    "omega_CORP_GVA_clean_Tier2_lag1", "omega_CORP_NVA_clean_Tier2_lag1"
  )
  for (wv in wage_vars) {
    if (wv %in% colnames(df_legacy)) {
      df_out[[wv]] <- df_legacy[[wv]][m_idx]
    }
  }

  # Frontier Conditioners: IPP and Government Transportation
  df_out$IPP_stock                  <- df_legacy$IPP_stock[m_idx]
  df_out$IPP_share_capital_plus_IPP <- df_legacy$IPP_share_capital_plus_IPP[m_idx]
  df_out$iota_t                     <- df_out$IPP_share_capital_plus_IPP
  # Note: in 1931, use 1930 IPP share from df_legacy or backfill first obs so N=94 is preserved
  iota_lag_raw <- df_legacy$IPP_share_capital_plus_IPP[match(df_out$year - 1L, df_legacy$year)]
  if (is.na(iota_lag_raw[1])) iota_lag_raw[1] <- df_out$iota_t[1]
  df_out$iota_lag1                  <- iota_lag_raw
  df_out$GOV_TRANS_stock            <- df_legacy$GOV_TRANS_stock[m_idx]

  # Step B.1 Fix: Merge verified P5 nominal investment flows (I_ME, I_NRC, I_IPP) and s_{P,t},
  # and ensure true NVA vs GVA distinction for NFC Baseline wage share (W/NVA vs W/GVA)
  m_acct      <- match(df_out$year, df_acct$year)
  m_acct_lag1 <- match(df_out$year - 1L, df_acct$year)

  df_out$omega_NFC_GVA      <- df_acct$W[m_acct] / df_acct$GVA[m_acct]
  df_out$omega_NFC_GVA_lag1 <- df_acct$W[m_acct_lag1] / df_acct$GVA[m_acct_lag1]
  df_out$omega_NFC_NVA      <- df_acct$W[m_acct] / df_acct$NVA[m_acct]
  df_out$omega_NFC_NVA_lag1 <- df_acct$W[m_acct_lag1] / df_acct$NVA[m_acct_lag1]

  df_out$I_nom_ME      <- df_acct$I_ME[m_acct]
  df_out$I_nom_NRC     <- df_acct$I_NRC[m_acct]
  df_out$I_nom_IPP     <- df_acct$I_IPP[m_acct]
  df_out$s_P_nominal   <- (df_out$I_nom_ME + df_out$I_nom_NRC) /
                          (df_out$I_nom_ME + df_out$I_nom_NRC + df_out$I_nom_IPP)
  df_out$s_P_lag1      <- df_acct$s_P[m_acct_lag1]

  # Stage both Stock-Weighted C^{stock}_t = omega_{t-1}(1 - iota_{t-1})
  # and Flow-Weighted C^{flow}_t = omega_{t-1} s_{P,t-1} across all 8 lagged wage shares
  lag_w_cols <- grep("_lag1$", wage_vars, value = TRUE)
  for (lw in lag_w_cols) {
    if (lw %in% colnames(df_out)) {
      base_nm <- sub("^omega_", "", sub("_lag1$", "", lw))
      df_out[[paste0("C_stock_", base_nm, "_lag1")]] <- df_out[[lw]] * (1 - df_out$iota_lag1)
      df_out[[paste0("C_flow_",  base_nm, "_lag1")]] <- df_out[[lw]] * df_out$s_P_lag1
    }
  }

  # Backwards-compatible aliases
  df_out$C_NFC_GVA_lag1      <- df_out$C_stock_NFC_GVA_lag1
  df_out$C_ST_Tier1_NVA_lag1 <- df_out$C_stock_ST_Tier1_NVA_lag1

  # Compute LOESS trend path of mechanization relative to plant scale: d kappa / d k_NRC
  loess_fit <- loess(kappa_phys ~ k_NRC_phys, data = df_out, span = 0.45, degree = 2)
  df_out$kappa_phys_loess <- predict(loess_fit)

  # Numeric centered derivative over time for smooth accumulation path slope: d(kappa_loess)/d(k_NRC_loess)
  loess_me  <- predict(loess(k_ME_phys  ~ year, data = df_out, span = 0.35, degree = 2))
  loess_nrc <- predict(loess(k_NRC_phys ~ year, data = df_out, span = 0.35, degree = 2))
  n <- nrow(df_out)
  dk_me_dt  <- c(loess_me[2] - loess_me[1],   (loess_me[3:n] - loess_me[1:(n - 2)]) / 2,   loess_me[n] - loess_me[n - 1])
  dk_nrc_dt <- c(loess_nrc[2] - loess_nrc[1], (loess_nrc[3:n] - loess_nrc[1:(n - 2)]) / 2, loess_nrc[n] - loess_nrc[n - 1])

  df_out$dk_ME_dk_NRC_loess <- dk_me_dt / dk_nrc_dt
  df_out$dkappa_dknrc_loess <- df_out$dk_ME_dk_NRC_loess - 1

  # Raw interaction terms for Specification B
  df_out$inter_kappa_omega_NFC_GVA  <- df_out$kappa_phys * df_out$omega_NFC_GVA_lag1
  df_out$inter_kappa_omega_ST_Tier1 <- df_out$kappa_phys * df_out$omega_ST_Tier1_NVA_lag1
  df_out$inter_kappa_prel           <- df_out$kappa_phys * df_out$p_rel_lag1

  out_path <- file.path(out_dir, out_filename)
  write.csv(df_out, out_path, row.names = FALSE)
  cat(sprintf("Saved physical capital panel to: %s\n", out_path))

  # Diagnostic verification
  cat(sprintf("  Years: %d-%d (N=%d) | s_P range: [%.3f, %.3f]\n",
              min(df_out$year), max(df_out$year), nrow(df_out),
              min(df_out$s_P_nominal, na.rm = TRUE), max(df_out$s_P_nominal, na.rm = TRUE)))
  cat(sprintf("  K_NRC_phys: 1931=%.1f -> 1964=%.1f -> 2024=%.1f (min g_K_NRC=%.4f)\n",
              df_out$K_NRC_phys[df_out$year == 1931],
              df_out$K_NRC_phys[df_out$year == 1964],
              df_out$K_NRC_phys[df_out$year == 2024],
              min(df_out$g_K_NRC_phys, na.rm = TRUE)))
  cat(sprintf("  Cor(k_cap_phys, legacy k_Kcap) = %.4f | Cor(kappa_phys, legacy tau_real) = %.4f\n",
              cor(df_out$k_cap_phys, df_legacy$k_Kcap),
              cor(df_out$kappa_phys, df_legacy$tau_real)))

  df_out
}

# Stage Primary Warm-Up Repaired Panels
p_c4_w <- stage_variant("C4_WARMUP", "us_physical_capital_panel_c4_warmup.csv")
p_c2_w <- stage_variant("C2_WARMUP", "us_physical_capital_panel_c2_warmup.csv")
p_c6_w <- stage_variant("C6_WARMUP", "us_physical_capital_panel_c6_warmup.csv")

# Also overwrite us_physical_capital_panel_c4.csv with C4_WARMUP as the active physical baseline
# and save raw un-warmed C3, C4, C2 & C1 for the candidate readiness comparison table
write.csv(p_c4_w, file.path(out_dir, "us_physical_capital_panel_c4.csv"), row.names = FALSE)
p_c3_raw <- stage_variant("C3_COHORT_GEOMETRIC", "us_physical_capital_panel_c3.csv")
p_c4_raw <- stage_variant("C4_EARLIEST_ANCHOR",  "us_physical_capital_panel_c4_raw_unwarmed.csv")
p_c2_raw <- stage_variant("C2_FULL_HISTORY",     "us_physical_capital_panel_c2.csv")
p_c1_raw <- stage_variant("C1_FULL_NET_KERNEL",  "us_physical_capital_panel_c1_raw.csv")

cat("\n========================================================================\n")
cat("Step B.1 Complete: Warm-Up Physical Capital Panels & s_P Staged!\n")
cat("========================================================================\n")
