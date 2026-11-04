#!/usr/bin/env Rscript

# US_S61_physical_imols_specB.R
# ==============================================================================
# Step B.2: Section 3.2 IM-OLS Estimation: Specification B on Physical Capital
#
# Methodology: Cointegrating Multivariate Polynomial Regression (CMPR) IM-OLS
# - Disaggregated Physical Capital Stocks: k_NRC_phys and kappa_phys (C4_WARMUP)
# - Relative price of equipment: p_rel
# - Preserves FWL Orthogonalization (fwl_orthogonalize) for all interaction terms
#   so the level restriction is placed in the intercept/step-shifts (alpha, gamma)
#   rather than truncating the state-dependent elasticity across the empirical
#   range of distributive conflict.
# - Stores full 4x4 joint covariance submatrix vtheta and FWL auxiliary projections.
# - Evaluates Candidate Readiness across all 7 staged physical capital panels.
# ==============================================================================

options(stringsAsFactors = FALSE, scipen = 999)

suppressPackageStartupMessages({
  library(cointReg)
  library(strucchange)
  library(dplyr)
})

repo_root <- "C:/ReposGitHub/Capacity-Utilization-US_Chile"

source(file.path(repo_root, ".agents", "skills", "cpr-im-ols", "scripts", "cpr_imols_estimator.R"))
source(file.path(repo_root, "codes", "COMMON_cointegration_stability_tests.R"))
source(file.path(repo_root, "codes", "COMMON_VW_fixedb_critical_values.R"))

input_csv <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "us_physical_capital_panel_c4.csv")
out_dir   <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION")

dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

csv_out  <- file.path(out_dir, "s61_physical_section32_results.csv")
rds_out  <- file.path(out_dir, "s61_physical_fitted_models.rds")
cand_out <- file.path(out_dir, "candidate_readiness_evaluation.csv")

cat("========================================================================\n")
cat("S61-Physical: CMPR IM-OLS Specification B on Physical Capital in Operation\n")
cat("========================================================================\n")

if (!file.exists(input_csv)) stop("Missing physical capital input panel: ", input_csv)

df <- read.csv(input_csv, stringsAsFactors = FALSE)
df <- df[df$year >= 1931 & df$year <= 2024, ]
df <- df[order(df$year), ]

df$y_t       <- df$y_t
df$k_NRC     <- df$k_NRC_phys
df$kappa_t   <- df$kappa_phys
df$p_kappa   <- df$p_rel
df$iota_lag1 <- df$iota_lag1
df$s_P_lag1  <- df$s_P_lag1

cat(sprintf("Sample Window: %d - %d (N = %d observations)\n",
            min(df$year), max(df$year), nrow(df)))

safe_scalar <- function(val, default = NA) {
  if (is.null(val) || length(val) == 0 || is.na(val[1])) return(default)
  val[1]
}

cv_adf <- function(m) {
  tab <- list(
    `2` = c(p01 = -3.90, p05 = -3.34, p10 = -3.04),
    `3` = c(p01 = -4.29, p05 = -3.74, p10 = -3.45),
    `4` = c(p01 = -4.64, p05 = -4.10, p10 = -3.81),
    `5` = c(p01 = -4.96, p05 = -4.42, p10 = -4.13)
  )
  tab[[as.character(min(max(m, 2), 5))]]
}

fitted_store <- list()

fwl_orthogonalize <- function(inter_raw, aux_df) {
  df_mod <- data.frame(inter_raw = inter_raw)
  df_mod <- cbind(df_mod, aux_df)
  fit_aux <- lm(inter_raw ~ . - 1, data = df_mod)
  res <- fit_aux$residuals
  attr(res, "aux_coef") <- coef(fit_aux)
  return(res)
}

