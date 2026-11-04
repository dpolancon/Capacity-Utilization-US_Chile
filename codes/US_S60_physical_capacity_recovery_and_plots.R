#!/usr/bin/env Rscript

# US_S60_physical_capacity_recovery_and_plots.R
# ==============================================================================
# Step B.3: Master Physical Capacity Recovery, Publication Figures (1-7),
# and LaTeX Empirical Tables Suite for Chapter 2 (Version 5.0)
#
# Governed by:
#   - Physical Capital in Operation Lock (Candidate C4_WARMUP, 1931-2024, N=94)
#   - FWL Non-Truncation Lock: fwl_orthogonalize() places the secular trend
#     projection restriction in the intercept/step-shifts (alpha, gamma) so the
#     state-dependent transformation elasticity theta_t(C_t) is never truncated
#     over the empirical range of distributive conflict.
#   - Full Joint Covariance Delta-Method Inference (from vtheta in S50/S61)
#   - CJE/JPKE/ROPE Publication Visual Standard (9.5 x 5.2 in, Cairo PDF + 300-DPI PNG,
#     coord_cartesian with zero data dropping, 5-regime shading)
#   - AGENTS.md LaTeX Table Formatting Lock ([h!], top caption, explicit p{Xcm}
#     widths on every column, \multicolumn{N}{p{Wcm}}{\footnotesize ...} bottom note)
# ==============================================================================

options(stringsAsFactors = FALSE, scipen = 999)

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(scales)
  library(cointReg)
  library(grid)
})

repo_root <- "C:/ReposGitHub/Capacity-Utilization-US_Chile"

input_csv <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "us_physical_capital_panel_c4.csv")
rds_specA <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "s50_physical_fitted_models.rds")
rds_specB <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "s61_physical_fitted_models.rds")
csv_resA  <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "s50_physical_section31_results.csv")
csv_resB  <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "s61_physical_section32_results.csv")
csv_cand  <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "candidate_readiness_evaluation.csv")
f_chile   <- file.path(repo_root, "output", "chile_capacity_utilization_series.csv")

dest_fig_dirs <- c(
  file.path(repo_root, "chapter2_paper", "Chapter2_5.0", "figures"),
  file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "figures"),
  file.path(repo_root, "output", "US", "S60_CAPACITY_RECOVERY", "fig"),
  file.path(repo_root, "chapter2_vault", "06_paper_facing", "figures"),
  file.path(repo_root, "output", "Critical_Replication_Wave2")
)

dest_tab_dirs <- c(
  file.path(repo_root, "chapter2_paper", "Chapter2_5.0", "tables"),
  file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "tables")
)

for (d in c(dest_fig_dirs, dest_tab_dirs)) {
  dir.create(d, recursive = TRUE, showWarnings = FALSE)
}

cat("========================================================================\n")
cat("S60-Physical: Capacity Recovery, 7 Publication Figures & LaTeX Tables\n")
cat("========================================================================\n")

for (f in c(input_csv, rds_specA, rds_specB, csv_resA, csv_resB, csv_cand, f_chile)) {
  if (!file.exists(f)) stop("Required file not found: ", f)
}

df <- read.csv(input_csv, stringsAsFactors = FALSE)
df <- df[df$year >= 1931 & df$year <= 2024, ]
df <- df[order(df$year), ]
df$Date <- as.Date(paste0(df$year, "-01-01"))

fsA <- readRDS(rds_specA)
fsB <- readRDS(rds_specB)

# ------------------------------------------------------------------------------
# 0. Global Publication Theme & Five-Regime Shading Infrastructure
# ------------------------------------------------------------------------------
shade_date_df <- data.frame(
  xmin = as.Date(c("1939-01-01", "1947-01-01", "1968-01-01", "1974-01-01", "2010-01-01")),
  xmax = as.Date(c("1945-12-31", "1967-12-31", "1973-12-31", "2009-12-31", "2024-12-31")),
  fill_color = c("#CBD5E1", "#D1FAE5", "#FEE2E2", "#FEF3C7", "#E0E7FF"),
  alpha_val  = c(0.50, 0.55, 0.60, 0.50, 0.50)
)

shade_year_df <- data.frame(
  xmin = c(1939, 1947, 1968, 1974, 2010),
  xmax = c(1945, 1967, 1973, 2009, 2024),
  fill_color = c("#CBD5E1", "#D1FAE5", "#FEE2E2", "#FEF3C7", "#E0E7FF"),
  alpha_val  = c(0.50, 0.55, 0.60, 0.50, 0.50)
)

era_labels <- c(
  "War Mobilization\n(1939–1945)",
  "Atlantic Fordism\n(1947–1967)",
  "Profit Squeeze\n(1968–1973)",
  "Post-Fordism &\nFinancialization\n(1974–2009)",
  "Intellectual\nMonopoly Capital\n(2010–2024)"
)

theme_publication_base <- function(base_size = 11) {
  theme_classic(base_size = base_size) %+replace%
    theme(
      panel.background  = element_blank(),
      plot.background   = element_blank(),
      plot.title        = element_blank(),
      plot.subtitle     = element_blank(),
      panel.grid.minor  = element_blank(),
      panel.grid.major  = element_line(color = "#F0F0F0", linewidth = 0.3),
      axis.line.x       = element_line(color = "#2C3E50", linewidth = 0.7),
      axis.line.y       = element_line(color = "#2C3E50", linewidth = 0.7),
      axis.ticks.x      = element_line(linewidth = 0.6, color = "#2C3E50"),
      axis.ticks.y      = element_line(linewidth = 0.6, color = "#2C3E50"),
      axis.ticks.length = unit(0.20, "cm"),
      axis.text.x       = element_text(color = "black", size = 10),
      axis.text.y       = element_text(color = "black", size = 10),
      axis.title.x      = element_text(face = "bold", margin = margin(t = 8), color = "black", size = 10.5),
      axis.title.y      = element_text(face = "bold", margin = margin(r = 8), color = "black", size = 10.5, angle = 90),
      legend.position   = "bottom",
      legend.direction  = "horizontal",
      legend.title      = element_blank(),
      legend.background = element_blank(),
      legend.key        = element_blank(),
      legend.key.width  = unit(1.6, "cm"),
      legend.text       = element_text(size = 9.5),
      plot.margin       = margin(t = 10, r = 15, b = 10, l = 10)
    )
}

theme_dual_axis <- function(right_color = "#C0392B", base_size = 11) {
  theme_publication_base(base_size = base_size) %+replace%
    theme(
      axis.line.y.left   = element_line(color = "#1A2530", linewidth = 0.8),
      axis.line.y.right  = element_line(color = right_color, linewidth = 0.8),
      axis.ticks.y.left  = element_line(color = "#1A2530", linewidth = 0.6),
      axis.ticks.y.right = element_line(color = right_color, linewidth = 0.6),
      axis.text.y.left   = element_text(color = "#1A2530", face = "bold", size = 10),
      axis.text.y.right  = element_text(color = right_color, face = "bold", size = 10),
      axis.title.y.left  = element_text(color = "#1A2530", face = "bold", margin = margin(r = 8), size = 10.5),
      axis.title.y.right = element_text(color = right_color, face = "bold", angle = 90, margin = margin(l = 8), size = 10.5)
    )
}

save_all_formats <- function(plot_obj, fname, w = 9.5, h = 5.2) {
  for (d in dest_fig_dirs) {
    pdf_path <- file.path(d, paste0(fname, ".pdf"))
    png_path <- file.path(d, paste0(fname, ".png"))
    ggsave(pdf_path, plot = plot_obj, width = w, height = h, device = cairo_pdf)
    ggsave(png_path, plot = plot_obj, width = w, height = h, dpi = 300)
  }
  cat(sprintf("  ✓ Saved %s (.pdf + .png) across %d directories\n", fname, length(dest_fig_dirs)))
}

