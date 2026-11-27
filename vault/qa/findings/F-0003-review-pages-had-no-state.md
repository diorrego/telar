---
id: F-0003
status: fixed
severity: medium
area: vault
found: 2026-11-27
found_in: b0911c0
fixed_by: the commit that adds this note
updated: 2026-11-27
---

# F-0003: Review pages had no state

## Actual

ADR 0011 made every decision come with a review page, saved in `vault/reviews/` and published as an Artifact, with its path recorded in the plan log or the ADR. Nothing recorded whether a page was still waiting, answered or rejected. In an installation, the human asked for "the artifact" and the agent, after its context was summarized, listed the account's pages and gave the one open page together with two the human had rejected and one already decided.

## Expected

The agent can tell which pages wait for the human without reading a long plan log, and gives only those.

## Change

`vault/reviews/README.md` lists every page with its state (`open`, `decided`, `rejected`, `outdated`); the review template's "State" bullet and `vault/CLAUDE.md` say to keep it and to give only `open` pages. The installation that found this also added a local check that fails on a page missing from its index; Telar has no check runner yet, so here it is a rule and an index.

## Reproduction

1. At `b0911c0`, ask an agent for "the review page" in a repository with three answered pages and one open one: nothing in `vault/reviews/` says which is open.

## Evidence

Found in the first installation on 2026-11-27, logged there as a correction by the human.

## Log

- 2026-11-27: Logged and fixed. Telar's own index lists its one page as `decided`.
