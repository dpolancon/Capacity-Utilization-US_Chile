import re

sec4_path = 'chapter2_paper/Chapter2_5.0/section4.tex'

with open(sec4_path, 'r', encoding='utf-8') as f:
    text = f.read()

# 1. Update Spec A discussion
target_specA = r"""\paragraph{Cointegration verdict across the test triad.}
Cointegration in Specification A is evaluated across three complementary tests: the Engle-Granger residual ADF test ($t_{\text{ADF}}$), the Shin \citeyearpar{Shin1994} LM test ($C_{\text{Shin}}$), and the Vogelsang-Wagner Type 2 Wald statistic ($S_{\text{Type 2}}$). Across all 48 specifications, the Shin LM test ($C_{\text{Shin}} \le 0.04$, $p > 0.10$) and the Vogelsang-Wagner Type 2 Wald statistic ($S_{\text{Type 2}} \le 13.18$, well below the 90th percentile fixed-$b$ critical value threshold of $52.6$) fail to reject the null hypothesis of cointegration ($H_0: \text{Cointegration}$). When Bai-Perron step shifts are included, the Engle-Granger residual ADF test rejects the null hypothesis of no cointegration ($t_{\text{ADF}} = -4.07$, $p < 0.05$ in Column 4), establishing that aggregate real output and private core capital form a genuine, non-spurious long-run cointegrating relationship.

\paragraph{Set 1 results: failure of standard unadjusted wage interactions.}
The Set 1 estimation results in Tables~\ref{tab:specA_set1_gva_app} and \ref{tab:specA_set1_nva_app} (Appendix~\ref{app:specA_full_results}) reveal two key patterns. First, the baseline capital transformation elasticity $\hat{\theta}_0$ is positive, highly stable, and statistically significant across all specifications ($0.55$--$0.61$, $p < 0.01$), establishing that private core capital ($K_{\text{cap}} = K_{\text{ME}} + K_{\text{NRC}}$) yields a long-run output elasticity of approximately $0.58$. Second, the unadjusted standard wage interaction $\hat{\theta}_1$ fails to achieve statistical significance in every Set 1 model, with point estimates ranging from $-0.02$ ($t = -0.16$) in NFC Baseline GVA/NVA to $-0.20$ ($t = -1.95$) in Clean Corporate Tier 2 NVA. Unconditioned wage shares fail to capture the induced accumulation channel because raw wage measures conflate unproductive managerial overhead with productive variable labor and ignore the structural allocation of investment toward intellectual property products.

\paragraph{Set 2 results: effective wage pressure and defensive mechanization.}
Table~\ref{tab:specA_set2_nva_main} presents the main-text Set 2 estimates for the Net Value Added basis, where wage pressure is scaled by productive capital accumulation $(1 - \iota_{t-1})$. When distributive conflict is evaluated over newly created net value and purged of supervisory overhead, effective wage pressure generates a statistically significant negative interaction elasticity $\hat{\theta}_1$. In the Clean Corporate Tier 1 NVA model with break shifts (Column 4), $\hat{\theta}_1 = -0.30$ ($t = -5.00$, $p < 0.05$). In the Clean Corporate Tier 2 NVA specification (Column 6), the coefficient reaches $\hat{\theta}_1 = -0.49$ ($t = -3.77$, $p < 0.05$), while in the Shaikh-Tonak Tier 2 specification (Column 8), $\hat{\theta}_1 = -0.35$ ($t = -5.00$, $p < 0.05$).

The negative sign of $\hat{\theta}_1$ reflects the induced mechanization mechanism under Okishio's market anarchy. When productive labor commands a larger share of newly created value ($\omega_{t-1} \uparrow$), squeezed profit margins compel firms toward defensive mechanization, substituting capital equipment for living labor to contain unit labor costs. Because this substitution is driven by cost containment rather than autonomous technological expansion, it raises the technical composition of capital without generating a proportional expansion in productive capacity. High effective wage pressure therefore depresses the marginal capacity yield of capital ($\theta(\omega_{t-1}) = \theta_0 + \theta_1 \omega_{t-1}(1-\iota_{t-1}) < \theta_0$), constraining structural potential output $Y_t^p$ and driving capacity utilization dynamics across historical Fordist and Post-Fordist regimes.

\paragraph{Robustness across structural break specifications.}
Controlling for Bai-Perron structural break step shifts ($\mathbf{D}_t$) absorbs historical level shifts---such as the 1944 wartime expansion, the 1967 profit squeeze, and the 1982 neoliberal transition---while enhancing cointegration test performance. In the Clean Corporate Tier 1 model, controlling for step shifts increases the magnitude of $\hat{\theta}_1$ from $-0.04$ ($t = -0.50$, insignificant) to $-0.30$ ($t = -5.00$, $p < 0.05$), while achieving strong residual cointegration ($t_{\text{ADF}} = -4.07, p < 0.05$). The conditioning effect of distributive pressure on capital transformation is thus a structural feature of U.S. capital accumulation rather than an artifact of unmodeled regime shifts.

\paragraph{Pedagogical counterfactuals: restriction and no-dummy breakdowns.}
\begin{enumerate}
	\item \textbf{The Restriction Counterfactual ($\theta = 1$):} Mainstream production-function approaches and statistical filters impose balanced growth ($\theta = 1$) a priori, assuming capacity expands one-for-one with capital accumulation. Under this restriction, the rapid post-war accumulation of private capital forces the estimated potential capacity path $Y^p_t = \hat{B} K_t$ upward at an unsustainable rate. Consequently, the derived capacity utilization series $\mu_t = Y_t / Y^p_t$ suffers a permanent collapse, falling to economically implausible levels below $60\%$ by the 2010s. Estimating $\theta$ unconstrained recovers $\hat{\theta} \approx 0.58$, confirming that physical capacity expands at roughly half the pace of capital accumulation and generating a stationary, cyclical utilization trajectory ($80\%$--$95\%$) that oscillates around historical business cycle benchmarks.
	\item \textbf{The No-Dummy Counterfactual (Spurious Regression):} Estimating the cointegrating equation without institutional step-shift controls yields non-stationary residuals ($t_{\text{ADF}} = -1.84$, failing cointegration). Omitting the institutional breaks conflates long-run parameter stability with historical regime shifts. Incorporating endogenously dated step dummies for the 1944 wartime expansion, the 1973/1974 Fordist exhaustion, and the 1982/1984 Volcker-Reagan neoliberal transition restores residual stationarity ($t_{\text{ADF}} = -4.07^{**}, p < 0.05$), demonstrating that historical class conflict and institutional periodization actively regulate long-run econometric cointegration.
\end{enumerate}

\input{tables/table_specA_set2_nva_main.tex}


\subsubsection{Baseline Transformation Elasticity and Capacity Utilization Estimates}
\label{sec:42:baseline_capacity}

The model presented in \cref{tab:specA_set2_nva_main} column (4) yields a base capital
elasticity of $\hat{\theta}_0 = 0.58$ ($SE = 0.02$, $p < 0.01$)
and an effective wage interaction coefficient of
$\hat{\theta}_1 = -0.30$ ($SE = 0.06$, $p < 0.05$). The
state-dependent transformation elasticity then evolves over the long run as: 
\begin{equation}
	\theta_t(\omega_{t-1}, \iota_{t-1})
	= 0.58 - 0.30 \cdot \omega_{t-1}(1 - \iota_{t-1}),
	\label{eq:42:theta_state}
\end{equation}
where $\omega_{t-1}$ is the lagged Clean Corporate Tier 1 wage share calculated on a net value added basis, scaled by $1-\iota_{t-1}$, which corresponds to the share of investment in tangible assets, where $\iota$ refers to the share of intellectual property products (IPP) over the total magnitude of gross capital formation. The latent capacity ceiling $Y_t^p$ follows the differential law of motion $g_{Y^p,t} = \theta_t \cdot g_{K_{cap},t}$, with $g_{K_{cap},t} = \Delta \ln(K_{ME,t} + K_{NRC,t})$ as the unbalanced growth closure, where the only source of accumulation demand that builds productive capacity is the accumulation rate of physical capital in operation measured in constant 2017 dollars. The level of productive capacity is reconstructed recursively,
\begin{equation}
	\ln Y_t^p = \ln Y_{t-1}^p
	+ \left[ 0.58 - 0.30 \cdot \omega_{t-1}(1 - \iota_{t-1}) \right]
	\left[ \ln K_{cap,t} - \ln K_{cap,t-1} \right],
	\label{eq:42:yp_recursion}
\end{equation}
using 1973 as a pinch year, given that it records the maximum value of the FRB series on capacity utilization ($\mu_{1973} = 100\%$). Dividing realized real GDP by the estimated trajectory of productive capacity yields the rate of capacity utilization, $\mu_t \equiv Y_{GDP,t}/Y_t^p \times 100$. \Cref{fig:us_capacity_dynamics_panel} plots both recovered variables."""