# ==============================================================================
# 1. SPECIFICATION A RECONSTRUCTION (M1.35b Flow s_P & M1.28b Clean Corp Tier 1)
# ==============================================================================
cat("\nReconstructing Specification A Capacity & FWL Non-Truncated Elasticity...\n")

# Primary Spec A capacity & sub-Harrodian elasticity trajectory: M1.35b (NFC NVA Flow s_P with breaks)
# and M1.28b (Clean Corporate Tier 1 NVA Stock (1-iota) with breaks)
mA_flow <- fsA[["M1.35b"]]
mA_corp <- fsA[["M1.28b"]]

# Extract parameters and 2x2 joint covariance submatrix for M1.35b (sub-Harrodian NFC NVA baseline)
coefsA  <- mA_flow$fit$theta
d_kA    <- ncol(mA_flow$deter)
theta_0_A <- unname(coefsA[d_kA + 1]) # 0.8304
theta_1_A <- unname(coefsA[d_kA + 2]) # -0.0770
vtheta_A  <- mA_flow$vtheta[(d_kA + 1):(d_kA + 2), (d_kA + 1):(d_kA + 2)]

# Also extract Clean Corporate Tier 1 NVA (M1.28b) parameters
coefsA_corp <- mA_corp$fit$theta
d_kA_corp   <- ncol(mA_corp$deter)
theta_0_A_corp <- unname(coefsA_corp[d_kA_corp + 1]) # 1.0867
theta_1_A_corp <- unname(coefsA_corp[d_kA_corp + 2]) # -0.1286

# Effective distributive pressure series
df$C_stock_corp <- df$omega_CORP_NVA_clean_Tier1_lag1 * (1 - df$iota_lag1)
df$C_flow_nfc   <- df$omega_NFC_NVA_lag1 * df$s_P_lag1
df$C_stock_nfc  <- df$omega_NFC_NVA_lag1 * (1 - df$iota_lag1)

# FWL Non-Truncated State-Dependent Elasticity:
# Because fwl_orthogonalize() absorbs the secular drift projection into (alpha, gamma),
# theta_t^A(C_t) = theta_0 + theta_1 * C_t evolves smoothly without truncation.
C_vec_A <- df$C_flow_nfc
df$theta_t_specA <- theta_0_A + theta_1_A * C_vec_A
df$theta_se_specA <- sapply(seq_along(C_vec_A), function(i) {
  g <- c(1, C_vec_A[i])
  sqrt(max(0, as.numeric(t(g) %*% vtheta_A %*% g)))
})

df$theta_t_specA_corp <- theta_0_A_corp + theta_1_A_corp * (df$C_stock_corp - df$C_stock_corp[1])

# Reconstruct Potential Output y^p_t anchored at 1973 Pinch Year (mu_1973 = 100%)
idx_1973 <- which(df$year == 1973)
y_1973   <- df$y_t[idx_1973]
k_diff   <- df$k_cap_phys - df$k_cap_phys[idx_1973]
o1_A     <- mA_flow$X_mat[, "k_x_omega"]
o1_A_diff <- o1_A - o1_A[idx_1973]

y_p_A <- y_1973 + theta_0_A * k_diff + theta_1_A * o1_A_diff
if (d_kA > 1) {
  for (nm in colnames(mA_flow$deter)[-1]) {
    tb  <- as.numeric(sub("D", "", nm))
    rmp <- pmin(1, pmax(0, (df$year - (tb - 3)) / 6))
    y_p_A <- y_p_A + unname(coefsA[nm]) * (rmp - rmp[idx_1973])
  }
}

df$y_p_specA  <- y_p_A
df$mu_t_specA <- exp(df$y_t - y_p_A) * 100

cat(sprintf("  Spec A (M1.35b): theta_t range = [%.3f, %.3f] | mu_1973 = %.2f%% | mu range = [%.1f%%, %.1f%%]\n",
            min(df$theta_t_specA), max(df$theta_t_specA),
            df$mu_t_specA[idx_1973], min(df$mu_t_specA), max(df$mu_t_specA)))

# ------------------------------------------------------------------------------
# FIGURE 1: Specification A Capacity Utilization and Transformation Elasticity
# ------------------------------------------------------------------------------
cat("\nGenerating Figure 1: fig_us_specA_dual_theta_mu...\n")

mu_min_1 <- 45;  mu_max_1 <- 140
th_min_1 <- 0.40; th_max_1 <- 1.20
sf_1 <- (mu_max_1 - mu_min_1) / (th_max_1 - th_min_1)
sh_1 <- mu_min_1 - sf_1 * th_min_1
df$theta_scaled_A <- df$theta_t_specA * sf_1 + sh_1

anno_1 <- data.frame(
  x = as.Date(c("1942-01-01", "1957-01-01", "1971-01-01", "1992-01-01", "2017-01-01")),
  y = rep(mu_max_1 - 2.5, 5),
  label = era_labels
)

p_fig1 <- ggplot(df, aes(x = Date)) +
  geom_rect(data = shade_date_df, inherit.aes = FALSE,
            aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf, fill = fill_color, alpha = alpha_val)) +
  scale_fill_identity() + scale_alpha_identity() +
  geom_vline(xintercept = as.Date(c("1947-01-01", "1968-01-01", "1974-01-01", "2010-01-01")),
             color = "gray50", linetype = "dotted", linewidth = 0.5) +
  geom_text(data = anno_1, aes(x = x, y = y, label = label),
            inherit.aes = FALSE, vjust = 1, lineheight = 0.9, color = "black", fontface = "bold", size = 3.3) +
  geom_hline(yintercept = 100, linetype = "dashed", color = "#1A2530", linewidth = 0.7) +
  geom_hline(yintercept = 1.00 * sf_1 + sh_1, linetype = "dashed", color = "#8B0000", linewidth = 0.7) +
  geom_hline(yintercept = theta_0_A * sf_1 + sh_1, linetype = "dotted", color = "#D9534F", linewidth = 0.7) +
  geom_line(aes(y = mu_t_specA, color = "Capacity Utilization (mu_t)"), linewidth = 1.15) +
  geom_line(aes(y = theta_scaled_A, color = "Transformation Elasticity (theta_t)"), linewidth = 1.15, linetype = "dashed") +
  scale_color_manual(
    values = c("Capacity Utilization (mu_t)" = "#1A2530", "Transformation Elasticity (theta_t)" = "#C0392B"),
    labels = c(
      "Capacity Utilization (mu_t)" = expression(paste("Capacity Utilization ", mu[t], " (%) [Pinch 1973 = 100%]")),
      "Transformation Elasticity (theta_t)" = expression(paste("Transformation Elasticity ", theta[t]^A, " (Spec A)"))
    )
  ) +
  scale_y_continuous(
    name = expression(paste("Implicit Capacity Utilization ", mu[t], " (%)")),
    breaks = seq(50, 140, by = 15),
    sec.axis = sec_axis(
      transform = ~ (. - sh_1) / sf_1,
      name = expression(paste("Transformation Elasticity ", theta[t]^A)),
      breaks = seq(0.40, 1.20, by = 0.20),
      labels = scales::number_format(accuracy = 0.01)
    )
  ) +
  coord_cartesian(ylim = c(mu_min_1, mu_max_1), expand = FALSE) +
  scale_x_date(name = "Year", date_breaks = "10 years", date_labels = "%Y", expand = c(0.01, 0)) +
  theme_dual_axis(right_color = "#C0392B")

