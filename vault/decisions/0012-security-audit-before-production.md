---
id: ADR-0012
status: accepted
date: 2026-12-03
decided_by: proposed by claude from Diego's request of 2026-12-03; accepted by diego on 2026-12-03 ("ok telar 0012")
superseded_by:
---

# ADR-0012: A new product passes Cloudflare's security audit before it reaches production

Review page: [2026-12-03-security-audit-before-production.html](../reviews/2026-12-03-security-audit-before-production.html) (Artifact https://claude.ai/artifact/CewHvwRJ4B31oUowuvPVfo).

## Context

Diego, 2026-12-03 (translated from Spanish): "I would like Telar to come with this skill, https://github.com/cloudflare/security-audit-skill; even though it is for new products, they are new products that go to production."

Telar's first installation is a new product started from zero ([ADR 0010](0010-first-installation-is-a-new-project.md)). Telar already has security defaults for the workshop itself (N-37 in the [core-definition diagnosis](../projects/core-definition/v1/DIAGNOSIS.md); R26 and R27 in [research](../foundations/research.md)), and a code review of every branch against its base ([C-0007](../qa/corrections/C-0007-task-done-without-a-code-review.md)). Nothing checks the product as a whole for vulnerabilities before people use it: the code review reads one diff for correctness; it does not map the product's trust boundaries or hunt attack classes across it.

Cloudflare's skill, read in full at commit `c1c8a8c` on 2026-12-03 (`README.md`, `SKILL.md`; the validators checked for what they touch):

- **Two modes.** Guidance mode, the default, answers security questions and focused reviews and writes no files. Full audit mode runs only when asked for an audit, a pen test or report files.
- **Six phases.** Reconnaissance (architecture and a coverage ledger), hunting by isolated agents per coverage unit, validation of every candidate by a fresh agent that tries to disprove it, `findings.json` checked against a schema, independent re-verification of the final records, and the reports (`REPORT.md`, `FINDINGS-DETAIL.md`, `NEEDS-VALIDATION.md`).
- **Three verdicts.** `confirmed` (a complete source trace and an observed result, with a severity), `needs_validation` (one exact unresolved fact, no severity), `rejected`.
- **Requirements.** An agent with parallel subagents; Node.js for two validators, which use only Node's `fs`, `path` and `util`, with no network, no processes and no writes; an OS-enforced sandbox (no network, an allowlisted environment, writes only to scratch, resource limits) to run the product's code. Without the sandbox it runs nothing and keeps those leads as `needs_validation`.
- **Where it writes.** A run folder outside the repository by default (`~/security-audit-skill/<repo>/run-<N>`). Runs are additive: a later run reads the earlier ledgers and targets the gaps. Profiles `quick`, `standard` and `deep`; a scoped run can audit the diff between two commits; a `budget` caps the number of agents.

Cloudflare's post on the skill ([Build your own vulnerability harness](https://blog.cloudflare.com/build-your-own-vulnerability-harness), 2026-06-18) says it seeded their fleet-wide harness, that one run finds about half of the bugs that repeated runs find, skewed toward the simpler ones, and advises starting with the skill in the development environment (R30).

## Decision

1. **The skill.** Telar's method includes Cloudflare's `security-audit` skill, at a commit Telar has read: `c1c8a8c`. Telar does not copy it. An installation installs that commit into its agent's skills. Moving to a newer commit means reading its diff (prompts and validators) first and recording the new commit here.
2. **While building: guidance.** The skill is available in every session. Security questions and focused reviews use its guidance mode, which writes no files.
3. **Before production: a full audit.** Production is the first release to people other than those who build the product, or with their data. Before it, the repository at the release commit passes a full audit with the `standard` profile. After that, a release that changes a trust boundary (a new entry surface, permission, kind of personal data, or way to authenticate) passes a scoped run on the diff since the last audited commit; other releases do not. What applies when nobody chooses: one `standard` run.
4. **What passes.** Every `confirmed` finding is fixed, with a regression test, or accepted by the owner in writing with a reason; a `critical` or `high` finding is only fixed, never accepted. Every `needs_validation` item is resolved or accepted by the owner with its validation plan.
5. **The record.** The audit is recorded in the iteration's `security-audits/<release>.md`, from a template like the code review's: the skill's commit, the profile, the scope, the audited commit, the run folder, and each finding's outcome. The run's files stay outside the repository. While a finding is unfixed, the record names it without its reproduction.
6. **Running the product's code.** By default the audit reads source only, and leads that need execution stay `needs_validation`. An installation that provides the sandbox the skill describes records it in the audit.
7. **Independent agents are the point.** The audit's agents are a verification by agents that did not write the code, like the code review. [C-0003](../qa/corrections/C-0003-research-delegated-to-subagents.md), which keeps research and planning firsthand, does not apply to it.

## Consequences

- A new product reaches its first users with a recorded audit. The first installation adds the audit to its plan before its first release to people outside the team that builds it.
- A run launches many agents (reconnaissance, hunters per coverage unit, critics, one or two verifiers per candidate) and spends the installation's plan or budget; `budget` caps it.
- One run is partial; the record says so. More runs are the owner's choice, and each one adds to the last.
- Enforcement starts as a verification step on the release (layer 3). When an installation has a release path (B-10), a check refuses a release without a record covering its commit (layer 2), as `scripts/merge-review-check.sh` does for merges.
- On acceptance, in the same work: [`templates/security-audit.md`](../templates/security-audit.md); a candidate row for `core-definition`'s catalog (phase 2, N-45), as a Telar mechanism with project values (the profile, what counts as a trust-boundary change); the glossary entry "Security audit" loses its "proposed". Done on 2026-12-03.
- The machine that runs the audit needs Node.js.

## Alternatives considered

- **Copy the skill into Telar.** It would ship inside Telar, but it is code before the core is defined ([ADR 0005](0005-documentation-before-code.md)), and Telar would carry a copy that falls behind Cloudflare's.
- **Install the latest version at each audit.** Picks up improvements, but runs prompts and code nobody in the workshop read (R26).
- **Audit every merge.** Most merges change no trust boundary, the code review already reads each diff, and a full run costs many agents.
- **A checklist instead (OWASP style).** A checklist deviation is not a vulnerability (the skill's first anti-pattern); the skill hunts real boundary failures and has each one disproved or confirmed by another agent.
- **Cloudflare's full harness.** Built for a fleet of repositories, with a database and cross-repository tracing; Cloudflare itself advises starting with the skill.
