---
release:              # the release audited: a version or a name
source_commit:        # the commit audited
skill_commit: c1c8a8c # Cloudflare's security-audit skill, at a commit Telar has read (Telar ADR 0012)
profile: standard     # quick | standard | deep
scope: full           # full, or "diff since {commit}" for a release that changes a trust boundary
sandbox: none         # none (source only), or the sandbox the run used
run_folder:           # where the run's files are, outside the repository
status: open          # open | passed | incomplete
updated: YYYY-MM-DD
---

# Security audit: {release}

A full audit with Cloudflare's `security-audit` skill before {release} reaches production (Telar ADR 0012). It passes when every `confirmed` finding is fixed with a regression test, or accepted by the owner with a reason (never a `critical` or `high` one), and every `needs_validation` item is resolved or accepted with its validation plan. One run is partial; more runs add to it.

## Findings

| # | Verdict | Severity | Where | Finding | Outcome |
|---|---|---|---|---|---|
| 1 | {confirmed, needs_validation} | {critical, high, medium, low, informational; none for needs_validation} | `{file:line}` | {the boundary it crosses and the result; while unfixed, no reproduction} | {fixed in `{commit}`, test `{name}`; or accepted by {owner} on {YYYY-MM-DD}: {reason}; or, for needs_validation, how it was resolved or the plan accepted} |

Rejected candidates stay in the run's `findings.json`, not here.

## Coverage

{The run's own coverage statement: profile, scope, what is out of scope or deferred, and whether the run is complete or incomplete and why.}

## Log

- {YYYY-MM-DD}: {run, fixes, the owner's decisions.}
