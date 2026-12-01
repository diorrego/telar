---
id: C-0007
status: encoded
date: 2026-11-29
by: diego
harness: claude-code
model: claude-opus-5-5
occurrences: 1
encoded_as: rule
encoded_in: root CLAUDE.md ("Review code against its base"); vault/projects/CLAUDE.md (stage 5, reportable states); vault/templates/code-review.md; scripts/merge-review-check.sh, .githooks/, .github/workflows/code-review.yml
updated: 2026-12-01
---

# C-0007: Tasks were called done without a code review against their base branch

## What the agent did

In the first installation, the agent built a phase on a branch, verified it with tests and end-to-end runs, showed it on a review page, and merged it into `main` with the owner's OK. Nobody reviewed the code itself: the whole change against the branch it came from was never read by a reviewer other than the session that wrote it, and nothing in Telar asked for that.

## The correction

Diego, 2026-11-29 (translated): "Does Telar require you to do a code review when you finish a task (against the branch the task came from) and fix the problems? If not, it must be repaired, since it is a must."

## Why the workshop allowed it

Telar's stages went from implementation to local verification, the owner's review page and release. The baseline's review items (B-2, required review; B-8, a verifier separate from the builder) assumed a hosted forge, and with none, nothing took their place. Tests and end-to-end runs check behavior, not the code a reviewer would question: error paths, security, what the tests miss.

## Encoding

- Rule, in the root `CLAUDE.md`: before a task is called done, and before its branch is merged, its whole diff against the branch it came from is reviewed by a reviewer that did not write it (a fresh agent session or a review tool); every finding is fixed or answered with a reason, the checks are re-run, and the review is recorded from `vault/templates/code-review.md` in the iteration folder.
- Stage 5 in `vault/projects/CLAUDE.md` ("Code review") and the reportable state "reviewed" after "implemented".
- Check: code (any file outside `vault/` that is not Markdown) reaches `main` only through a merge whose branch has a review record with status `fixed` or `clean` covering its last code commit. `scripts/merge-review-check.sh` reads the record from the branch's commit and fails closed. `.githooks/` runs `main`'s own copy of it on a merge and on a merge finished by hand after a conflict, and refuses squash merges, code committed straight on `main`, and a clone where merges may fast-forward or pulls may merge. `.github/workflows/code-review.yml` runs `main`'s copy on every pull request, since a merge on GitHub runs no local hook.

## Log

- 2026-11-29: Logged (occurrence 1) and encoded. The first installation adds the merge hook and reviews its open branch before finishing it.
- 2026-12-01: The check moves into Telar itself, generalized from the first installation's hook: local hooks plus a GitHub check, so a pull request merged on GitHub is covered too. Diego (translated): "yes, let's move that hook over, it is imperative." Tested in a clone: a docs-only branch passes; a code branch without a review, code committed after the review, and a hand-finished merge without a review are refused; a reviewed branch passes, also after merging `main` into it.
