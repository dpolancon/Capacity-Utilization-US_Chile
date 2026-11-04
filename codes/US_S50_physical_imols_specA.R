#!/usr/bin/env Rscript

# US_S50_physical_imols_specA.R
# ==============================================================================
# Step B.2: Section 3.1 IM-OLS Estimation: Aggregate Physical Capital in Operation
#
# Methodology: Cointegrating Multivariate Polynomial Regression (CMPR) IM-OLS (Vogelsang et al. 2024)
# - Input Capital: Warm-Up Repaired Gross Physical Capital in Operation (C4_WARMUP)
# - Preserves FWL Orthogonalization (fwl_orthogonalize) so the level restriction
#   is placed in the intercept/step-shifts (alpha, gamma) rather than shifting
#   theta_0 and truncating the state-dependent elasticity theta_t(C_t) across
#   the empirical range of distributive conflict.
# - Stores full joint covariance matrix vtheta and FWL auxiliary coefficients.
# - Evaluates Set 1 (Raw Wage Share), Set 2 (Stock-Weighted C_t = w*(1-iota)),
#   and Set 2_Flow (Flow-Weighted C^{flow}_t = w*s_P).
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

csv_out <- file.path(out_dir, "s50_physical_section31_results.csv")
rds_out <- file.path(out_dir, "s50_physical_fitted_models.rds")

cat("========================================================================\n")
cat("S50-Physical: CMPR IM-OLS Specification A on Physical Capital in Operation\n")
cat("========================================================================\n")

if (!file.exists(input_csv)) stop("Missing physical capital input panel: ", input_csv)

df <- read.csv(input_csv, stringsAsFactors = FALSE)
df <- df[df$year >= 1931 & df$year <= 2024, ]
df <- df[order(df$year), ]

df$y_t       <- df$y_t
df$k_cap     <- df$k_cap_phys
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

# FWL Orthogonalization helper: returns residual and auxiliary projection coefficients
fwl_orthogonalize <- function(inter_raw, k_vec, deter_mat) {
  aux_df <- data.frame(inter_raw = inter_raw, k = k_vec)
  if (ncol(deter_mat) > 0) {
    aux_df <- cbind(aux_df, deter_mat)
  }
  fit_aux <- lm(inter_raw ~ . - 1, data = aux_df)
  res <- fit_aux$residuals
  attr(res, "aux_coef") <- coef(fit_aux)
  return(res)
}

