# CLAUDE.md, Telar

Instructions for coding agents working in this repository. `AGENTS.md` is a symlink to this file, so harnesses that read either one get the same rules. Edit `CLAUDE.md` only. Human onboarding is in `README.md`.

## What Telar is

Telar is a method, and the open framework that implements it, with which an agent-assisted software workshop models its own rules. Wondeya, a new product started from zero, is the first and, for now, only installation; woku is paused. Telar is built by serving its installation and keeps abstracting what is generic. An installation's internal details never enter this public repository; about wondeya, this repository says only that it is a new product started from zero ([ADR 0008](vault/decisions/0008-telar-is-a-method-and-framework.md), [ADR 0010](vault/decisions/0010-first-installation-is-a-new-project.md)).

`vault/foundations/vision.md` and `vault/foundations/principles.md` are the product definition. Read them before proposing anything.

## Current phase: documentation only

The only code is the workshop's own check that a merge into `main` carries its code review (`scripts/`, `.githooks/`, `.github/`; [C-0007](vault/qa/corrections/C-0007-task-done-without-a-code-review.md)). There is **no framework code** in this repository, and none is written until a plan in `vault/projects/` has `status: active` and its current phase calls for code ([ADR 0005](vault/decisions/0005-documentation-before-code.md)). Until then the work is research synthesis, decisions, diagnoses and plans. The current project is [`core-definition`](vault/projects/core-definition/v2/PLAN.md). If a task seems to need code or structure in `core/`, write or update the plan instead and stop there.

## Repository map

| Path | What it is | Rules |
|---|---|---|
| `vault/` | The workshop notebook: foundations, decisions, evidence, projects, QA, templates, views | `vault/CLAUDE.md` |
| `vault/evidence/` | The research conversations and documents, translated. Read the relevant ones before proposing anything | `vault/CLAUDE.md`, "Evidence" |
| `vault/projects/` | One folder per initiative, each iteration self-contained in `v1/`, `v2/`... | `vault/projects/CLAUDE.md` |
| `vault/qa/` | Findings (defects), corrections (times a human had to push back on an agent), exploratory sessions | `vault/qa/CLAUDE.md` |
| `vault/reviews/` | Review pages: the visual pages Diego reads before he decides | `vault/CLAUDE.md`, "Review pages" |
| `core/` | The framework every installation shares. Not defined yet: only its instructions and a placeholder | `core/CLAUDE.md` |
| `scripts/`, `.githooks/`, `.github/workflows/` | The check that a branch lands on `main` only with its code review: the script, the local hooks that run it, and the same check on GitHub pull requests | README, "After cloning" |

Read a folder's `CLAUDE.md` before working in it.

## Hard rules

- **English only.** Every file, note, ID, commit message and branch name. Diego may talk to you in Spanish; what lands in the repository is English. The one exception: review pages in `vault/reviews/` are in the language the user indicates ([ADR 0011](vault/decisions/0011-review-pages-before-decisions.md)).
- **No em dashes.** Use commas, colons, parentheses or periods.
- **Plain names.** Folders, files and components are named by what they hold, not by metaphor. When Diego proposes a name, use it unless there is a concrete problem with it, and state the problem ([C-0001](vault/qa/corrections/C-0001-metaphorical-folder-name.md)).
- **Plans are born `proposed`.** Nothing in a plan is implemented until Diego explicitly says go for that plan. Answering an open question is not a go. See `vault/projects/CLAUDE.md`.
- **The research is read-only input.** The folder that contains this repository (`../`) is a separate research repository. Reference its sources by public URL; never copy transcripts here and never edit files there.
- **Decisions are recorded.** A choice that constrains future work (structure, naming, tooling, scope) gets an ADR in `vault/decisions/`. Never silently reverse an accepted ADR: write a new one that supersedes it.
- **Document as you go.** Plans, logs and indexes are updated in the same commit as the change they describe, not after.
- **Public repository.** No secrets, credentials, personal data, or internal details of other companies' systems.
- **Mirror rule.** A folder that needs its own rules gets a `CLAUDE.md` and, next to it, a relative symlink created with `ln -s CLAUDE.md AGENTS.md`. Never create `AGENTS.md` as a regular file ([ADR 0004](vault/decisions/0004-claude-md-canonical-agents-md-symlink.md)).

## Dogfooding: Telar is built the way it says software should be built

- **Log corrections.** When Diego corrects you (rejects an output, redirects an approach, repeats an instruction, or finds that something you called done is not), log it in `vault/qa/corrections/` before the session ends, following `vault/qa/CLAUDE.md`. Corrections are the raw material of Telar.
- **Read the evidence yourself.** Research, diagnoses and plans are written from sources the session read itself, in logical parts announced to Diego up front. Do not delegate reading or research to subagents: a subagent's summary does not count as read in an evidence inventory ([C-0003](vault/qa/corrections/C-0003-research-delegated-to-subagents.md)).
- **Encode low.** When proposing how to prevent a mistake, prefer the lowest layer of the trust pyramid: architecture, then a deterministic check, then verification, then a skill, and a prose rule only as a last resort (principle 4 in `vault/foundations/principles.md`).
- **Show decisions on a review page.** Before asking Diego to decide (accept ADRs, say go to a plan, answer open decisions) or to review research, a diagnosis, a design or a model, build a visual review page following `vault/templates/review.md`. In Claude Code, publish it as an Artifact and give him the link; in Codex, OpenCode or another harness, give him the path of the HTML file. Either way, save it in `vault/reviews/` and record its path where the decision is recorded ([ADR 0011](vault/decisions/0011-review-pages-before-decisions.md), [C-0006](vault/qa/corrections/C-0006-decisions-asked-without-a-visual-page.md)).
- **Review code against its base before it is done.** Before a task is called done, and before its branch is merged, its whole diff against the branch it came from (`git diff <base>...<branch>`) is reviewed by a reviewer that did not write it: a fresh agent session or a review tool. Every finding is fixed or answered with a reason, the checks are re-run, and the review is recorded from `vault/templates/code-review.md` in the iteration folder (`code-reviews/<branch>.md`). A merge without that record is refused: locally by `.githooks/`, which run `scripts/merge-review-check.sh`, and on GitHub by the `code-review` check (`.github/workflows/code-review.yml`). The hooks run only on a commit or a merge they see: never move `main` with `--ff-only`, a rebase, a reset, a cherry-pick, a revert or `git am` ([C-0007](vault/qa/corrections/C-0007-task-done-without-a-code-review.md)).
- **Summarize for the owner.** Before closing a substantial piece of work, give Diego a summary he can judge in a minute: what changed, why, what evidence shows it works, what is still open.

## Session routine

1. `git pull` at the start. In a new clone, first the three `git config` lines of README, "After cloning".
2. Read `vault/views/board.md` (or use the grep commands at its top) to see what is proposed, active and open.
3. Before touching a project, read its latest `vN/PLAN.md`.
4. When a change is complete, commit with an English message in the imperative mood and push. Changes to `vault/` and other Markdown go straight to `main`. Code goes through a branch, its code review and a merge (a pull request on GitHub); the hooks refuse it on `main` otherwise.
