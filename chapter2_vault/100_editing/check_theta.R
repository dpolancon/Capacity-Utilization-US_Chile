repo_root <- "C:/ReposGitHub/Capacity-Utilization-US_Chile"
input_csv <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "us_physical_capital_panel_c4.csv")
rds_specB <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "s61_physical_fitted_models.rds")

df <- read.csv(input_csv)
df <- df[df$year >= 1932 & df$year <= 2024, ]
fsB <- readRDS(rds_specB)

for (mid in c("M2.44b", "M2.41b", "M2.43b", "M2.31b", "M2.33b", "M2.34b")) {
  mB <- fsB[[mid]]
  if (is.null(mB)) next
  
  kn <- df$k_NRC_phys - df$k_NRC_phys[1]
  kp <- df$kappa_phys - df$kappa_phys[1]
  pk <- df$p_rel - df$p_rel[1]
  w_var <- if (grepl("Clean", mB$Wage_Label)) "omega_CORP_NVA_clean_Tier1_lag1" else if (grepl("Tier 1", mB$Wage_Label)) "omega_ST_Tier1_NVA_lag1" else "omega_NFC_NVA_lag1"
  wB <- df[[w_var]]
  C_idx <- wB * (1 - df$iota_lag1)
  C_idx_c <- C_idx - C_idx[1]
  
  aux_df <- as.data.frame(cbind(k_NRC = kn, kappa = kp, mB$deter))
  fit_aux_w <- lm(kp * C_idx_c ~ . - 1, data = aux_df)
  fit_aux_p <- lm(kp * pk ~ . - 1, data = aux_df)
  
  a_w_NRC <- coef(fit_aux_w)["k_NRC"]
  a_w_kp  <- coef(fit_aux_w)["kappa"]
  a_p_NRC <- coef(fit_aux_p)["k_NRC"]
  a_p_kp  <- coef(fit_aux_p)["kappa"]
  
  thetaB <- mB$fit$theta
  dk <- ncol(mB$deter)
  theta_NRC_hat <- thetaB[dk + 1]
  theta_kp_hat  <- thetaB[dk + 2]
  theta_iw_hat  <- thetaB[dk + 3]
  theta_ip_hat  <- thetaB[dk + 4]
  
  theta_NRC_str <- theta_NRC_hat - theta_iw_hat * a_w_NRC - theta_ip_hat * a_p_NRC
  theta_kp_str  <- theta_kp_hat  - theta_iw_hat * a_w_kp  - theta_ip_hat * a_p_kp
  
  mp_kappa_str <- theta_kp_str + theta_iw_hat * C_idx_c + theta_ip_hat * pk
  s_ME <- df$K_ME_phys / df$K_operating_phys
  theta_t_specB <- theta_NRC_str + s_ME * mp_kappa_str
  
  cat(sprintf("[%s] theta_NRC_hat: %.3f | theta_NRC_str: %.3f | theta_t range: [%.3f, %.3f]\n",
              mid, theta_NRC_hat, theta_NRC_str, min(theta_t_specB), max(theta_t_specB)))
}