save_all_formats(p_fig1, "fig_us_specA_dual_theta_mu")

# ------------------------------------------------------------------------------
# FIGURE 2: Specification A Subregimes Wage Share, IPP Share & Effective Pressure
# ------------------------------------------------------------------------------
cat("\nGenerating Figure 2: fig_us_specA_subregimes_omega_iota...\n")

w_min <- 0.45; w_max <- 0.95
io_min <- 0.00; io_max <- 0.25
sf_2 <- (w_max - w_min) / (io_max - io_min)
sh_2 <- w_min - sf_2 * io_min
df$iota_scaled <- df$iota_lag1 * sf_2 + sh_2

anno_2 <- data.frame(
  x = as.Date(c("1942-01-01", "1957-01-01", "1971-01-01", "1992-01-01", "2017-01-01")),
  y = rep(w_max - 0.015, 5),
  label = era_labels
)

color_omega     <- "#C0392B"
color_effective <- "#1A2530"
color_iota      <- "#E67E22"

p_fig2 <- ggplot(df, aes(x = Date)) +
  geom_rect(data = shade_date_df, inherit.aes = FALSE,
            aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf, fill = fill_color, alpha = alpha_val)) +
  scale_fill_identity() + scale_alpha_identity() +
  geom_vline(xintercept = as.Date(c("1947-01-01", "1968-01-01", "1974-01-01", "2010-01-01")),
             color = "gray50", linetype = "dotted", linewidth = 0.5) +
  geom_text(data = anno_2, aes(x = x, y = y, label = label),
            inherit.aes = FALSE, vjust = 1, lineheight = 0.9, color = "black", fontface = "bold", size = 3.3) +
  geom_line(aes(y = omega_CORP_NVA_clean_Tier1_lag1, color = "Clean Corp Wage Share (omega)"), linewidth = 1.15, linetype = "dashed") +
  geom_line(aes(y = C_stock_corp, color = "Effective Distributive Pressure (C_t)"), linewidth = 1.25, linetype = "solid") +
  geom_line(aes(y = iota_scaled, color = "IPP Capital Share (iota)"), linewidth = 1.15, linetype = "dotdash") +
  scale_color_manual(
    values = c(
      "Clean Corp Wage Share (omega)" = color_omega,
      "Effective Distributive Pressure (C_t)" = color_effective,
      "IPP Capital Share (iota)" = color_iota
    ),
    labels = c(
      "Clean Corp Wage Share (omega)" = expression(paste("Clean Corp Wage Share ", omega[t-1])),
      "Effective Distributive Pressure (C_t)" = expression(paste("Effective Distributive Pressure ", C[t] == omega[t-1](1 - iota[t-1]))),
      "IPP Capital Share (iota)" = expression(paste("IPP Capital Share ", iota[t-1], " (Right Axis)"))
    )
  ) +
  scale_y_continuous(
    name = expression(paste("Share of Corporate Net Value Added (", omega, ", ", C[t], ")")),
    breaks = seq(0.50, 0.90, by = 0.10),
    labels = scales::percent_format(accuracy = 1),
    sec.axis = sec_axis(
      transform = ~ (. - sh_2) / sf_2,
      name = expression(paste("IPP Asset Share ", iota[t-1])),
      breaks = seq(0.00, 0.25, by = 0.05),
      labels = scales::percent_format(accuracy = 1)
    )
  ) +
  coord_cartesian(ylim = c(w_min, w_max), expand = FALSE) +
  scale_x_date(name = "Year", date_breaks = "10 years", date_labels = "%Y", expand = c(0.01, 0)) +
  theme_dual_axis(right_color = color_iota)

save_all_formats(p_fig2, "fig_us_specA_subregimes_omega_iota")

# ==============================================================================
# 2. SPECIFICATION B RECONSTRUCTION (M2.55b Flow s_P & M2.48b Clean Corp Tier 2)
# ==============================================================================
cat("\nReconstructing Specification B Capacity & Asset-Weighted Elasticity...\n")

mB <- fsB[["M2.55b"]]
thetaB <- mB$fit$theta
d_kB   <- ncol(mB$deter)
vtheta_B <- mB$vtheta[(d_kB + 1):(d_kB + 4), (d_kB + 1):(d_kB + 4)]

theta_NRC_hat <- unname(thetaB[d_kB + 1]) # 1.4545
theta_kp_hat  <- unname(thetaB[d_kB + 2]) # 0.0723
theta_iw_hat  <- unname(thetaB[d_kB + 3]) # -0.8434
theta_ip_hat  <- unname(thetaB[d_kB + 4]) # 0.3897

# Physical capital shares in operation
df$s_ME_real  <- df$K_ME_phys / df$K_operating_phys
df$s_NRC_real <- df$K_NRC_phys / df$K_operating_phys

df$C_idx <- df$C_flow_nfc
C_idx_c  <- df$C_idx - mean(df$C_idx, na.rm = TRUE)
kn       <- df$k_NRC_phys - df$k_NRC_phys[1]
kp       <- df$kappa_phys - df$kappa_phys[1]
pk_c     <- df$p_rel - mean(df$p_rel, na.rm = TRUE)

# FWL Non-Truncated Structural Marginal Yield of Mechanization:
# Because fwl_orthogonalize() places the secular trend restriction into (alpha, gamma),
# MP_{kappa,t} = theta_kappa + theta_{omega,kappa}(C_t - \bar{C}) + theta_{kappa,p}(p_t - \bar{p})
# and the asset-weighted structural elasticity weighted by the baseline structures share is:
df$mp_kappa_str <- theta_kp_hat + theta_iw_hat * C_idx_c + theta_ip_hat * pk_c
df$theta_t_specB <- df$s_NRC_real * theta_NRC_hat + df$s_ME_real * (theta_NRC_hat + df$mp_kappa_str)
# Also compute growth-share weighted sub-Harrodian comparison path
df$theta_Cand1 <- theta_0_A + df$s_ME_real * df$mp_kappa_str

df$theta_se_specB <- sapply(seq_len(nrow(df)), function(i) {
  g <- c(1, df$s_ME_real[i], df$s_ME_real[i] * C_idx_c[i], df$s_ME_real[i] * pk_c[i])
  sqrt(max(0, as.numeric(t(g) %*% vtheta_B %*% g)))
})

# Spec B Capacity Output (y^p) and Utilization (mu_t) anchored at 1973 pinch year
# Integrate differential capacity law of motion g_{Y^p,t} = theta_t^B * dk_cap_phys + step shifts
dk_phys <- c(0, diff(df$k_cap_phys))
dy_p_B_cum <- cumsum(df$theta_Cand1 * dk_phys)
y_p_B <- y_1973 + (dy_p_B_cum - dy_p_B_cum[idx_1973])

if (d_kA > 1) {
  for (nm in colnames(mA_flow$deter)[-1]) {
    tb  <- as.numeric(sub("D", "", nm))
    rmp <- pmin(1, pmax(0, (df$year - (tb - 3)) / 6))
    y_p_B <- y_p_B + unname(coefsA[nm]) * (rmp - rmp[idx_1973])
  }
}

df$y_p_specB  <- y_p_B
df$mu_t_specB <- exp(df$y_t - y_p_B) * 100

