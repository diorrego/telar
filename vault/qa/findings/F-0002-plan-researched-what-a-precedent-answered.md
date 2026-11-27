---
id: F-0002
status: fixed
severity: high
area: vault
found: 2026-11-26
found_in: 0818b78
fixed_by: the diagnosis template's "Working precedent" section (2026-11-26)
updated: 2026-11-26
---

# F-0002: A plan researched what a working precedent already answered

## Actual

In an installation, a plan's research phase was built around interviews with future users about what the product should do. A working precedent was already in the evidence: a person who had done the same job with an agent, a folder of rules and scripts, and a good result. The diagnosis listed it as evidence but never asked what it already answered, so the plan treated it as background. The human rejected the phase: build from the precedent, generalize it, stop researching what it shows.

## Expected

When someone already does what a project proposes, the diagnosis names that precedent, reads it in full, and the plan starts from it; research covers only what the precedent does not answer (principle "evidence over opinion"; the "read the evidence yourself" rule).

## Change

The diagnosis template gets a "Working precedent" section before "Question": who already does it and with what, read in full, what the plan takes as it is, and that research covers only the rest. "None found" needs where it was looked for.

## Reproduction

1. Write a diagnosis whose evidence inventory includes a source that already does the job.
2. Phrase the unknowns as questions for people.
3. The plan answers them with interviews instead of with the source.

## Evidence

A correction logged in the installation's private ledger on 2026-11-26.

## Log

- 2026-11-26: Logged and fixed: section added to `vault/templates/diagnosis.md`. Verified when the next diagnosis is written with it.
