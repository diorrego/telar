---
branch:               # the branch reviewed
base: main            # the branch it came from
base_commit:          # git merge-base base branch, when the review started
head:                 # the last code commit reviewed: after fixes, the commit the re-check passed on
status: open          # open | fixed | clean
reviewer:             # who reviewed, and how: a fresh agent session, a review tool and its level; never the session that wrote the code alone
updated: YYYY-MM-DD
---

# Code review: {branch}

Review of `git diff {base}...{branch}`: the whole change against the branch it came from, before the task is called done and before it is merged.

## Findings

| # | Severity | Where | Finding | Outcome |
|---|---|---|---|---|
| 1 | {bug, security, test gap, cleanup} | `{file:line}` | {what is wrong, and the input or state that shows it} | {fixed in `{commit}`; or not a problem, and why} |

## Re-check

{The checks and tests re-run after the fixes, on `head`, and their result.}

## Log

- {YYYY-MM-DD}: {review run, fixes, re-check.}
