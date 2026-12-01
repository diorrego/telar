---
branch: code-review-check
base: main
base_commit: b20b8aa4856e4a26ffb02d744294c6280b808d5f
head: 0221392
status: fixed
reviewer: Claude Code's code-review tool at level medium, a reviewer separate from the session that wrote the code (2026-12-01)
updated: 2026-12-01
---

# Code review: code-review-check

Review of `git diff main...code-review-check`: the check that code reaches `main` only with its code review (`scripts/merge-review-check.sh`, `.githooks/`, `.github/workflows/code-review.yml`), generalized from the first installation's hook (C-0007). Ten findings; nine fixed in `0221392`, one answered.

## Findings

| # | Severity | Where | Finding | Outcome |
|---|---|---|---|---|
| 1 | important | `scripts/merge-review-check.sh` | A record filled in from the template, with its inline comment kept, never matched its branch | Fixed: fields are read up to a space or `#`, as `status` and `head` were |
| 2 | important | `scripts/merge-review-check.sh` | A branch with a slash in its name could never pass: records were listed only one level deep | Fixed: records are found at any depth under `code-reviews/` |
| 3 | important | `.githooks/pre-commit`, README | `merge.ff false` turned every `git pull` on `main` into a merge, which the hook then refused | Fixed: `pull.ff only` is part of the setup and checked with `merge.ff` |
| 4 | important | `.githooks/` | The local check ran the copy of the script the branch being merged brings, so a branch could empty it | Fixed: `.githooks/review-check` runs `main`'s own copy; only the merge that first adds the check runs the working tree's |
| 5 | important | `.githooks/pre-merge-commit` | `git merge origin/feature` was refused: the name kept its remote | Fixed in the script: a remote's prefix is removed from the branch name |
| 6 | important | `scripts/merge-review-check.sh` | A commit git could not find passed the check (empty output) | Fixed: both commits are verified first; the check fails closed |
| 7 | nit | `.githooks/pre-commit` | Code committed straight on `main`, or cherry-picked onto it, was never checked | Fixed: on `main`, a commit with code outside a merge is refused. Code is any file outside `vault/` that is not Markdown, in the hooks and the script alike |
| 8 | nit | `.github/workflows/code-review.yml` | The check compared against the pull request's base as it was when opened | Fixed: it checks out `main`'s current tip and compares against it |
| 9 | nit | `CLAUDE.md` | The rules still said there is no code, and the repository map did not list the new folders | Fixed: the phase states this check is the only code; the map lists it; the session routine says what goes straight to `main` |
| 10 | nit | `vault/decisions/` | Tooling that constrains future work without an ADR | Answered: the check is C-0007's encoding, requested by Diego as a must ("yes, let's move that hook over, it is imperative", 2026-12-01) and recorded in C-0007 (`encoded_in`, log); an ADR would repeat it. A later change to how merges are gated gets an ADR |

## Re-check

On `0221392`, in a throwaway clone with the hooks on: a branch of docs and Markdown passes; a code branch without a review is refused; a reviewed branch passes, with the template's inline comments kept, through a remote (`up/work`), with a slash in its name, and after merging `main` into it; code committed after the review, a branch that empties the script, a hand-finished merge without a review, and code committed straight on `main` are refused; Markdown straight on `main` passes; an unknown commit fails closed; a pull fast-forwards; the workflow's call refuses an unreviewed branch. The workflow itself runs on GitHub only on its first pull request.

## Log

- 2026-12-01: Reviewed (level medium), nine findings fixed and one answered in `0221392`, re-checked in a clone.