run_s61_model <- function(df_data, y_var, tax_key, w_var_lag, set_id, model_id, wage_lbl, break_mode = "Yes", store_fit = TRUE) {
  y   <- df_data[[y_var]]
  kn  <- df_data$k_NRC - df_data$k_NRC[1]
  kp  <- df_data$kappa_t - df_data$kappa_t[1]
  pk  <- df_data$p_kappa - df_data$p_kappa[1]
  w   <- df_data[[w_var_lag]]
  w_c <- w - w[1]

  if (set_id == "Set_1") {
    C_idx       <- w
    C_idx_c     <- w_c
    inter_raw_1 <- kp * w_c
  } else if (set_id == "Set_2_flow") {
    s_P         <- df_data$s_P_lag1
    C_idx       <- w * s_P
    C_idx_c     <- C_idx - C_idx[1]
    inter_raw_1 <- kp * C_idx_c
  } else {
    iota        <- df_data$iota_lag1
    C_idx       <- w * (1 - iota)
    C_idx_c     <- C_idx - C_idx[1]
    inter_raw_1 <- kp * C_idx_c
  }
  inter_raw_2 <- kp * pk

  deter_base <- matrix(1, nrow = length(y), ncol = 1)
  colnames(deter_base) <- "const"

  aux_coef_w <- NULL
  aux_coef_p <- NULL

  if (tax_key == "B1") {
    X_mat_base  <- cbind(k_NRC = kn, kappa = kp)
    X_base_base <- cbind(k_NRC = kn, kappa = kp)
  } else if (tax_key %in% c("B3", "B3e", "B3e_flow")) {
    aux_b       <- data.frame(k_NRC = kn, kappa = kp, const = 1)
    o1          <- fwl_orthogonalize(inter_raw_1, aux_b)
    o2          <- fwl_orthogonalize(inter_raw_2, aux_b)
    aux_coef_w  <- attr(o1, "aux_coef")
    aux_coef_p  <- attr(o2, "aux_coef")
    X_mat_base  <- cbind(k_NRC = kn, kappa = kp, inter_w = as.numeric(o1), inter_p = as.numeric(o2))
    X_base_base <- cbind(k_NRC = kn, kappa = kp)
  }

  fit_base <- tryCatch({
    cointRegIM_CMPR(x = X_mat_base, y = y, deter = deter_base, x_base = X_base_base, selector = c(1, 2), kernel = "ba", bandwidth = "nw")
  }, error = function(e) NULL)

  if (is.null(fit_base)) return(NULL)

  break_years_str <- "None"
  if (break_mode == "Yes") {
    u_base <- fit_base$u.plus
    bp_res <- tryCatch({
      strucchange::breakpoints(u_base ~ 1, h = 0.15)
    }, error = function(e) NULL)

    if (!is.null(bp_res) && !is.null(bp_res$breakpoints) && !all(is.na(bp_res$breakpoints))) {
      bp_idx   <- bp_res$breakpoints
      bp_years <- df_data$year[bp_idx]

      deter_full <- deter_base
      for (byr in bp_years) {
        step_dummy <- ifelse(df_data$year >= byr, 1, 0)
        deter_full <- cbind(deter_full, step_dummy)
        colnames(deter_full)[ncol(deter_full)] <- paste0("D", byr)
      }
      break_years_str <- paste(bp_years, collapse = ", ")

      if (tax_key == "B1") {
        X_mat_full <- X_mat_base
      } else if (tax_key %in% c("B3", "B3e", "B3e_flow")) {
        aux_f      <- as.data.frame(cbind(k_NRC = kn, kappa = kp, deter_full))
        o1_f       <- fwl_orthogonalize(inter_raw_1, aux_f)
        o2_f       <- fwl_orthogonalize(inter_raw_2, aux_f)
        aux_coef_w <- attr(o1_f, "aux_coef")
        aux_coef_p <- attr(o2_f, "aux_coef")
        X_mat_full <- cbind(k_NRC = kn, kappa = kp, inter_w = as.numeric(o1_f), inter_p = as.numeric(o2_f))
      }

      fit <- tryCatch({
        cointRegIM_CMPR(x = X_mat_full, y = y, deter = deter_full, x_base = X_base_base, selector = c(1, 2), kernel = "ba", bandwidth = "nw")
      }, error = function(e) fit_base)

      X_mat_final <- X_mat_full
      deter_final <- deter_full
    } else {
      fit         <- fit_base
      X_mat_final <- X_mat_base
      deter_final <- deter_base
    }
  } else {
    fit         <- fit_base
    X_mat_final <- X_mat_base
    deter_final <- deter_base
  }

  u       <- fit$u.plus
  u_level <- fit$residuals
  T_obs   <- length(u)

  m_vars      <- ncol(X_mat_final) + 1
  crit_val    <- cv_adf(m_vars)
  adf_res     <- adf_t_augmented(u_level, max_lag = 8L, ic = "aic")
  t_adf       <- as.numeric(adf_res)
  p_stars_adf <- if (t_adf <= crit_val["p01"]) "$^{***}$" else if (t_adf <= crit_val["p05"]) "$^{**}$" else if (t_adf <= crit_val["p10"]) "$^{*}$" else ""

  shin_res     <- calc_shin_lm_stat(fit, T_obs)
  C_shin       <- shin_res$stat
  p_stars_shin <- shin_res$stars

  vw_res <- calc_vw_type2_stat(X_mat_final, y, deter_final, fit, x_base = X_base_base)

  coefs <- as.vector(fit$theta)
  sds   <- as.vector(fit$sd.theta)

  d_k          <- ncol(deter_final)
  theta_nrc    <- safe_scalar(coefs[d_k + 1])
  theta_nrc_sd <- safe_scalar(sds[d_k + 1])
  theta_kp     <- safe_scalar(coefs[d_k + 2])
  theta_kp_sd  <- safe_scalar(sds[d_k + 2])

  b_hat_val <- safe_scalar(vw_res$b_hat, 0.18)
  k_reg_val <- safe_scalar(vw_res$k_reg, ncol(X_mat_final))

  # Specification-matched Vogelsang (2024) CMPR IM-OLS critical values (S62 100,000-pass MC)
  mc_file <- if (T_obs >= 85) {
    file.path(repo_root, "output", "US", "S62_SECTION32_MC", "csv", "cmpr_s32_critical_values_T94_N100000.csv")
  } else {
    file.path(repo_root, "output", "US", "S62_SECTION32_MC", "csv", "cmpr_s32_critical_values_T77_N100000.csv")
  }
  mc_var <- if (set_id == "Set_1") {
    if (break_years_str != "None") "set1_break" else "set1"
  } else {
    if (break_years_str != "None") "set2_break" else "set2"
  }
  mc_stars <- function(t_abs, col_prefix) {
    if (file.exists(mc_file)) {
      mc_tab <- read.csv(mc_file, stringsAsFactors = FALSE)
      row_mc <- mc_tab[mc_tab$Variant == mc_var, ]
      if (nrow(row_mc) == 1) {
        if (t_abs >= row_mc[[paste0(col_prefix, "_p99")]]) return("$^{***}$")
        if (t_abs >= row_mc[[paste0(col_prefix, "_p95")]]) return("$^{**}$")
        if (t_abs >= row_mc[[paste0(col_prefix, "_p90")]]) return("$^{*}$")
        return("")
      }
    }
    fixedb_stars(t_abs, stat = "t", k = k_reg_val, b = b_hat_val, direction = "ge")
  }

  theta_nrc_stars <- mc_stars(abs(theta_nrc / theta_nrc_sd), "t_kappa")
  theta_kp_stars  <- mc_stars(abs(theta_kp / theta_kp_sd),   "t_kappa")

  theta_iw <- NA; theta_iw_sd <- NA; theta_iw_stars <- ""
  theta_ip <- NA; theta_ip_sd <- NA; theta_ip_stars <- ""
  if (tax_key %in% c("B3", "B3e", "B3e_flow")) {
    theta_iw       <- safe_scalar(coefs[d_k + 3])
    theta_iw_sd    <- safe_scalar(sds[d_k + 3])
    theta_iw_stars <- mc_stars(abs(theta_iw / theta_iw_sd), "t_ortho1")
    theta_ip       <- safe_scalar(coefs[d_k + 4])
    theta_ip_sd    <- safe_scalar(sds[d_k + 4])
    theta_ip_stars <- mc_stars(abs(theta_ip / theta_ip_sd), "t_ortho2")
  }

  if (store_fit) {
    fitted_store[[model_id]] <<- list(
      Model_ID       = model_id,
      Spec_Set       = set_id,
      Wage_Label     = wage_lbl,
      Tax_Key        = tax_key,
      years          = df_data$year,
      y              = y,
      X_mat          = X_mat_final,
      deter          = deter_final,
      C_idx          = C_idx,
      C_idx_c        = C_idx_c,
      pk_c           = pk,
      aux_coef_w     = aux_coef_w,
      aux_coef_p     = aux_coef_p,
      fit            = fit,
      vtheta         = fit$vtheta,
      u_plus         = u,
      b_hat          = b_hat_val,
      k_reg          = k_reg_val,
      T_obs          = T_obs,
      Break_Years    = break_years_str,
      Shin_stat      = safe_scalar(C_shin),
      omega_u_v      = safe_scalar(fit$omega.u.v)
    )
  }

  data.frame(
    Model_ID         = model_id,
    Spec_Set         = set_id,
    Tax_Key          = tax_key,
    Wage_Label       = wage_lbl,
    T_obs            = T_obs,
    alpha            = safe_scalar(coefs[1]),
    alpha_sd         = safe_scalar(sds[1]),
    theta_NRC        = theta_nrc,
    theta_NRC_sd     = theta_nrc_sd,
    theta_NRC_stars  = theta_nrc_stars,
    theta_kappa      = theta_kp,
    theta_kappa_sd   = theta_kp_sd,
    theta_kp_stars   = theta_kp_stars,
    theta_inter_w    = theta_iw,
    theta_inter_w_sd = theta_iw_sd,
    theta_iw_stars   = theta_iw_stars,
    theta_inter_p    = theta_ip,
    theta_inter_p_sd = theta_ip_sd,
    theta_ip_stars   = theta_ip_stars,
    ADF_stat         = safe_scalar(t_adf),
    ADF_stars        = p_stars_adf,
    Shin_stat        = safe_scalar(C_shin),
    Shin_stars       = p_stars_shin,
    VW_S05           = safe_scalar(vw_res$stat),
    VW_stars         = safe_scalar(vw_res$stars, ""),
    b_hat            = b_hat_val,
    k_reg            = k_reg_val,
    Break_Years      = break_years_str,
    stringsAsFactors = FALSE
  )
}