run_s50_model <- function(df_data, y_var, k_var, w_var_lag, set_id, model_id, wage_lbl, k_lbl, break_mode = "Yes") {
  y   <- df_data[[y_var]]
  k   <- df_data[[k_var]]
  w   <- df_data[[w_var_lag]]
  w_c <- w - w[1]

  if (set_id == "Set_1") {
    C_index   <- w
    C_index_c <- w_c
    inter_raw <- k * w_c
  } else if (set_id == "Set_2_flow") {
    s_P       <- df_data[["s_P_lag1"]]
    C_index   <- w * s_P
    C_index_c <- C_index - C_index[1]
    inter_raw <- k * C_index_c
  } else {
    iota      <- df_data[["iota_lag1"]]
    C_index   <- w * (1 - iota)
    C_index_c <- C_index - C_index[1]
    inter_raw <- k * C_index_c
  }

  deter_base <- matrix(1, nrow = length(y), ncol = 1)
  colnames(deter_base) <- "const"

  # PASS 1: Base estimation
  inter_ortho_base <- fwl_orthogonalize(inter_raw, k, deter_base)
  aux_coef_final   <- attr(inter_ortho_base, "aux_coef")

  X_mat_base  <- cbind(k_cap = k, k_x_omega = as.numeric(inter_ortho_base))
  X_base_base <- cbind(k_cap = k)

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

      # PASS 2: Re-FWL and Re-Estimate
      inter_ortho_full <- fwl_orthogonalize(inter_raw, k, deter_full)
      aux_coef_final   <- attr(inter_ortho_full, "aux_coef")
      X_mat_full       <- cbind(k_cap = k, k_x_omega = as.numeric(inter_ortho_full))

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

  Sy      <- cumsum(y)
  res_sum <- fit$u.plus2
  if (is.null(res_sum)) res_sum <- fit$residuals
  r2_sum  <- if (!is.null(res_sum)) max(0, 1 - (sum(res_sum^2) / sum((Sy - mean(Sy))^2))) else NA

  cor_X    <- tryCatch(cor(X_mat_final), error = function(e) NULL)
  vif_vals <- tryCatch(diag(solve(cor_X)), error = function(e) rep(NA, ncol(X_mat_final)))
  names(vif_vals) <- colnames(X_mat_final)

  coefs <- as.vector(fit$theta)
  sds   <- as.vector(fit$sd.theta)
  nms   <- names(fit$theta)

  d_k   <- ncol(deter_final)
  b_idx <- d_k + 1  # k_cap
  d_idx <- d_k + 2  # interaction

  b_hat_val <- safe_scalar(vw_res$b_hat, 0.15)
  k_reg_val <- safe_scalar(vw_res$k_reg, 2L)

  theta_K_val      <- safe_scalar(coefs[b_idx])
  theta_K_sd_val   <- safe_scalar(sds[b_idx])
  theta_omK_val    <- safe_scalar(coefs[d_idx])
  theta_omK_sd_val <- safe_scalar(sds[d_idx])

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

  theta_K_stars   <- mc_stars(abs(theta_K_val / theta_K_sd_val),     "t_kappa")
  theta_omK_stars <- mc_stars(abs(theta_omK_val / theta_omK_sd_val), "t_ortho1")
  vw_stars        <- safe_scalar(vw_res$stars, "")

  cov_01 <- if (!is.null(fit$vtheta) && nrow(fit$vtheta) >= d_idx) fit$vtheta[b_idx, d_idx] else NA_real_

  dummy_coefs_str <- ""
  dummy_sds_str   <- ""
  dummy_names_str <- ""
  if (d_k > 1) {
    d_coefs <- coefs[2:d_k]
    d_sds   <- sds[2:d_k]
    d_nms   <- nms[2:d_k]
    dummy_coefs_str <- paste(sprintf("%.6f", d_coefs), collapse = "|")
    dummy_sds_str   <- paste(sprintf("%.6f", d_sds), collapse = "|")
    dummy_names_str <- paste(d_nms, collapse = "|")
  }

  fitted_store[[model_id]] <<- list(
    Model_ID       = model_id,
    Spec_Set       = set_id,
    Wage_Label     = wage_lbl,
    Capital_Label  = k_lbl,
    years          = df_data$year,
    y              = y,
    X_mat          = X_mat_final,
    deter          = deter_final,
    C_index        = C_index,
    C_index_c      = C_index_c,
    aux_coef       = aux_coef_final,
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

  data.frame(
    Model_ID         = model_id,
    Spec_Set         = set_id,
    Wage_Label       = wage_lbl,
    Capital_Label    = k_lbl,
    T_obs            = T_obs,
    alpha            = safe_scalar(coefs[1]),
    alpha_sd         = safe_scalar(sds[1]),
    dummy_names      = dummy_names_str,
    dummy_coefs      = dummy_coefs_str,
    dummy_sds        = dummy_sds_str,
    theta_K          = theta_K_val,
    theta_K_sd       = theta_K_sd_val,
    theta_K_stars    = theta_K_stars,
    theta_omegaK     = theta_omK_val,
    theta_omegaK_sd  = theta_omK_sd_val,
    theta_omK_stars  = theta_omK_stars,
    cov_theta0_theta1 = safe_scalar(cov_01),
    fwl_pi_k         = safe_scalar(aux_coef_final["k"]),
    VIF_k            = safe_scalar(vif_vals["k_cap"]),
    VIF_inter        = safe_scalar(vif_vals["k_x_omega"]),
    ADF_stat         = safe_scalar(t_adf),
    ADF_stars        = p_stars_adf,
    Shin_stat        = safe_scalar(C_shin),
    Shin_stars       = p_stars_shin,
    VW_S05           = safe_scalar(vw_res$stat),
    VW_stars         = vw_stars,
    b_hat            = b_hat_val,
    k_reg            = k_reg_val,
    omega_u_v        = safe_scalar(fit$omega.u.v),
    R2_sum           = safe_scalar(r2_sum),
    Break_Years      = break_years_str,
    stringsAsFactors = FALSE
  )
}

spec_grid <- list(
  # Set 1: Raw Wage Share
  list(id = "M1.11a", set = "Set_1", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA",          brk = "No"),
  list(id = "M1.11b", set = "Set_1", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA",          brk = "Yes"),
  list(id = "M1.12a", set = "Set_1", wage = "omega_CORP_GVA_lag1",             lbl = "CORP Baseline GVA",         brk = "No"),
  list(id = "M1.12b", set = "Set_1", wage = "omega_CORP_GVA_lag1",             lbl = "CORP Baseline GVA",         brk = "Yes"),
  list(id = "M1.13a", set = "Set_1", wage = "omega_ST_Tier1_GVA_lag1",         lbl = "Shaikh-Tonak Tier 1 GVA",   brk = "No"),
  list(id = "M1.13b", set = "Set_1", wage = "omega_ST_Tier1_GVA_lag1",         lbl = "Shaikh-Tonak Tier 1 GVA",   brk = "Yes"),
  list(id = "M1.14a", set = "Set_1", wage = "omega_CORP_GVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 GVA", brk = "No"),
  list(id = "M1.14b", set = "Set_1", wage = "omega_CORP_GVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 GVA", brk = "Yes"),
  list(id = "M1.15a", set = "Set_1", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA",          brk = "No"),
  list(id = "M1.15b", set = "Set_1", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA",          brk = "Yes"),
  list(id = "M1.17a", set = "Set_1", wage = "omega_ST_Tier1_NVA_lag1",         lbl = "Shaikh-Tonak Tier 1 NVA",   brk = "No"),
  list(id = "M1.17b", set = "Set_1", wage = "omega_ST_Tier1_NVA_lag1",         lbl = "Shaikh-Tonak Tier 1 NVA",   brk = "Yes"),
  list(id = "M1.18a", set = "Set_1", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA", brk = "No"),
  list(id = "M1.18b", set = "Set_1", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA", brk = "Yes"),
  list(id = "M1.19a", set = "Set_1", wage = "omega_CORP_NVA_clean_Tier2_lag1", lbl = "Clean Corporate Tier 2 NVA", brk = "No"),
  list(id = "M1.19b", set = "Set_1", wage = "omega_CORP_NVA_clean_Tier2_lag1", lbl = "Clean Corporate Tier 2 NVA", brk = "Yes"),
  list(id = "M1.20a", set = "Set_1", wage = "omega_ST_Tier2_NVA_lag1",         lbl = "Shaikh-Tonak Tier 2 NVA",   brk = "No"),
  list(id = "M1.20b", set = "Set_1", wage = "omega_ST_Tier2_NVA_lag1",         lbl = "Shaikh-Tonak Tier 2 NVA",   brk = "Yes"),

  # Set 2: Effective Wage Pressure C^{stock}_t = w_{t-1}(1 - iota_{t-1})
  list(id = "M1.21a", set = "Set_2", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA",          brk = "No"),
  list(id = "M1.21b", set = "Set_2", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA",          brk = "Yes"),
  list(id = "M1.22a", set = "Set_2", wage = "omega_CORP_GVA_lag1",             lbl = "CORP Baseline GVA",         brk = "No"),
  list(id = "M1.22b", set = "Set_2", wage = "omega_CORP_GVA_lag1",             lbl = "CORP Baseline GVA",         brk = "Yes"),
  list(id = "M1.23a", set = "Set_2", wage = "omega_ST_Tier1_GVA_lag1",         lbl = "Shaikh-Tonak Tier 1 GVA",   brk = "No"),
  list(id = "M1.23b", set = "Set_2", wage = "omega_ST_Tier1_GVA_lag1",         lbl = "Shaikh-Tonak Tier 1 GVA",   brk = "Yes"),
  list(id = "M1.24a", set = "Set_2", wage = "omega_CORP_GVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 GVA", brk = "No"),
  list(id = "M1.24b", set = "Set_2", wage = "omega_CORP_GVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 GVA", brk = "Yes"),
  list(id = "M1.25a", set = "Set_2", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA",          brk = "No"),
  list(id = "M1.25b", set = "Set_2", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA",          brk = "Yes"),
  list(id = "M1.27a", set = "Set_2", wage = "omega_ST_Tier1_NVA_lag1",         lbl = "Shaikh-Tonak Tier 1 NVA",   brk = "No"),
  list(id = "M1.27b", set = "Set_2", wage = "omega_ST_Tier1_NVA_lag1",         lbl = "Shaikh-Tonak Tier 1 NVA",   brk = "Yes"),
  list(id = "M1.28a", set = "Set_2", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA", brk = "No"),
  list(id = "M1.28b", set = "Set_2", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA", brk = "Yes"),
  list(id = "M1.29a", set = "Set_2", wage = "omega_CORP_NVA_clean_Tier2_lag1", lbl = "Clean Corporate Tier 2 NVA", brk = "No"),
  list(id = "M1.29b", set = "Set_2", wage = "omega_CORP_NVA_clean_Tier2_lag1", lbl = "Clean Corporate Tier 2 NVA", brk = "Yes"),
  list(id = "M1.30a", set = "Set_2", wage = "omega_ST_Tier2_NVA_lag1",         lbl = "Shaikh-Tonak Tier 2 NVA",   brk = "No"),
  list(id = "M1.30b", set = "Set_2", wage = "omega_ST_Tier2_NVA_lag1",         lbl = "Shaikh-Tonak Tier 2 NVA",   brk = "Yes"),

  # Set 2 Flow: Flow-Weighted Effective Wage Pressure C^{flow}_t = w_{t-1} s_{P,t-1}
  list(id = "M1.31a", set = "Set_2_flow", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (Flow s_P)",          brk = "No"),
  list(id = "M1.31b", set = "Set_2_flow", wage = "omega_NFC_GVA_lag1",              lbl = "NFC Baseline GVA (Flow s_P)",          brk = "Yes"),
  list(id = "M1.35a", set = "Set_2_flow", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (Flow s_P)",          brk = "No"),
  list(id = "M1.35b", set = "Set_2_flow", wage = "omega_NFC_NVA_lag1",              lbl = "NFC Baseline NVA (Flow s_P)",          brk = "Yes"),
  list(id = "M1.38a", set = "Set_2_flow", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA (Flow s_P)", brk = "No"),
  list(id = "M1.38b", set = "Set_2_flow", wage = "omega_CORP_NVA_clean_Tier1_lag1", lbl = "Clean Corporate Tier 1 NVA (Flow s_P)", brk = "Yes")
)

cat(sprintf("Estimating %d Specification A Models on Warm-Up Repaired Physical Capital (C4_WARMUP)...\n", length(spec_grid)))

results_list <- list()
for (sg in spec_grid) {
  if (!(sg$wage %in% colnames(df))) next
  df_sub <- df[complete.cases(df[, c("y_t", "k_cap", sg$wage, "iota_lag1", "s_P_lag1")]), ]
  res_row <- run_s50_model(
    df_data    = df_sub,
    y_var      = "y_t",
    k_var      = "k_cap",
    w_var_lag  = sg$wage,
    set_id     = sg$set,
    model_id   = sg$id,
    wage_lbl   = sg$lbl,
    k_lbl      = "Physical Operating Capital (C4_WARMUP)",
    break_mode = sg$brk
  )
  if (!is.null(res_row)) {
    results_list[[sg$id]] <- res_row
    cat(sprintf("  [%s | %-34s | brk=%-3s] theta_0 = %.4f (%.4f)%s | theta_1 = %.4f (%.4f)%s | ADF=%.2f%s | Shin=%.3f | T=%d\n",
                sg$id, sg$lbl, sg$brk,
                res_row$theta_K, res_row$theta_K_sd, res_row$theta_K_stars,
                res_row$theta_omegaK, res_row$theta_omegaK_sd, res_row$theta_omK_stars,
                res_row$ADF_stat, res_row$ADF_stars, res_row$Shin_stat, res_row$T_obs))
  }
}

final_df <- do.call(rbind, results_list)
write.csv(final_df, csv_out, row.names = FALSE)
saveRDS(fitted_store, rds_out)

cat("\n========================================================================\n")
cat("Results saved to: ", csv_out, "\n")
cat("Fitted models saved to: ", rds_out, "\n")
cat("========================================================================\n")
