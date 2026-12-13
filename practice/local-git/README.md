# Offline Git collaboration lab

Use Bash, Git 2.28+, Python 3, and a fresh disposable parent directory outside your course checkout. For the release exercise you also need `tar`, `gzip`, and GNU `sha256sum` (use WSL or a Linux environment if unavailable). These exercises have no remote or push steps. A local merge shape is not evidence of a GitHub review, protected-branch check, or published release.

## Lessons 8 and 17: refs and integration shapes

In a new empty disposable directory:

```bash
git init -b main
git config user.name 'Training Contributor'
git config user.email 'training@example.invalid'
printf 'Training app\n' > README.md
git add README.md
git commit -m 'Start training app'
BASE=$(git rev-parse main)
git switch -c topic
printf 'delivery estimate\n' > delivery.txt
git add delivery.txt
git commit -m 'Add delivery estimate'
printf 'returns policy\n' > returns.txt
git add returns.txt
git commit -m 'Add returns policy'
TOPIC=$(git rev-parse topic)
git switch main
printf 'Contact support\n' > support.txt
git add support.txt
git commit -m 'Add support information'
MAIN=$(git rev-parse main)
```

Before integrating, predict which branch records `support.txt`. Confirm using `git ls-tree --name-only main` and `git ls-tree --name-only topic`. Check `git merge-base main topic` against `$BASE`. Each integration starts with the same `main` and `topic` histories:

```bash
git switch -c lab/merge "$MAIN"
git merge --no-ff -m 'Integrate topic with merge commit' topic
git switch -c lab/squash "$MAIN"
git merge --squash topic
git commit -m 'Integrate topic as one commit'
git branch lab/rebase-topic "$TOPIC"
git switch lab/rebase-topic
git rebase main
git switch -c lab/rebase "$MAIN"
git merge --ff-only lab/rebase-topic
```

Record and explain the results:

```bash
git log --all --graph --oneline --decorate
git show -s --format='%h parents=%p' lab/merge lab/squash lab/rebase
git rev-list --count main..lab/merge
git rev-list --count main..lab/squash
git rev-list --count main..lab/rebase
git diff --exit-code lab/merge lab/squash
git diff --exit-code lab/merge lab/rebase
```

Expected: counts are **3, 1, 2**, respectively. The first tip has two parents, with original topic tip as its second parent. The other two tips have one parent; the squash commit's parent is `$MAIN`, and the first replayed commit's parent is `$MAIN`. Only the merge result retains `$TOPIC` as an ancestor. Both diffs should be empty (exit 0): equal snapshots do not mean equal ancestry. `main` and `topic` still point at `$MAIN` and `$TOPIC`. Squash records one integrated change without preserving the original topic commits on the target; rebase plus fast-forward keeps two separate changes with new commit IDs. This is a Git simulation, not a promise that a hosting platform will produce identical object IDs.

## Lessons 21 and 24: private rebase and recovery

Use the [clean rebase transcript](../../modules/05/lessons/21-rebase/resources/01-Private-rebase-demonstration-commands.txt) in a new exercise directory with Git authorship configured. Verify that `main` is unchanged and only the branch's two commit IDs change. For a conflict, run the [seed](../../modules/05/lessons/24-guided-build-conflicts-and-history-editing/resources/01-seed.sh) with `sh` from a different empty parent directory; enter `rebase-lab`. Use the [provided edits](../../modules/05/lessons/24-guided-build-conflicts-and-history-editing/resources/02-Conflict-edits.txt) and work through these checks:

1. `git rebase main` should stop on `app/notice.py`. `git ls-files -u` should show stages 1 (base), 2 (current replay base/main) and 3 (replayed feature). During rebase, do not assume “ours” means your pre-rebase feature.
2. Apply the tentative edit. Run `python3 -m unittest discover -s tests -v`; the basic test should fail (missing exclamation mark). Do not stage it. Run `git rebase --abort`; verify the pre-rebase backup and `HEAD` are equal and the tree is clean.
3. Run `git rebase main` again, apply the final edits, and rerun both tests. Stage the two edited files, run `git diff --cached --check`, then `GIT_EDITOR=true git rebase --continue`. Both tests should pass at the resulting commit. Verify `git rev-parse HEAD^ main` prints matching IDs, `git status --short` is empty and the backup still points at the old feature tip.

## Lessons 33, 36 and 46: tested source and release evidence

In another fresh parent directory, run `bash /path/to/course/practice/local-git/release-lab.sh`. It builds a local simulated release using a small Python/unittest example. There is no GitHub release or live download. Inspect `release-lab/evidence/release-evidence.txt` and the separately copied files under `release-lab/verify/`. Expected: both checksum checks pass; the recorded tested commit, peeled annotated tag, and commit embedded in the tar all match. The annotated tag object's own ID is distinct. The archive contains the two committed source files; it is not a compiled binary.

Try two negative controls, with copies only: append a byte to the copied tar and rerun `(cd release-lab/verify && sha256sum -c SHA256SUMS)` (must fail); then use a fresh fixture and compare the peeled tag with the parent of a new commit made after the tag, and with the new tip. The parent still matches, the new tip does not. A valid checksum authenticates neither the claimed source nor the publisher: it checks bytes against the supplied digest. See the [release audit challenge](../../modules/07/lessons/37-challenge-and-review-tags-and-releases/README.md) for a fixture where the checksum passes for the wrong source.
