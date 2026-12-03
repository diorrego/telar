---
id: F-0004
status: fixed
severity: medium
area: vault
found: 2026-12-02
found_in: f895425
fixed_by: the commit that adds this note
updated: 2026-12-02
---

# F-0004: A choice left to a person had no answer for silence

## Actual

In an installation, an accepted decision changed its first version the same day: instead of one option imposed on everyone, the person using the product chooses between two, and the decision quoted the human's reason for preferring the second. It did not say what applies when the person does not answer. The starting configuration and the code kept the first version's option as their default, and the agent asked the question in the setting's own words, among several others. A person who did not answer got the option the human had rejected, and the human found it in a real run.

## Expected

A decision that leaves a choice to someone also says what applies when they do not choose; when it changes an earlier version, the defaults that version left in templates, settings and code change in the same work.

## Change

The decision template's "Decision" section asks for both: the choice when nobody answers, and the defaults an earlier version left behind.

## Reproduction

1. At `f895425`, write an ADR from `vault/templates/decision.md` that lets a user pick between two options: nothing in the template asks what happens when they do not pick.

## Evidence

Found in the first installation on 2026-12-02, logged there as a correction by the human.

## Log

- 2026-12-02: Logged and fixed.