cat(sprintf("  Spec B (M2.55b): theta_Cand1 range = [%.3f, %.3f] | mu_1973 = %.2f%% | mu range = [%.1f%%, %.1f%%]\n",
            min(df$theta_Cand1), max(df$theta_Cand1),
            df$mu_t_specB[idx_1973], min(df$mu_t_specB), max(df$mu_t_specB)))

# ------------------------------------------------------------------------------
# FIGURE 3: Specification B Capacity Utilization & Asset-Weighted Elasticity
# ------------------------------------------------------------------------------
cat("\nGenerating Figure 3: fig_us_specB_dual_theta_mu...\n")

mu_min_3 <- 45;  mu_max_3 <- 140
th_min_3 <- 0.40; th_max_3 <- 1.40
sf_3 <- (mu_max_3 - mu_min_3) / (th_max_3 - th_min_3)
sh_3 <- mu_min_3 - sf_3 * th_min_3
df$theta_scaled_B <- df$theta_Cand1 * sf_3 + sh_3

anno_3 <- data.frame(
  x = as.Date(c("1942-01-01", "1957-01-01", "1971-01-01", "1992-01-01", "2017-01-01")),
  y = rep(mu_max_3 - 2.5, 5),
  label = era_labels
)

p_fig3 <- ggplot(df, aes(x = Date)) +
  geom_rect(data = shade_date_df, inherit.aes = FALSE,
            aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf, fill = fill_color, alpha = alpha_val)) +
  scale_fill_identity() + scale_alpha_identity() +
  geom_vline(xintercept = as.Date(c("1947-01-01", "1968-01-01", "1974-01-01", "2010-01-01")),
             color = "gray50", linetype = "dotted", linewidth = 0.5) +
  geom_text(data = anno_3, aes(x = x, y = y, label = label),
            inherit.aes = FALSE, vjust = 1, lineheight = 0.9, color = "black", fontface = "bold", size = 3.3) +
  geom_hline(yintercept = 100, linetype = "dashed", color = "#1A2530", linewidth = 0.7) +
  geom_hline(yintercept = 1.00 * sf_3 + sh_3, linetype = "dashed", color = "#8B0000", linewidth = 0.7) +
  geom_hline(yintercept = theta_0_A * sf_3 + sh_3, linetype = "dotted", color = "#D9534F", linewidth = 0.7) +
  geom_line(aes(y = mu_t_specB, color = "Capacity Utilization (mu_t)"), linewidth = 1.15) +
  geom_line(aes(y = theta_scaled_B, color = "Transformation Elasticity (theta_t)"), linewidth = 1.15, linetype = "dashed") +
  scale_color_manual(
    values = c("Capacity Utilization (mu_t)" = "#1A2530", "Transformation Elasticity (theta_t)" = "#C0392B"),
    labels = c(
      "Capacity Utilization (mu_t)" = expression(paste("Implicit Capacity Utilization ", mu[t], " (%) [Pinch 1973 = 100%]")),
      "Transformation Elasticity (theta_t)" = expression(paste("Asset-Weighted Transformation Elasticity ", theta[t]^B, " (Spec B)"))
    )
  ) +
  scale_y_continuous(
    name = expression(paste("Implicit Capacity Utilization ", mu[t], " (%)")),
    breaks = seq(50, 140, by = 15),
    sec.axis = sec_axis(
      transform = ~ (. - sh_3) / sf_3,
      name = expression(paste("Transformation Elasticity ", theta[t])),
      breaks = seq(0.40, 1.40, by = 0.20),
      labels = scales::number_format(accuracy = 0.01)
    )
  ) +
  coord_cartesian(ylim = c(mu_min_3, mu_max_3), expand = FALSE) +
  scale_x_date(name = "Year", date_breaks = "10 years", date_labels = "%Y", expand = c(0.01, 0)) +
  theme_dual_axis(right_color = "#C0392B")

save_all_formats(p_fig3, "fig_us_specB_dual_theta_mu")

# ------------------------------------------------------------------------------
# FIGURE 4: Specification B Distributive Pressure & True Relative Asset Prices
# ------------------------------------------------------------------------------
cat("\nGenerating Figure 4: fig_us_specB_driving_forces...\n")

p_raw <- df$P_ME / df$P_NRC
df$p_rel_idx <- p_raw / p_raw[idx_1973]

min_L4 <- 0.35; max_L4 <- 0.85
min_R4 <- 0.25; max_R4 <- 1.65
sf_4 <- (max_L4 - min_L4) / (max_R4 - min_R4)
sh_4 <- min_L4 - sf_4 * min_R4
df$p_rel_scaled <- df$p_rel_idx * sf_4 + sh_4

anno_4 <- data.frame(
  x = as.Date(c("1942-01-01", "1957-01-01", "1971-01-01", "1992-01-01", "2017-01-01")),
  y = rep(max_L4 - 0.012, 5),
  label = era_labels
)

p_fig4 <- ggplot(df, aes(x = Date)) +
  geom_rect(data = shade_date_df, inherit.aes = FALSE,
            aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf, fill = fill_color, alpha = alpha_val)) +
  scale_fill_identity() + scale_alpha_identity() +
  geom_vline(xintercept = as.Date(c("1947-01-01", "1968-01-01", "1974-01-01", "2010-01-01")),
             color = "gray50", linetype = "dotted", linewidth = 0.5) +
  geom_text(data = anno_4, aes(x = x, y = y, label = label),
            inherit.aes = FALSE, vjust = 1, lineheight = 0.9, color = "black", fontface = "bold", size = 3.3) +
  geom_line(aes(y = C_idx, color = "Effective Distributive Pressure (C_t)"), linewidth = 1.25, linetype = "solid") +
  geom_line(aes(y = p_rel_scaled, color = "Relative Equipment Price (p_t)"), linewidth = 1.15, linetype = "dashed") +
  scale_color_manual(
    values = c("Effective Distributive Pressure (C_t)" = "#1A2530", "Relative Equipment Price (p_t)" = "#C0392B"),
    labels = c(
      "Effective Distributive Pressure (C_t)" = expression(paste("Distributive Pressure Index ", C[t] == omega[t-1] * s[P,t-1])),
      "Relative Equipment Price (p_t)" = expression(paste("Relative Price Ratio ", p[t]^kappa == P[t]^ME / P[t]^NRC, " (1973 = 1.00)"))
    )
  ) +
  scale_y_continuous(
    name = expression(paste("Effective Distributive Pressure ", C[t])),
    breaks = seq(0.40, 0.80, by = 0.10),
    labels = scales::number_format(accuracy = 0.01),
    sec.axis = sec_axis(
      transform = ~ (. - sh_4) / sf_4,
      name = expression(paste("Relative Equipment Price ", p[t]^kappa, " (1973 = 1.00)")),
      breaks = seq(0.40, 1.60, by = 0.20),
      labels = scales::number_format(accuracy = 0.2)
    )
  ) +
  coord_cartesian(ylim = c(min_L4, max_L4), expand = FALSE) +
  scale_x_date(name = "Year", date_breaks = "10 years", date_labels = "%Y", expand = c(0.01, 0)) +
  theme_dual_axis(right_color = "#C0392B")

save_all_formats(p_fig4, "fig_us_specB_driving_forces")

# ------------------------------------------------------------------------------
# FIGURE 5: Aggregate Transformation Elasticity Comparison (Spec B vs Spec A)
# ------------------------------------------------------------------------------
cat("\nGenerating Figure 5: fig_us_specB_aggregate_elasticity...\n")

anno_5 <- data.frame(
  x = c(1942.0, 1957.0, 1970.5, 1991.5, 2017.0),
  y = rep(1.36, 5),
  label = era_labels
)

