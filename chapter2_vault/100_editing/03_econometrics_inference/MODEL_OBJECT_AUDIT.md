---
type: editing_note
status: active
depends_on:
  []
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-03
updated_by: EDITING_CENTER_VAULT_DEPLOYMENT_2026_11_03
layer: editing
role: working_note
stage: documentation
tags:
  - chapter2/editing
---

# Model-object audit

The 34 D12 model objects retain coefficients, standard errors and p-values but not the same complete design/covariance payload required for repaired contrasts. Older M2.11b and M2.44b objects retain more of the fitting payload. This difference governs what can be audited without re-estimation.

Historical p-values are retained as historical results. They are not newly validated stochastic inference.