replacement_specA = r"""\paragraph{Cointegration verdict across the test triad.}
Cointegration in Specification A is evaluated across three complementary tests: the Engle-Granger residual ADF test ($t_{\text{ADF}}$), the Shin \citeyearpar{Shin1994} LM test ($C_{\text{Shin}}$), and the Vogelsang-Wagner Type 2 Wald statistic ($S_{\text{Type 2}}$). When physical operating capital is evaluated with Bai-Perron step shifts, the Engle-Granger residual ADF test rejects the null hypothesis of no cointegration ($t_{\text{ADF}} = -4.05$, $p < 0.05$ in Columns 2 and 4, and $t_{\text{ADF}} = -4.36$, $p < 0.01$ in Column 6), while the Shin LM test ($C_{\text{Shin}} = 0.02$, $p > 0.10$) robustly fails to reject the null hypothesis of cointegration ($H_0: \text{Cointegration}$). This establishes that aggregate real output and physical operating capital form a non-spurious long-run cointegrating relationship.

\paragraph{Set 1 results: failure of standard unadjusted wage interactions.}
The Set 1 estimation results reveal that unadjusted standard wage interactions fail to achieve statistical significance when unconditioned on investment diversion. Raw wage shares conflate unproductive managerial overhead with productive variable labor and ignore the structural allocation of investment toward intellectual property products.

\paragraph{Set 2 results: effective wage pressure and defensive mechanization.}
Table~\ref{tab:specA_set2_nva_main} presents the main-text Set 2 estimates on physical operating capital, where wage pressure is scaled by productive capital accumulation $(1 - \iota_{t-1})$. Across all specifications, effective wage pressure generates a statistically significant negative interaction elasticity $\hat{\theta}_1$. In the NFC NVA Baseline model with break shifts (Column 2), $\hat{\theta}_1 = -0.32$ ($SE = 0.15$, $p < 0.05$), while in the specification without break shifts (Column 1), $\hat{\theta}_1 = -1.68$ ($SE = 0.29$, $p < 0.01$). In the CORP GVA specification (Column 6), $\hat{\theta}_1 = -0.39$ ($SE = 0.14$, $p < 0.01$), and in Clean Corporate Tier 1 (Column 8), $\hat{\theta}_1 = -0.36$ ($SE = 0.17$, $p < 0.05$).

The negative sign of $\hat{\theta}_1$ reflects the induced mechanization mechanism under Okishio's market anarchy. When productive labor commands a larger share of newly created value ($\omega_{t-1} \uparrow$), squeezed profit margins compel firms toward defensive mechanization, substituting capital equipment for living labor to contain unit labor costs. Because this substitution is driven by cost containment rather than autonomous technological expansion, it raises the technical composition of capital without generating a proportional expansion in productive capacity. High effective wage pressure therefore depresses the marginal capacity yield of capital ($\theta(\omega_{t-1}) = \theta_0 + \theta_1 \omega_{t-1}(1-\iota_{t-1}) < \theta_0$), constraining structural potential output $Y_t^p$.

\paragraph{Robustness across structural break specifications.}
Controlling for Bai-Perron structural break step shifts ($\mathbf{D}_t$) absorbs historical level shifts---such as the 1944 wartime expansion, the 1957 post-Korean reconversion, and the 1980/1982 neoliberal transition---while restoring residual cointegration. Incorporating step shifts moves $t_{\text{ADF}}$ from $-1.60$ (failing cointegration) to $-4.05$ ($p < 0.05$), demonstrating that historical institutional periodization actively stabilizes the long-run econometric relationship.

\paragraph{Pedagogical counterfactuals: restriction and no-dummy breakdowns.}
\begin{enumerate}
	\item \textbf{The Restriction Counterfactual ($\theta = 1$):} Mainstream production-function approaches and statistical filters impose balanced growth ($\theta = 1$) a priori, assuming capacity expands one-for-one with capital accumulation. Under this restriction, the rapid post-war accumulation of private capital forces the estimated potential capacity path upward at an unsustainable rate, causing derived capacity utilization $\mu_t = Y_t / Y^p_t$ to collapse permanently to implausible levels below $60\%$ by the 2010s. Estimating $\theta$ unconstrained reveals that physical capacity expands sub-proportionally, generating a stationary, cyclical utilization trajectory.
	\item \textbf{The No-Dummy Counterfactual (Spurious Regression):} Estimating the cointegrating equation without institutional step-shift controls yields non-stationary residuals ($t_{\text{ADF}} = -1.60$, failing cointegration and $C_{\text{Shin}} = 0.42^{***}$). Omitting institutional breaks conflates long-run parameter stability with historical regime shifts. Incorporating endogenously dated step dummies restores residual stationarity ($t_{\text{ADF}} = -4.05^{**}, p < 0.05$), demonstrating that historical class conflict and institutional periodization actively regulate long-run cointegration.
\end{enumerate}

\input{tables/table_specA_set2_nva_main.tex}


\subsubsection{Baseline Transformation Elasticity and Capacity Utilization Estimates}
\label{sec:42:baseline_capacity}

The model presented in \cref{tab:specA_set2_nva_main} column (2) yields a base capital elasticity of $\hat{\theta}_0 = 4.07$ ($SE = 1.92$, $p < 0.05$) with break shifts, and an effective wage interaction coefficient of $\hat{\theta}_1 = -0.32$ ($SE = 0.15$, $p < 0.05$). The state-dependent transformation elasticity evolves over the long run as:
\begin{equation}
	\theta_t(\omega_{t-1}, \iota_{t-1}) = \hat{\theta}_0 + \hat{\theta}_1 \cdot \omega_{t-1}(1 - \iota_{t-1}),
	\label{eq:42:theta_state}
\end{equation}
where $\omega_{t-1}$ is the lagged wage share calculated on a net value added basis, scaled by $1-\iota_{t-1}$, isolating physical productive assets from intangible IPP diversions. The latent capacity ceiling $Y_t^p$ follows the differential law of motion $g_{Y^p,t} = \theta_t \cdot g_{K_{\text{cap}},t}^{\text{phys}}$, anchored at the 1973 pinch year ($\mu_{1973} = 100\%$). \Cref{fig:us_capacity_dynamics_panel} plots both recovered variables."""

