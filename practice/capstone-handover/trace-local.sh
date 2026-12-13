#!/usr/bin/env bash
# Only for the disposable fixture in the accompanying guide.
set -euo pipefail
export GIT_PAGER=cat
test "$(git branch --show-current)" = main
test -f demo.py && test -f tests/test_state.py
test -z "$(git status --porcelain --untracked-files=all)"
test -z "$(git tag --list 'v1.0.[012]')"
test -z "$(git branch --list recovery/task-search)"
gitdir=$(git rev-parse --absolute-git-dir)
evidence="$gitdir/capstone-evidence"
mkdir "$evidence"
check() { python3 -m unittest discover -s tests -v; }
archive() {
    local tag=$1 commit=$2 path="capstone-$1.tar" digest
    test "$(git cat-file -t "refs/tags/$tag")" = tag
    test "$(git rev-parse "refs/tags/$tag^{commit}")" = "$commit"
    git archive --format=tar --output="$evidence/$path" "$commit"
    (cd "$evidence" && sha256sum "$path" > "$path.sha256" && sha256sum -c "$path.sha256")
    digest=$(sha256sum "$evidence/$path"); digest=${digest%% *}
    printf 'mode=local-simulation\ntag=%s\ntested_commit=%s\ncheck=python3 -m unittest discover -s tests -v\nresult=PASS\nartifact=%s\nsha256=%s\n' \
        "$tag" "$commit" "$path" "$digest" > "$evidence/$tag.txt"
}
check > "$evidence/v1.0.0-tests.txt" 2>&1
test -z "$(git status --porcelain --untracked-files=all)"
good=$(git rev-parse HEAD)
git tag -a v1.0.0 -m 'Local known-good release' "$good"
archive v1.0.0 "$good"
git switch -c recovery/task-search
python3 - <<'PY'
from pathlib import Path
p = Path('tasks.py')
s = p.read_text()
assert s.count('.casefold()') == 2
p.write_text(s.replace('.casefold()', ''))
PY
git add tasks.py
git commit -m 'Simulate a case-sensitive search regression'
bad=$(git rev-parse HEAD)
python3 -c 'from tasks import find_tasks; assert find_tasks(["Pay rent"], "rent") == ["Pay rent"]' > "$evidence/v1.0.1-weak.txt" 2>&1
printf 'PASS: lowercase-only smoke check\n' >> "$evidence/v1.0.1-weak.txt"
git tag -a v1.0.1 -m 'Simulated bad source; weak check only' "$bad"
if check > "$evidence/v1.0.1-failures.txt" 2>&1; then
    echo 'STOP: the full suite should detect the regression' >&2; exit 1
fi
grep -q '^FAIL: test_case_insensitive' "$evidence/v1.0.1-failures.txt"
cat > tests/test_recovery.py <<'PY'
from unittest import TestCase
from tasks import search_state


class RecoveryTests(TestCase):
    def test_uppercase_partial_title(self):
        self.assertEqual(search_state(['Buy milk', 'Book train', 'Read book'], 'TRAIN'),
                         {'visible': ['Book train'], 'message': ''})
PY
if check > "$evidence/recovery-test-failure.txt" 2>&1; then
    echo 'STOP: the new test should fail before reverting' >&2; exit 1
fi
grep -q '^FAIL: test_uppercase_partial_title' "$evidence/recovery-test-failure.txt"
git add tests/test_recovery.py
git commit -m 'Capture the uppercase search incident'
git revert --no-edit "$bad"
check > "$evidence/v1.0.2-tests.txt" 2>&1
test -z "$(git status --porcelain --untracked-files=all)"
fixed=$(git rev-parse HEAD)
git tag -a v1.0.2 -m 'Local corrective release' "$fixed"
archive v1.0.2 "$fixed"
test "$(git rev-parse 'v1.0.0^{commit}')" = "$good"
test "$(git rev-parse 'v1.0.1^{commit}')" = "$bad"
git merge-base --is-ancestor "$bad" "$fixed"
printf 'mode=local-simulation\nknown_good=%s\nbad=%s\ncorrected=%s\ncorrection=revert\n' "$good" "$bad" "$fixed" > "$evidence/recovery.txt"
printf 'Local release and recovery evidence: %s\n' "$evidence"