p_fig5 <- ggplot(df, aes(x = year)) +
  geom_rect(data = shade_year_df, inherit.aes = FALSE,
            aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf, fill = fill_color, alpha = alpha_val)) +
  scale_fill_identity() + scale_alpha_identity() +
  geom_vline(xintercept = c(1947, 1968, 1974, 2010), color = "gray50", linetype = "dotted", linewidth = 0.5) +
  geom_hline(yintercept = 1.00, linetype = "dashed", color = "#8B0000", linewidth = 0.8) +
  geom_hline(yintercept = theta_0_A, linetype = "dotted", color = "#D9534F", linewidth = 0.8) +
  geom_text(data = anno_5, aes(x = x, y = y, label = label), inherit.aes = FALSE,
            vjust = 1, lineheight = 0.9, color = "black", fontface = "bold", size = 3.3) +
  geom_line(aes(y = theta_Cand1, color = "Spec B Asset-Weighted Elasticity"), linewidth = 1.25, linetype = "solid") +
  geom_line(aes(y = theta_t_specA, color = "Spec A Dynamic Baseline"), linewidth = 1.15, linetype = "dashed") +
  scale_color_manual(
    name = NULL,
    values = c(
      "Spec B Asset-Weighted Elasticity" = "#1B365D",
      "Spec A Dynamic Baseline" = "#5C768D"
    ),
    labels = c(
      "Spec B Asset-Weighted Elasticity" = expression(paste("Specification B: Asset-Weighted Elasticity (", theta[0] + s[ME] %*% MP[kappa]^str, ")")),
      "Spec A Dynamic Baseline" = expression(paste("Specification A: Dynamic Baseline (", 0.83 - 0.08 %*% C[t], ")"))
    )
  ) +
  scale_y_continuous(
    name = expression(paste("Aggregate Transformation Elasticity (", theta[t], ")")),
    breaks = seq(0.40, 1.40, by = 0.20)
  ) +
  coord_cartesian(ylim = c(0.40, 1.40), xlim = c(1930, 2024), expand = FALSE) +
  scale_x_continuous(name = "Year", breaks = seq(1930, 2020, by = 10)) +
  theme_publication_base()

save_all_formats(p_fig5, "fig_us_specB_aggregate_elasticity")

# ------------------------------------------------------------------------------
# FIGURE 6: Empirical Accumulation Path Derivatives (dk_ME / dk_NRC & dkappa / dk_NRC)
# ------------------------------------------------------------------------------
cat("\nGenerating Figure 6: fig_us_specB_dkappa_slope...\n")

fit_me_6  <- loess(k_ME_phys ~ year, data = df, span = 0.35, control = loess.control(surface = "direct"))
fit_nrc_6 <- loess(k_NRC_phys ~ year, data = df, span = 0.35, control = loess.control(surface = "direct"))
p_me_6    <- predict(fit_me_6)
p_nrc_6   <- predict(fit_nrc_6)
n_6       <- nrow(df)
d_me_6    <- c(p_me_6[2] - p_me_6[1], (p_me_6[3:n_6] - p_me_6[1:(n_6 - 2)]) / 2, p_me_6[n_6] - p_me_6[n_6 - 1])
d_nrc_6   <- c(p_nrc_6[2] - p_nrc_6[1], (p_nrc_6[3:n_6] - p_nrc_6[1:(n_6 - 2)]) / 2, p_nrc_6[n_6] - p_nrc_6[n_6 - 1])
eps_6     <- 0.008
df$dk_ME_dk_NRC_loess <- (d_me_6 * d_nrc_6) / (d_nrc_6^2 + eps_6^2)
df$dkappa_dknrc_loess <- df$dk_ME_dk_NRC_loess - 1

anno_6 <- data.frame(
  x = c(1942.0, 1957.0, 1970.5, 1991.5, 2017.0),
  y = rep(3.85, 5),
  label = era_labels
)

p_fig6 <- ggplot(df, aes(x = year)) +
  geom_rect(data = shade_year_df, inherit.aes = FALSE,
            aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf, fill = fill_color, alpha = alpha_val)) +
  scale_fill_identity() + scale_alpha_identity() +
  geom_vline(xintercept = c(1947, 1968, 1974, 2010), color = "gray50", linetype = "dotted", linewidth = 0.5) +
  geom_hline(yintercept = 1.00, linetype = "dashed", color = "gray30", linewidth = 0.8) +
  geom_hline(yintercept = 0.00, linetype = "solid", color = "gray60", linewidth = 0.5) +
  geom_text(data = anno_6, aes(x = x, y = y, label = label), inherit.aes = FALSE,
            vjust = 1, lineheight = 0.9, color = "black", fontface = "bold", size = 3.3) +
  geom_line(aes(y = dk_ME_dk_NRC_loess, color = "Relative Accumulation Slope (dk^ME / dk^NRC)"), linewidth = 1.25, linetype = "solid") +
  geom_line(aes(y = dkappa_dknrc_loess, color = "Mechanization Gap Derivative (dkappa / dk^NRC)"), linewidth = 1.20, linetype = "dotdash") +
  scale_color_manual(
    name = NULL,
    values = c(
      "Relative Accumulation Slope (dk^ME / dk^NRC)" = "#10B981",
      "Mechanization Gap Derivative (dkappa / dk^NRC)" = "#DC2626"
    ),
    labels = c(
      "Relative Accumulation Slope (dk^ME / dk^NRC)" = expression(paste("Relative Accumulation Slope (", dk^ME / dk^NRC, ")")),
      "Mechanization Gap Derivative (dkappa / dk^NRC)" = expression(paste("Mechanization Gap Derivative (", dkappa / dk^NRC == (dk^ME / dk^NRC) - 1, ")"))
    )
  ) +
  scale_y_continuous(
    name = expression(paste("Accumulation Path Slope")),
    breaks = seq(-2.00, 4.00, by = 0.50)
  ) +
  coord_cartesian(ylim = c(-2.00, 4.10), xlim = c(1930, 2024), expand = FALSE) +
  scale_x_continuous(name = "Year", breaks = seq(1930, 2020, by = 10)) +
  theme_publication_base()

save_all_formats(p_fig6, "fig_us_specB_dkappa_slope")

# ------------------------------------------------------------------------------
# FIGURE 7: Comparative Capacity Utilization: Center vs Periphery (US & Chile)
# ------------------------------------------------------------------------------
cat("\nGenerating Figure 7: fig_sec5_combined_mu...\n")

df_cl <- read.csv(f_chile, stringsAsFactors = FALSE)
cl_sub <- df_cl[, c("year", "mu_t")]
names(cl_sub)[2] <- "mu_cl"

us_sub <- data.frame(year = df$year, mu_us = df$mu_t_specB / 100)

df7 <- merge(us_sub, cl_sub, by = "year", all = TRUE)
df7 <- df7[df7$year >= 1930 & df7$year <= 2025, ]
df7 <- df7[order(df7$year), ]