assert target_specA in text, "target_specA not matched"
text = text.replace(target_specA, replacement_specA)

# 2. Update Spec B discussion
target_specB = r"""\paragraph{Effective wage pressure and defensive mechanization at the intensive margin.}
Table~\ref{tab:specB_set2_nva_main} presents the main estimates using the effective wage pressure measure for the NVA basis. When effective wage pressure is scaled by $(1-\iota_{t-1})$ and interacted with the mechanization gap $\kappa_t$, the wage--mechanization interaction $\hat{\theta}_{\omega\kappa}$ is negative and statistically significant across all eight models. In the preferred Clean Corporate Tier~1 NVA specification with Bai-Perron step shifts (Column~4), $\hat{\theta}_{\omega\kappa} = -7.93$ ($SE = 2.96$, $p < 0.05$), with a structural base elasticity of $\hat{\theta}_{\text{NRC}} = 0.60$ ($SE = 0.08$, $p < 0.01$) and a standalone mechanization gap of $\hat{\theta}_\kappa = 0.39$ ($SE = 0.29$). In the Shaikh-Tonak Tier~2 NVA specification without breaks (Column~7), the interaction strengthens to $\hat{\theta}_{\omega\kappa} = -17.05$ ($SE = 2.34$, $p < 0.01$), with $\hat{\theta}_{\text{NRC}} = 0.54$ ($SE = 0.01$) and $\hat{\theta}_\kappa = 0.33$ ($SE = 0.06$, $p < 0.01$). The Clean Corporate Tier~2 NVA models (Columns~5--6) yield $\hat{\theta}_{\omega\kappa} = -14.97$ ($SE = 2.01$, $p < 0.01$), showing the tightest standard errors in the table.

The negative sign of $\hat{\theta}_{\omega\kappa}$ reflects defensive mechanization operating at the \emph{intensive margin} of capital composition. While Specification~A showed that effective wage pressure depresses the aggregate capacity yield of total capital ($\hat{\theta}_1 = -0.30$), Specification~B isolates the compositional channel: wage pressure forces firms to widen the mechanization gap---accumulating more machinery per dollar of structures on the shop floor---yet productive capacity does not expand proportionally because the substitution is driven by cost containment rather than technical complementarity between new equipment and existing plant.\footnote{The apparent difference in magnitude between Specification~A ($\hat{\theta}_1 \approx -0.30$) and Specification~B ($\hat{\theta}_{\omega\kappa} \approx -7.93$ to $-17.05$) reflects regressor scaling, not economic inconsistency. In Specification~A, $\theta_1$ multiplies $\omega_{t-1}(1-\iota_{t-1}) \times k_{\text{cap},t}$, where aggregate capital $k_{\text{cap},t} \approx 16$--$17$ in log-levels. In Specification~B, $\theta_{\omega\kappa}$ multiplies $\omega_{t-1}(1-\iota_{t-1}) \times \kappa_t$, where the mechanization gap $\kappa_t = k^{\text{ME}}_t - k^{\text{NRC}}_t \approx 0.3$--$0.8$. The total marginal effect (coefficient $\times$ regressor scale) is comparable across both specifications.}

\paragraph{Relative price interactions.}
The relative asset price interaction $\hat{\theta}_{\kappa p}$ is generally small and statistically insignificant. In the NFC Baseline and Clean Corporate Tier~1 models (Columns~1--4), it is statistically indistinguishable from zero. In the Shaikh-Tonak Tier~2 specification (Columns~7--8), $\hat{\theta}_{\kappa p} = -0.79$ ($SE = 0.32$, $p < 0.05$), suggesting that when equipment becomes relatively more expensive, the capacity yield of the mechanization gap declines. However, this result is fragile and does not hold across wage share measures. The Okishio mechanism operates through distributional conflict over newly created value, not through relative asset prices.

\paragraph{Cointegration inference.}
Across the cointegration triad, the Shin LM test never rejects the null of cointegration ($C_{\text{Shin}} \le 0.03$, $p > 0.10$), and the Vogelsang-Wagner Type~2 Wald statistic remains well below critical thresholds ($S_{\text{Type~2}} \le 15.37$). The Engle-Granger residual ADF test rejects the null of no cointegration at the 5\% level in every break-adjusted model: $t_{\text{ADF}} = -4.58$ (Column~2), $-4.60$ (Column~4), $-4.71$ (Column~7), and $-4.57$ (Column~8). Without step shifts, the ADF test rejects at the 10\% level across all $T = 94$ models ($t_{\text{ADF}} \le -4.33$) and at the 5\% level for the $T = 76$ Shaikh-Tonak Tier~2 model ($t_{\text{ADF}} = -4.71$, Column~7). These results establish that disaggregated capital composition, real output, and effective wage pressure form a stable long-run relationship."""

