# Decisions

Architecture decision records. One file per decision, numbered, never renumbered or deleted. Rules in [`../CLAUDE.md`](../CLAUDE.md), section "Decisions". Template: [`../templates/decision.md`](../templates/decision.md).

| ADR | Title | Status |
|---|---|---|
| [0001](0001-separate-repository.md) | Telar is its own repository, nested in the research folder | accepted (partly superseded by 0009) |
| [0002](0002-english-everywhere.md) | English everywhere in the repository | accepted |
| [0003](0003-vault-and-core.md) | Two parts: `vault/` and `core/` | accepted |
| [0004](0004-claude-md-canonical-agents-md-symlink.md) | `CLAUDE.md` is canonical; `AGENTS.md` is a symlink | accepted |
| [0005](0005-documentation-before-code.md) | Documentation before code | accepted |
| [0006](0006-workshop-before-factory.md) | Workshop before factory: three stages | proposed |
| [0007](0007-license-apache-2.md) | License: Apache-2.0 | accepted |
| [0008](0008-telar-is-a-method-and-framework.md) | Telar is a method and framework; woku first; core defined by a project | accepted; decision 2 superseded by 0010 |
| [0009](0009-research-evidence-in-the-vault.md) | Research evidence lives in the vault, translated | accepted |
| [0010](0010-first-installation-is-a-new-project.md) | The first installation is a new project, wondeya; woku waits | accepted |
| [0011](0011-review-pages-before-decisions.md) | Every decision is shown on a visual review page before it is approved | accepted |
| [0012](0012-security-audit-before-production.md) | A new product passes Cloudflare's security audit before it reaches production | accepted ([review page](../reviews/2026-12-03-security-audit-before-production.html)) |