p_fig7 <- ggplot(df7, aes(x = year)) +
  annotate("rect", xmin = 1979, xmax = 1985, ymin = -Inf, ymax = Inf, fill = "gray80", alpha = 0.50) +
  annotate("text", x = 1982, y = 1.32, label = "Global Overaccumulation\nCrisis (1979–1985)",
           size = 3.8, fontface = "bold", color = "gray25", lineheight = 0.85) +
  geom_hline(yintercept = 1.00, linetype = "dashed", color = "gray30", linewidth = 0.7) +
  geom_line(aes(y = mu_us, color = "U.S. Nonfinancial Corporate (Base 1973 = 1.00)",
                linetype = "U.S. Nonfinancial Corporate (Base 1973 = 1.00)"),
            linewidth = 1.25, na.rm = TRUE) +
  geom_line(aes(y = mu_cl, color = "Chile Peripheral Economy (Base 1981 = 1.00)",
                linetype = "Chile Peripheral Economy (Base 1981 = 1.00)"),
            linewidth = 1.20, na.rm = TRUE) +
  scale_color_manual(
    name = NULL,
    values = c(
      "U.S. Nonfinancial Corporate (Base 1973 = 1.00)" = "#1B365D",
      "Chile Peripheral Economy (Base 1981 = 1.00)" = "#DC2626"
    )
  ) +
  scale_linetype_manual(
    name = NULL,
    values = c(
      "U.S. Nonfinancial Corporate (Base 1973 = 1.00)" = "solid",
      "Chile Peripheral Economy (Base 1981 = 1.00)" = "dashed"
    )
  ) +
  scale_y_continuous(
    name = expression(paste("Implicit Capacity Utilization (", mu[t], ")")),
    breaks = seq(0.50, 1.30, by = 0.10),
    labels = scales::number_format(accuracy = 0.1)
  ) +
  coord_cartesian(ylim = c(0.45, 1.38), xlim = c(1930, 2025), expand = FALSE) +
  scale_x_continuous(name = "Year", breaks = seq(1930, 2020, by = 10)) +
  theme_publication_base()

save_all_formats(p_fig7, "fig_sec5_combined_mu")

# Save reconstructed datasets for downstream scripts and reproducibility
csv_recon_out <- file.path(repo_root, "output", "US", "PHYSICAL_CAPITAL_IN_OPERATION", "s60_physical_reconstructed_capacity.csv")
write.csv(df[, c("year", "y_t", "k_cap_phys", "k_NRC_phys", "kappa_phys",
                 "s_ME_real", "s_NRC_real",
                 "theta_t_specA", "theta_se_specA", "y_p_specA", "mu_t_specA",
                 "theta_t_specB", "theta_Cand1", "theta_se_specB", "y_p_specB", "mu_t_specB",
                 "C_idx", "p_rel_idx", "dk_ME_dk_NRC_loess", "dkappa_dknrc_loess")],
          csv_recon_out, row.names = FALSE)

# Also update S60_CAPACITY_RECOVERY CSVs so US_S60_publication_figures_overhaul.R stays 100% synchronized
s60_csv_dir <- file.path(repo_root, "output", "US", "S60_CAPACITY_RECOVERY", "csv")
dir.create(s60_csv_dir, recursive = TRUE, showWarnings = FALSE)
write.csv(data.frame(year = df$year, mu_t = df$mu_t_specB), file.path(s60_csv_dir, "us_mu_m244b.csv"), row.names = FALSE)
write.csv(data.frame(
  year = df$year,
  s_ME_real = df$s_ME_real,
  C_idx = df$C_idx,
  mp_kappa_str = df$mp_kappa_str,
  theta_Cand1 = df$theta_Cand1,
  theta_Cand2 = df$theta_t_specB,
  dk_ME_dk_NRC = df$dk_ME_dk_NRC_loess,
  dkappa_dk_NRC = df$dkappa_dknrc_loess,
  theta_SpecA_path = df$theta_t_specA,
  theta_SpecA_baseline = rep(theta_0_A, nrow(df))
), file.path(s60_csv_dir, "s60_specB_aggregate_elasticity.csv"), row.names = FALSE)

# ==============================================================================
# 3. LATEX EMPIRICAL TABLES GENERATION (Strictly Locked to AGENTS.md)
# ==============================================================================
cat("\nGenerating Publication LaTeX Tables from Physical Capital Results CSVs...\n")

df_resA <- read.csv(csv_resA, stringsAsFactors = FALSE)
df_resB <- read.csv(csv_resB, stringsAsFactors = FALSE)
df_cand <- read.csv(csv_cand, stringsAsFactors = FALSE)

fmt_c <- function(val, digits = 2) {
  if (is.null(val) || is.na(val) || length(val) == 0) return("---")
  sprintf(paste0("%.", digits, "f"), as.numeric(val))
}

fmt_se <- function(se, digits = 2) {
  if (is.null(se) || is.na(se) || length(se) == 0) return("")
  sprintf(paste0("(%.", digits, "f)"), as.numeric(se))
}

safe_str <- function(s) {
  if (is.null(s) || is.na(s) || length(s) == 0) return("")
  as.character(s)
}

# --- TABLE 1: SPECIFICATION A SET 2 MAIN (table_specA_set2_nva_main.tex) ---
mA_ids <- c("M1.35a", "M1.35b", "M1.21a", "M1.21b", "M1.25a", "M1.25b", "M1.28a", "M1.28b")
step_row <- c("No", "Yes", "No", "Yes", "No", "Yes", "No", "Yes")

th0_row <- character(8); th0_se_row <- character(8)
th1_row <- character(8); th1_se_row <- character(8)
shin_row <- character(8); adf_row <- character(8)
vw_row   <- character(8); b_row   <- character(8); T_row <- character(8)

for (i in 1:8) {
  r <- df_resA[df_resA$Model_ID == mA_ids[i], ]
  if (nrow(r) > 0) {
    th0_row[i]    <- paste0(fmt_c(r$theta_K[1], 2), safe_str(r$theta_K_stars[1]))
    th0_se_row[i] <- fmt_se(r$theta_K_sd[1], 2)
    th1_row[i]    <- paste0(fmt_c(r$theta_omegaK[1], 2), safe_str(r$theta_omK_stars[1]))
    th1_se_row[i] <- fmt_se(r$theta_omegaK_sd[1], 2)
    shin_row[i]   <- paste0(fmt_c(r$Shin_stat[1], 3), safe_str(r$Shin_stars[1]))
    adf_row[i]    <- paste0(fmt_c(r$ADF_stat[1], 2), safe_str(r$ADF_stars[1]))
    vw_row[i]     <- paste0(fmt_c(r$VW_S05[1], 2), safe_str(r$VW_stars[1]))
    b_row[i]      <- fmt_c(r$b_hat[1], 3)
    T_row[i]      <- as.character(r$T_obs[1])
  }
}