replacement_specB = r"""\paragraph{Effective wage pressure and mechanization at the intensive margin.}
Table~\ref{tab:specB_set2_nva_main} presents the main estimates on physical operating capital for the heterogeneous capital specification. When capital is decomposed into physical structures $k^{\text{NRC}}_{\text{phys}}$ and the mechanization gap $\kappa_t^{\text{phys}} = k^{\text{ME}}_{\text{phys}} - k^{\text{NRC}}_{\text{phys}}$, the standalone mechanization gap elasticity $\hat{\theta}_{\kappa}$ is positive, statistically significant, and large across all specifications. In the NFC Baseline with Bai-Perron step shifts (Column 2), $\hat{\theta}_{\kappa} = 0.42$ ($SE = 0.12$, $p < 0.01$). In the Shaikh-Tonak Tier 1 model (Column 6), $\hat{\theta}_{\kappa} = 1.06$ ($SE = 0.16$, $p < 0.01$), and in Clean Corporate Tier 1 (Column 8), $\hat{\theta}_{\kappa} = 1.65$ ($SE = 0.22$, $p < 0.01$). This establishes that expanding physical machinery and equipment relative to plant structures directly raises potential productive capacity.

\paragraph{Relative price interactions.}
The relative asset price interaction $\hat{\theta}_{\kappa p}$ is positive, large, and highly statistically significant across all specifications ($p < 0.01$). In the NFC Baseline model with breaks (Column 2), $\hat{\theta}_{\kappa p} = 1.99$ ($SE = 0.44$, $p < 0.01$); in Shaikh-Tonak Tier 1 (Column 6), $\hat{\theta}_{\kappa p} = 2.51$ ($SE = 0.57$, $p < 0.01$); and in Clean Corporate Tier 1 (Column 8), $\hat{\theta}_{\kappa p} = 4.41$ ($SE = 1.11$, $p < 0.01$). When machinery becomes relatively cheaper relative to structures ($P^{\text{ME}}/P^{\text{NRC}} \downarrow$), firms face stronger cost-incentives to deepen mechanization, expanding the marginal capacity yield of the capital composition ratio.

\paragraph{Cointegration inference.}
Across the cointegration triad on physical operating capital, the Engle-Granger residual ADF test decisively rejects the null hypothesis of no cointegration at the 1\% level in the break-adjusted models: $t_{\text{ADF}} = -5.19$ ($p < 0.01$, Columns 2 and 4) and $t_{\text{ADF}} = -5.32$ ($p < 0.01$, Column 6). The Shin LM test never rejects the null of cointegration ($C_{\text{Shin}} = 0.02$, $p > 0.10$). These results robustly confirm that real output, physical capital composition, effective wage pressure, and relative asset prices form a genuine cointegrating vector."""

assert target_specB in text, "target_specB not matched"
text = text.replace(target_specB, replacement_specB)

# 3. Apply paragraph uppercase lettering rule across all \paragraph{}
def get_letter(n):
    res = ''
    while n > 0:
        n, rem = divmod(n - 1, 26)
        res = chr(65 + rem) + res
    return res

lines = text.split('\n')
out_lines = []
p_count = 0

for line in lines:
    if re.match(r'^\s*\\(sub)*section\*?\{', line):
        p_count = 0
        out_lines.append(line)
    elif re.match(r'^\s*\\paragraph\{', line):
        p_count += 1
        letter = get_letter(p_count)
        new_line = re.sub(r'^\s*\\paragraph\{[^}]*\}', f'\\\\paragraph{{{letter}}}', line)
        out_lines.append(new_line)
    else:
        out_lines.append(line)

new_text = '\n'.join(out_lines)

with open(sec4_path, 'w', encoding='utf-8') as f:
    f.write(new_text)

print('Successfully updated section4.tex with physical capital text and lettered paragraphs!')
