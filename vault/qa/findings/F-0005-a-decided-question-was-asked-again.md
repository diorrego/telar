---
id: F-0005
status: open
severity: medium
area: docs
found: 2026-12-03
found_in: 7dd196c
fixed_by:
updated: 2026-12-03
---

# F-0005: A question the plan already answered was asked back, and a phase stalled

## Actual

[C-0005](../corrections/C-0005-product-proposed-through-its-risks.md) taught agents to restate a product question in the owner's words and confirm it before proposing options. In the first installation, the owner asked whether a recurring behavior the active plan already fixed was too much. The agent answered with a question back and four readings of the owner's words, though the plan, an accepted decision and the working precedent already answered it. The phase's main item had not started; the owner asked why the phase was not advancing. The installation logged it as a correction and encoded it as a rule.

## Expected

A question the plan or an accepted decision already answers is answered from it, with the evidence, and the work goes on. Restating and confirming is for a new product decision, which is what C-0005 was about.

## Change

Wherever Telar states C-0005's rule (the diagnosis template and the catalog's scope statement proposed in [core-definition v2](../../projects/core-definition/v2/PLAN.md)), add that it applies to new product decisions only, and that a decided question is answered from its source.

## Reproduction

1. A plan fixes a behavior and its limits, and the owner accepted them.
2. The owner asks, in a few words, whether that behavior is too much.
3. The agent restates the question and offers readings instead of answering from the plan.

## Evidence

The installation's private correction ledger, entry of 2026-12-03 (not cited by path, Telar ADR 0010).

## Log

- 2026-12-03: Logged.
