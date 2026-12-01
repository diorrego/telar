#!/bin/sh
# Is a branch that lands on main covered by a code review? (C-0007)
#
#   scripts/merge-review-check.sh COMMIT BRANCH [TARGET]
#
# COMMIT is the branch's tip and TARGET the commit it lands on (HEAD when not given). Code is every file outside
# vault/ that is not Markdown; a branch whose own commits change no code needs no code review. Otherwise its review
# record is read from COMMIT: any vault/projects/<project>/<vN>/code-reviews/*.md whose `branch:` is BRANCH
# (vault/templates/code-review.md). Its status must be fixed or clean, its head an ancestor of COMMIT, and the
# branch's own commits after that head may change no code (a merge of the target into the branch counts only for
# what it resolved by hand). Exit 0 when covered; 1, with what to do, when not. Run by .githooks/ and
# .github/workflows/code-review.yml.
set -u
commit=$1
branch=$2
target=${3:-HEAD}
# A branch merged as origin/feature is the branch feature.
for remote in $(git remote); do branch=${branch#"$remote"/}; done
# Fail closed: a commit git cannot find is never "covered".
git rev-parse -q --verify "$commit^{commit}" >/dev/null && git rev-parse -q --verify "$target^{commit}" >/dev/null || {
  echo "Merge refused: git cannot find $commit or $target." >&2
  exit 1
}
# Code changed by the branch's own commits that are in neither the target nor any commit given.
code_since() {
  git rev-list "$commit" --not "$target" "$@" | while read -r c; do
    git show --cc --format= --name-only "$c"
  done | grep -v -e '^vault/' -e '\.md$' -e '^$'
}
[ -z "$(code_since)" ] && exit 0
field() { printf '%s\n' "$text" | sed -n "s/^$1: *\([^ #]*\).*/\1/p" | head -n 1; }
for record in $(git ls-tree -r --name-only "$commit" -- vault/projects | grep '/code-reviews/.*\.md$'); do
  text=$(git show "$commit:$record")
  [ "$(field branch)" = "$branch" ] || continue
  status=$(field status)
  head=$(field head)
  [ "$status" = "fixed" ] || [ "$status" = "clean" ] || continue
  [ -n "$head" ] && git cat-file -e "$head^{commit}" 2>/dev/null || continue
  git merge-base --is-ancestor "$head" "$commit" || continue
  [ -z "$(code_since "$head")" ] && exit 0
done
cat >&2 <<MSG
Merge refused: '$branch' has no code review covering its last code commit.
Review the whole diff against its base (git diff <base>...$branch) with a reviewer that did not write it, fix or
answer every finding, re-run the checks, and record it in vault/projects/<project>/<vN>/code-reviews/
(vault/templates/code-review.md) with branch: $branch, status fixed or clean, and head set to the last code
commit reviewed.
MSG
exit 1
