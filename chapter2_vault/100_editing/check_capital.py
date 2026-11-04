import pandas as pd
df = pd.read_csv('output/US/PHYSICAL_CAPITAL_IN_OPERATION/us_physical_capital_panel_c4.csv')
for yr in [1931, 1940, 1950, 1960, 1970, 1980, 1990, 2000, 2010, 2020, 2024]:
    r = df[df['year'] == yr]
    if len(r) > 0:
        row = r.iloc[0]
        print(f"{yr}: y={row['y_t']:.2f} | ln_ME={row['k_ME_phys']:.2f} | ln_NRC={row['k_NRC_phys']:.2f} | ln_Cap={row['k_cap_phys']:.2f} | kappa={row['kappa_phys']:.2f}")
