# Private cleanup and safe recovery · L22–23, L38–43

Use only fresh disposable repositories. Keep branches or logs that prove the
starting state. Run tests with `python3 -B` if the fixture has no cache ignore.

- **L22:** use its three-commit starter and plan. Expected clean-up order is
  `Document status summary output`, then `Add status summary and tests`. The
  new two-commit branch has the same tree as its backup; the backup has three
  original commits. `git diff --exit-code backup/status-summary-before-cleanup
  HEAD` exits zero. Run the test with `python3 -B -m unittest discover -s tests`
  and then verify clean status. Do not rely on a previously created cache being
  ignored in this bare starter.
- **L23:** in the seed fixture, first conflict/abort then verify that private-edit
  and backup point to the same ID. Only then try the intentional reset in this
  fixture, with no uncommitted work. Compare the inspected pre-reset reflog ID
  with the backup and rescue both under named refs. Do not assume a fixed reflog
  slot outside the exact exercise.
- **L38:** when others use a commit (even if nobody has reviewed it yet), prefer
  a new revert or targeted corrective commit. For a genuinely private WIP with
  a clean working tree, create a backup, inspect `git show HEAD`, and decide what
  index/worktree state you want: `git reset --soft HEAD^` moves the name but
  keeps indexed contents. For the lesson’s private-draft case,
  `git reset --mixed HEAD^` instead keeps `mode=review` in the working file
  but makes it unstaged. Compare `git diff` with `git diff --cached`. A hard reset would also discard tracked local work;
  it is not the remedy for a shared release. Inspect before choosing.
- **L39–40:** run cherry-pick and bisect from their own fixtures. A picked patch
  has a new ID; `git cherry` shows a minus when the destination has an equivalent
  patch. Abort the intentional conflict. For bisect use the reported first-bad
  ID, not the last checked-out `HEAD`; then `git bisect reset`.
- **L41:** use only the fictional L5 value. Expected order: notify and contain,
  replace/invalidate at the issuer, investigate use and copies, coordinate any
  repository cleanup, then close out. A deletion commit does not contain a
  real leaked secret; its earlier history is still reachable. No simulated
  rotation should be recorded as an actual issuer action.
- **L42:** run the starter and `python3 -B -m unittest discover -s tests -v`.
  The exact $50 check fails at the seeded main tip, the $49/$75 cases pass.
  Use `git log --oneline -- app/shipping.py` to inspect the regression, branch
  from main, then revert only the threshold change. The documentation commit
  remains in history and the suite passes all three. No publication is needed.
- **L43:** the original setup script uses only a freshly created local bare
  `recovery-origin.git`; verify the path before its transfers. Follow the tabs
  check against the incomplete recovery. Plain and spaces-only tests pass; tabs
  fail before `.strip()` and all three pass after. A new branch/commit leaves the
  earlier origin/main untouched; do not say the correction was published unless
  you actually transferred it within the exercise, and label that as local.