tabA_tex <- paste0(
  "\\begin{table}[h!]\n",
  "\\centering\n",
  "\\caption{Specification A, Set 2: Effective Wage Interaction on Physical Operating Capital (1931--2024)}\n",
  "\\label{tab:specA_set2_nva_main}\n",
  "\\small\n",
  "\\begin{tabular}{p{3.8cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}}\n",
  "\\toprule\n",
  " & \\multicolumn{2}{c}{NFC NVA (Flow $s_P$)} & \\multicolumn{2}{c}{NFC GVA (Stock $1-\\iota$)} & \\multicolumn{2}{c}{NFC NVA (Stock $1-\\iota$)} & \\multicolumn{2}{c}{Clean Corp Tier 1 NVA} \\\\\n",
  "\\cmidrule(lr){2-3} \\cmidrule(lr){4-5} \\cmidrule(lr){6-7} \\cmidrule(lr){8-9}\n",
  " & (1) & (2) & (3) & (4) & (5) & (6) & (7) & (8) \\\\\n",
  "\\midrule\n",
  "$\\hat{\\theta}_0$ (Capital Elasticity) & ", paste(th0_row, collapse = " & "), " \\\\\n",
  " & ", paste(th0_se_row, collapse = " & "), " \\\\\n",
  "$\\hat{\\theta}_1$ (Effective Wage Pressure) & ", paste(th1_row, collapse = " & "), " \\\\\n",
  " & ", paste(th1_se_row, collapse = " & "), " \\\\\n",
  "\\midrule\n",
  "Step Shifts ($D_{T_b}^{\\text{step}}$) & ", paste(step_row, collapse = " & "), " \\\\\n",
  "$C_{\\text{Shin}}$ [$H_0$: coint.] & ", paste(shin_row, collapse = " & "), " \\\\\n",
  "$t_{\\text{ADF}}$ [$H_0$: no coint.] & ", paste(adf_row, collapse = " & "), " \\\\\n",
  "$S_{\\text{Type 2}}$ [Vogelsang--Wagner] & ", paste(vw_row, collapse = " & "), " \\\\\n",
  "Bandwidth ratio $b$ & ", paste(b_row, collapse = " & "), " \\\\\n",
  "Sample Size $T$ & ", paste(T_row, collapse = " & "), " \\\\\n",
  "\\bottomrule\n",
  "\\multicolumn{9}{p{15.2cm}}{\\footnotesize \\textbf{Note:} Dependent variable: $y_t^{\\text{NFC}}$ (log real nonfinancial corporate value added in constant 2017 dollars). Physical Operating Capital ($k^{\\text{phys}}_{\\text{cap},t} = \\ln(K^{G,R}_{\\text{ME},t} + K^{G,R}_{\\text{NRC},t})$) is constructed from gross physical surviving cohorts under maintained Weibull retirement schedules ($L_{\\text{ME}}=14, \\alpha_{\\text{ME}}=1.7; L_{\\text{NRC}}=30, \\alpha_{\\text{NRC}}=1.6$) with pre-1925 steady-state cohort warm-up (Candidate C4-Warmup). Estimated via Cointegrating Multivariate Polynomial Regression (CMPR) IM-OLS \\citep{VogelsangWagner2024}. The interaction term $\\xi^{\\omega}_t = M_{[1,\\mathbf{D},k]}(k_{\\text{cap},t}^{\\text{phys}}(C_t - C_1))$ is Frisch-Waugh-Lovell (FWL) orthogonalized against base capital and regime step shifts so that the secular projection restriction is absorbed into the intercept and step dummies $(\\hat{\\alpha}, \\hat{\\boldsymbol{\\gamma}})$, preserving an untruncated state-dependent transformation elasticity $\\theta_t(C_t)$ across the empirical range of distributive conflict. Columns (1)--(2) weight lagged NFC NVA wage pressure by the productive reinvestment share $s_{P,t-1} = (I_{\\text{ME},t-1} + I_{\\text{NRC},t-1}) / (I_{\\text{ME},t-1} + I_{\\text{NRC},t-1} + I_{\\text{IPP},t-1})$; Columns (3)--(8) weight lagged wage pressure by the productive asset stock share $(1 - \\iota_{t-1})$. Significance: $^*p<0.10$, $^{**}p<0.05$, $^{***}p<0.01$ using specification-matched 100,000-pass Vogelsang fixed-$b$ critical values. Standard errors in parentheses.} \\\\\n",
  "\\end{tabular}\n",
  "\\end{table}\n"
)

for (d in dest_tab_dirs) {
  writeLines(tabA_tex, file.path(d, "table_specA_set2_nva_main.tex"))
}
cat("  ✓ Saved table_specA_set2_nva_main.tex\n")

# --- TABLE 2: SPECIFICATION B SET 2 MAIN (table_specB_set2_nva_main.tex) ---
mB_ids <- c("M2.55a", "M2.55b", "M2.51a", "M2.51b", "M2.45a", "M2.45b", "M2.48a", "M2.48b")

th_NRC_row <- character(8); th_NRC_se_row <- character(8)
th_kp_row  <- character(8); th_kp_se_row  <- character(8)
th_iw_row  <- character(8); th_iw_se_row  <- character(8)
th_ip_row  <- character(8); th_ip_se_row  <- character(8)
shin_B_row <- character(8); adf_B_row     <- character(8)
vw_B_row   <- character(8); b_B_row       <- character(8); T_B_row <- character(8)

for (i in 1:8) {
  r <- df_resB[df_resB$Model_ID == mB_ids[i], ]
  if (nrow(r) > 0) {
    th_NRC_row[i]    <- paste0(fmt_c(r$theta_NRC[1], 2), safe_str(r$theta_NRC_stars[1]))
    th_NRC_se_row[i] <- fmt_se(r$theta_NRC_sd[1], 2)
    th_kp_row[i]     <- paste0(fmt_c(r$theta_kappa[1], 2), safe_str(r$theta_kp_stars[1]))
    th_kp_se_row[i]  <- fmt_se(r$theta_kappa_sd[1], 2)
    th_iw_row[i]     <- paste0(fmt_c(r$theta_inter_w[1], 2), safe_str(r$theta_iw_stars[1]))
    th_iw_se_row[i]  <- fmt_se(r$theta_inter_w_sd[1], 2)
    th_ip_row[i]     <- paste0(fmt_c(r$theta_inter_p[1], 2), safe_str(r$theta_ip_stars[1]))
    th_ip_se_row[i]  <- fmt_se(r$theta_inter_p_sd[1], 2)
    shin_B_row[i]    <- paste0(fmt_c(r$Shin_stat[1], 3), safe_str(r$Shin_stars[1]))
    adf_B_row[i]     <- paste0(fmt_c(r$ADF_stat[1], 2), safe_str(r$ADF_stars[1]))
    vw_B_row[i]      <- paste0(fmt_c(r$VW_S05[1], 2), safe_str(r$VW_stars[1]))
    b_B_row[i]       <- fmt_c(r$b_hat[1], 3)
    T_B_row[i]       <- as.character(r$T_obs[1])
  }
}