b_grid <- list(
  # B1: Linear uninteracted models
  list(id = "M2.11a", set = "Set_1", tax = "B1",  wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (B1)",          brk = "No"),
  list(id = "M2.11b", set = "Set_1", tax = "B1",  wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (B1)",          brk = "Yes"),
  list(id = "M2.15a", set = "Set_1", tax = "B1",  wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (B1)",          brk = "No"),
  list(id = "M2.15b", set = "Set_1", tax = "B1",  wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (B1)",          brk = "Yes"),

  # B3: Canonical fully interacted models (Set 1: Raw Wage Share)
  list(id = "M2.31a", set = "Set_1", tax = "B3",  wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (B3)",          brk = "No"),
  list(id = "M2.31b", set = "Set_1", tax = "B3",  wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (B3)",          brk = "Yes"),
  list(id = "M2.32a", set = "Set_1", tax = "B3",  wage = "omega_CORP_GVA_lag1",             lbl = "CORP Baseline GVA (B3)",         brk = "No"),
  list(id = "M2.32b", set = "Set_1", tax = "B3",  wage = "omega_CORP_GVA_lag1",             lbl = "CORP Baseline GVA (B3)",         brk = "Yes"),
  list(id = "M2.33a", set = "Set_1", tax = "B3",  wage = "omega_ST_Tier1_GVA_lag1",         lbl = "Shaikh-Tonak Tier 1 GVA (B3)",   brk = "No"),
  list(id = "M2.33b", set = "Set_1", tax = "B3",  wage = "omega_ST_Tier1_GVA_lag1",         lbl = "Shaikh-Tonak Tier 1 GVA (B3)",   brk = "Yes"),
  list(id = "M2.34a", set = "Set_1", tax = "B3",  wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA (B3)", brk = "No"),
  list(id = "M2.34b", set = "Set_1", tax = "B3",  wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA (B3)", brk = "Yes"),
  list(id = "M2.35a", set = "Set_1", tax = "B3",  wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (B3)",          brk = "No"),
  list(id = "M2.35b", set = "Set_1", tax = "B3",  wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (B3)",          brk = "Yes"),
  list(id = "M2.37a", set = "Set_1", tax = "B3",  wage = "omega_ST_Tier1_NVA_lag1",         lbl = "Shaikh-Tonak Tier 1 NVA (B3)",   brk = "No"),
  list(id = "M2.37b", set = "Set_1", tax = "B3",  wage = "omega_ST_Tier1_NVA_lag1",         lbl = "Shaikh-Tonak Tier 1 NVA (B3)",   brk = "Yes"),
  list(id = "M2.38a", set = "Set_1", tax = "B3",  wage = "omega_CORP_NVA_clean_Tier2_lag1", lbl = "Clean Corporate Tier 2 NVA (B3)", brk = "No"),
  list(id = "M2.38b", set = "Set_1", tax = "B3",  wage = "omega_CORP_NVA_clean_Tier2_lag1", lbl = "Clean Corporate Tier 2 NVA (B3)", brk = "Yes"),
  list(id = "M2.39a", set = "Set_1", tax = "B3",  wage = "omega_ST_Tier2_NVA_lag1",         lbl = "Shaikh-Tonak Tier 2 NVA (B3)",   brk = "No"),
  list(id = "M2.39b", set = "Set_1", tax = "B3",  wage = "omega_ST_Tier2_NVA_lag1",         lbl = "Shaikh-Tonak Tier 2 NVA (B3)",   brk = "Yes"),

  # B3e: Effective wage pressure models (Set 2: C^{stock}_t = w_{t-1}(1 - iota_{t-1}))
  list(id = "M2.41a", set = "Set_2", tax = "B3e", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (B3e)",          brk = "No"),
  list(id = "M2.41b", set = "Set_2", tax = "B3e", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (B3e)",          brk = "Yes"),
  list(id = "M2.42a", set = "Set_2", tax = "B3e", wage = "omega_CORP_GVA_lag1",             lbl = "CORP Baseline GVA (B3e)",         brk = "No"),
  list(id = "M2.42b", set = "Set_2", tax = "B3e", wage = "omega_CORP_GVA_lag1",             lbl = "CORP Baseline GVA (B3e)",         brk = "Yes"),
  list(id = "M2.43a", set = "Set_2", tax = "B3e", wage = "omega_ST_Tier1_GVA_lag1",         lbl = "Shaikh-Tonak Tier 1 GVA (B3e)",   brk = "No"),
  list(id = "M2.43b", set = "Set_2", tax = "B3e", wage = "omega_ST_Tier1_GVA_lag1",         lbl = "Shaikh-Tonak Tier 1 GVA (B3e)",   brk = "Yes"),
  list(id = "M2.44a", set = "Set_2", tax = "B3e", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA (B3e)", brk = "No"),
  list(id = "M2.44b", set = "Set_2", tax = "B3e", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA (B3e)", brk = "Yes"),
  list(id = "M2.45a", set = "Set_2", tax = "B3e", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (B3e)",          brk = "No"),
  list(id = "M2.45b", set = "Set_2", tax = "B3e", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (B3e)",          brk = "Yes"),
  list(id = "M2.47a", set = "Set_2", tax = "B3e", wage = "omega_ST_Tier1_NVA_lag1",         lbl = "Shaikh-Tonak Tier 1 NVA (B3e)",   brk = "No"),
  list(id = "M2.47b", set = "Set_2", tax = "B3e", wage = "omega_ST_Tier1_NVA_lag1",         lbl = "Shaikh-Tonak Tier 1 NVA (B3e)",   brk = "Yes"),
  list(id = "M2.48a", set = "Set_2", tax = "B3e", wage = "omega_CORP_NVA_clean_Tier2_lag1", lbl = "Clean Corporate Tier 2 NVA (B3e)", brk = "No"),
  list(id = "M2.48b", set = "Set_2", tax = "B3e", wage = "omega_CORP_NVA_clean_Tier2_lag1", lbl = "Clean Corporate Tier 2 NVA (B3e)", brk = "Yes"),
  list(id = "M2.49a", set = "Set_2", tax = "B3e", wage = "omega_ST_Tier2_NVA_lag1",         lbl = "Shaikh-Tonak Tier 2 NVA (B3e)",   brk = "No"),
  list(id = "M2.49b", set = "Set_2", tax = "B3e", wage = "omega_ST_Tier2_NVA_lag1",         lbl = "Shaikh-Tonak Tier 2 NVA (B3e)",   brk = "Yes"),

  # B3e_flow: Flow-weighted effective wage pressure sensitivity (C^{flow}_t = w_{t-1} s_{P,t-1})
  list(id = "M2.51a", set = "Set_2_flow", tax = "B3e_flow", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (Flow s_P)",          brk = "No"),
  list(id = "M2.51b", set = "Set_2_flow", tax = "B3e_flow", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (Flow s_P)",          brk = "Yes"),
  list(id = "M2.54a", set = "Set_2_flow", tax = "B3e_flow", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA (Flow s_P)", brk = "No"),
  list(id = "M2.54b", set = "Set_2_flow", tax = "B3e_flow", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA (Flow s_P)", brk = "Yes"),
  list(id = "M2.55a", set = "Set_2_flow", tax = "B3e_flow", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (Flow s_P)",          brk = "No"),
  list(id = "M2.55b", set = "Set_2_flow", tax = "B3e_flow", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (Flow s_P)",          brk = "Yes")
)

cat(sprintf("Estimating %d Specification B Models on Warm-Up Repaired Physical Capital (C4_WARMUP)...\n", length(b_grid)))

res_b_list <- list()
for (bg in b_grid) {
  if (!(bg$wage %in% colnames(df))) next
  df_sub <- df[complete.cases(df[, c("y_t", "k_NRC", "kappa_t", "p_kappa", bg$wage, "iota_lag1", "s_P_lag1")]), ]
  res_row <- run_s61_model(
    df_data    = df_sub,
    y_var      = "y_t",
    tax_key    = bg$tax,
    w_var_lag  = bg$wage,
    set_id     = bg$set,
    model_id   = bg$id,
    wage_lbl   = bg$lbl,
    break_mode = bg$brk,
    store_fit  = TRUE
  )
  if (!is.null(res_row)) {
    res_b_list[[bg$id]] <- res_row
    cat(sprintf("  [%s | %-34s | brk=%-3s] NRC=%.3f%s | kp=%.3f%s | iw=%.2f%s | ip=%.2f%s | ADF=%.2f%s\n",
                bg$id, bg$lbl, bg$brk,
                res_row$theta_NRC, res_row$theta_NRC_stars,
                res_row$theta_kappa, res_row$theta_kp_stars,
                safe_scalar(res_row$theta_inter_w, 0), res_row$theta_iw_stars,
                safe_scalar(res_row$theta_inter_p, 0), res_row$theta_ip_stars,
                res_row$ADF_stat, res_row$ADF_stars))
  }
}

final_b_df <- do.call(rbind, res_b_list)
write.csv(final_b_df, csv_out, row.names = FALSE)
saveRDS(fitted_store, rds_out)

# ------------------------------------------------------------------------------
# Candidate Readiness Evaluation Across All 7 Staged Physical Capital Panels
# ------------------------------------------------------------------------------
cand_files <- list(
  C4_WARMUP           = "us_physical_capital_panel_c4_warmup.csv",
  C2_WARMUP           = "us_physical_capital_panel_c2_warmup.csv",
  C6_WARMUP           = "us_physical_capital_panel_c6_warmup.csv",
  C3_COHORT_GEOMETRIC = "us_physical_capital_panel_c3.csv",
  C4_EARLIEST_ANCHOR  = "us_physical_capital_panel_c4_raw_unwarmed.csv",
  C2_FULL_HISTORY     = "us_physical_capital_panel_c2.csv",
  C1_FULL_NET_KERNEL  = "us_physical_capital_panel_c1_raw.csv"
)

cand_eval_list <- list()
for (cnm in names(cand_files)) {
  cpath <- file.path(out_dir, cand_files[[cnm]])
  if (!file.exists(cpath)) next
  dfc <- read.csv(cpath, stringsAsFactors = FALSE)
  dfc$k_NRC   <- dfc$k_NRC_phys
  dfc$kappa_t <- dfc$kappa_phys
  dfc$p_kappa <- dfc$p_rel

  fit_c <- run_s61_model(
    df_data    = dfc,
    y_var      = "y_t",
    tax_key    = "B3e",
    w_var_lag  = "omega_NFC_NVA_lag1",
    set_id     = "Set_2",
    model_id   = paste0("CAND_", cnm),
    wage_lbl   = "NFC Baseline NVA (B3e)",
    break_mode = "Yes",
    store_fit  = FALSE
  )

  k_nrc_1931 <- dfc$K_NRC_phys[dfc$year == 1931]
  k_nrc_1964 <- dfc$K_NRC_phys[dfc$year == 1964]
  k_nrc_2024 <- dfc$K_NRC_phys[dfc$year == 2024]
  non_contracting <- (k_nrc_1964 > k_nrc_1931) && (k_nrc_2024 > k_nrc_1964)
  admissible_nrc  <- !is.na(fit_c$theta_NRC) && (fit_c$theta_NRC > 0)

  cand_eval_list[[cnm]] <- data.frame(
    Candidate            = cnm,
    K_NRC_1931           = k_nrc_1931,
    K_NRC_1964           = k_nrc_1964,
    K_NRC_2024           = k_nrc_2024,
    Non_Contracting_1964 = non_contracting,
    theta_NRC            = fit_c$theta_NRC,
    theta_NRC_sd         = fit_c$theta_NRC_sd,
    theta_kappa          = fit_c$theta_kappa,
    theta_kappa_sd       = fit_c$theta_kappa_sd,
    theta_inter_w        = fit_c$theta_inter_w,
    theta_inter_w_sd     = fit_c$theta_inter_w_sd,
    theta_inter_p        = fit_c$theta_inter_p,
    theta_inter_p_sd     = fit_c$theta_inter_p_sd,
    ADF_stat             = fit_c$ADF_stat,
    Shin_stat            = fit_c$Shin_stat,
    VW_S05               = fit_c$VW_S05,
    Readiness_Verdict    = ifelse(non_contracting && admissible_nrc, "PASS_EMPIRICAL_BASELINE", "DIAGNOSTIC_ONLY_REJECTED"),
    stringsAsFactors     = FALSE
  )
}

cand_eval_df <- do.call(rbind, cand_eval_list)
write.csv(cand_eval_df, cand_out, row.names = FALSE)

cat("\n========================================================================\n")
cat("Specification B Physical Results saved to: ", csv_out, "\n")
cat("Candidate Readiness Evaluation saved to:   ", cand_out, "\n")
cat("========================================================================\n")
