---
type: editing_protocol
status: active
depends_on:
  []
stage_scope: all_stages
country: US_CL
last_updated: 2026-11-03
updated_by: EDITING_CENTER_VAULT_DEPLOYMENT_2026_11_03
layer: editing
role: migration_protocol
stage: documentation
tags:
  - chapter2/editing
  - chapter2/provenance
---

# Editing_Center import protocol

Editing_Center imports are additive and provenance-first. Each source file receives a source path, SHA-256, size, project, disposition and canonical vault payload. Exact duplicate contents are stored once and every observed path remains in the manifest.

Raw Markdown and R payloads use `.txt` suffixes so their exact bytes can be preserved without presenting them as active vault notes or executable repository code. Active wrapper notes carry compliant frontmatter and explicit authority status.