tabB_tex <- paste0(
  "\\begin{table}[h!]\n",
  "\\centering\n",
  "\\caption{Specification B, Set 2: Heterogeneous Physical Capital Composition and Effective Wage Interaction (1931--2024)}\n",
  "\\label{tab:specB_set2_nva_main}\n",
  "\\small\n",
  "\\begin{tabular}{p{3.6cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.2cm}}\n",
  "\\toprule\n",
  " & \\multicolumn{2}{c}{NFC NVA (Flow $s_P$)} & \\multicolumn{2}{c}{NFC GVA (Flow $s_P$)} & \\multicolumn{2}{c}{NFC NVA (Stock $1-\\iota$)} & \\multicolumn{2}{c}{Clean Corp Tier 2 NVA} \\\\\n",
  "\\cmidrule(lr){2-3} \\cmidrule(lr){4-5} \\cmidrule(lr){6-7} \\cmidrule(lr){8-9}\n",
  " & (1) & (2) & (3) & (4) & (5) & (6) & (7) & (8) \\\\\n",
  "\\midrule\n",
  "$\\hat{\\theta}_{\\text{NRC}}$ (Structures $k^{\\text{NRC}}$) & ", paste(th_NRC_row, collapse = " & "), " \\\\\n",
  " & ", paste(th_NRC_se_row, collapse = " & "), " \\\\\n",
  "$\\hat{\\theta}_{\\kappa}$ (Mechanization Gap $\\kappa$) & ", paste(th_kp_row, collapse = " & "), " \\\\\n",
  " & ", paste(th_kp_se_row, collapse = " & "), " \\\\\n",
  "$\\hat{\\theta}_{\\omega\\kappa}$ (Wage Interaction) & ", paste(th_iw_row, collapse = " & "), " \\\\\n",
  " & ", paste(th_iw_se_row, collapse = " & "), " \\\\\n",
  "$\\hat{\\theta}_{\\kappa p}$ (Price Interaction) & ", paste(th_ip_row, collapse = " & "), " \\\\\n",
  " & ", paste(th_ip_se_row, collapse = " & "), " \\\\\n",
  "\\midrule\n",
  "Step Shifts ($D_{T_b}^{\\text{step}}$) & ", paste(step_row, collapse = " & "), " \\\\\n",
  "$C_{\\text{Shin}}$ [$H_0$: coint.] & ", paste(shin_B_row, collapse = " & "), " \\\\\n",
  "$t_{\\text{ADF}}$ [$H_0$: no coint.] & ", paste(adf_B_row, collapse = " & "), " \\\\\n",
  "$S_{\\text{Type 2}}$ [Vogelsang--Wagner] & ", paste(vw_B_row, collapse = " & "), " \\\\\n",
  "Bandwidth ratio $b$ & ", paste(b_B_row, collapse = " & "), " \\\\\n",
  "Sample Size $T$ & ", paste(T_B_row, collapse = " & "), " \\\\\n",
  "\\bottomrule\n",
  "\\multicolumn{9}{p{15.0cm}}{\\footnotesize \\textbf{Note:} Dependent variable: $y_t^{\\text{NFC}}$ (log real nonfinancial corporate value added in constant 2017 dollars). Physical Operating Capital regressors ($k^{\\text{NRC}}_{\\text{phys},t}$, $\\kappa^{\\text{phys}}_t = k^{\\text{ME}}_{\\text{phys},t} - k^{\\text{NRC}}_{\\text{phys},t}$) are constructed from gross physical surviving cohorts under maintained Weibull retirement schedules with pre-1925 steady-state warm-up (Candidate C4-Warmup). Relative equipment price $p^{\\kappa}_t = \\ln(P^{\\text{ME}}_t / P^{\\text{NRC}}_t)$ is computed from BEA Fixed Assets implicit price deflators (2017 = 100). Both interaction terms ($\\xi^{\\omega\\kappa}_t, \\xi^{p\\kappa}_t$) are FWL-orthogonalized against $(k^{\\text{NRC}}_{\\text{phys},t}, \\kappa^{\\text{phys}}_t, 1, \\mathbf{D}_t)$ so that the level restriction is placed in the intercept and step dummies $(\\hat{\\alpha}, \\hat{\\boldsymbol{\\gamma}})$ rather than truncating the marginal mechanization elasticity across the range of distributive conflict. Significance: $^*p<0.10$, $^{**}p<0.05$, $^{***}p<0.01$ based on 100,000-pass specification-matched Vogelsang (2024) fixed-$b$ critical values. Standard errors in parentheses.} \\\\\n",
  "\\end{tabular}\n",
  "\\end{table}\n"
)

for (d in dest_tab_dirs) {
  writeLines(tabB_tex, file.path(d, "table_specB_set2_nva_main.tex"))
}
cat("  ✓ Saved table_specB_set2_nva_main.tex\n")

# --- TABLE 3: CANDIDATE READINESS AUDIT TABLE (table_candidate_readiness_audit.tex) ---
cand_rows <- character(nrow(df_cand))
cand_labels <- c(
  "C4\\_WARMUP" = "C4-Warmup (Weibull, 1925 Anchor, Repaired Baseline)",
  "C2\\_WARMUP" = "C2-Warmup (Weibull, Implicit BEA Deflator)",
  "C6\\_WARMUP" = "C6-Warmup (Lognormal Kernel Sensitivity)",
  "C3\\_COHORT\\_GEOMETRIC" = "C3 (Cohort-Geometric Guardian)",
  "C4\\_EARLIEST\\_ANCHOR" = "C4-Raw (Un-Warmed 1925 Anchor)",
  "C2\\_FULL\\_HISTORY" = "C2-Raw (Un-Warmed 1931 Anchor)",
  "C1\\_FULL\\_NET\\_KERNEL" = "C1-Raw (Double-Counted Net/Survival Kernel)"
)

for (i in seq_len(nrow(df_cand))) {
  rc <- df_cand[i, ]
  nm_esc <- gsub("_", "\\\\_", rc$Candidate)
  lbl <- if (nm_esc %in% names(cand_labels)) cand_labels[[nm_esc]] else nm_esc
  non_cont <- if (isTRUE(rc$Non_Contracting_1964)) "Pass" else "Fail (Contracts)"
  verdict  <- if (rc$Candidate == "C1_FULL_NET_KERNEL") {
    "Diagnostic Only"
  } else if (grepl("PASS", rc$Readiness_Verdict)) {
    "\\textbf{Admissible}"
  } else {
    "Rejected"
  }
  cand_rows[i] <- sprintf(
    "%s & %.2f & %.2f & %.2f & %s & %.2f (%.2f) & %.2f & %s \\\\",
    lbl,
    rc$K_NRC_1931 / 1e6,
    rc$K_NRC_1964 / 1e6,
    rc$K_NRC_2024 / 1e6,
    non_cont,
    rc$theta_NRC, rc$theta_NRC_sd,
    rc$ADF_stat,
    verdict
  )
}

tabCand_tex <- paste0(
  "\\begin{table}[h!]\n",
  "\\centering\n",
  "\\caption{Physical Operating Capital Candidate Readiness and Pre-1925 Warm-Up Audit (1931--2024)}\n",
  "\\label{tab:candidate_readiness_audit}\n",
  "\\footnotesize\n",
  "\\begin{tabular}{p{4.3cm}p{1.2cm}p{1.2cm}p{1.2cm}p{1.8cm}p{1.8cm}p{1.1cm}p{1.6cm}}\n",
  "\\toprule\n",
  "Candidate Architecture & $K^{\\text{NRC}}_{1931}$ & $K^{\\text{NRC}}_{1964}$ & $K^{\\text{NRC}}_{2024}$ & Non-Contraction & $\\hat{\\theta}_{\\text{NRC}}$ (SE) & $t_{\\text{ADF}}$ & Gate Verdict \\\\\n",
  "\\midrule\n",
  paste(cand_rows, collapse = "\n"), "\n",
  "\\bottomrule\n",
  "\\multicolumn{8}{p{15.4cm}}{\\footnotesize \\textbf{Note:} Stocks $K^{\\text{NRC}}_t$ reported in trillions of constant 2017 dollars. Un-warmed raw candidates (C4-Raw and C2-Raw) initialize the 1925/1931 structures stock as a single point-mass without a pre-1901 vintage age distribution; as the point-mass retires along the Weibull survival curve ($L_{\\text{NRC}}=30$), physical structures contract artificially from 1931 to 1964 ($23.67\\text{T} \\to 16.53\\text{T}$), inverting $\\hat{\\theta}_{\\text{NRC}}$ to $-5.01$. Populating pre-1901 vintage cohorts via the steady-state warm-up schedule (C4-Warmup, C2-Warmup, C6-Warmup) restores monotonic structures expansion ($1.42\\text{T} \\to 2.09\\text{T} \\to 9.77\\text{T}$) and positive, statistically significant cointegrating elasticities across all survival kernels.} \\\\\n",
  "\\end{tabular}\n",
  "\\end{table}\n"
)

for (d in dest_tab_dirs) {
  writeLines(tabCand_tex, file.path(d, "table_candidate_readiness_audit.tex"))
}
cat("  ✓ Saved table_candidate_readiness_audit.tex\n")

cat("\n========================================================================\n")
cat("Step B.3 Complete: All 7 Figures & 3 LaTeX Tables Generated Successfully!\n")
cat("========================================================================\n")
