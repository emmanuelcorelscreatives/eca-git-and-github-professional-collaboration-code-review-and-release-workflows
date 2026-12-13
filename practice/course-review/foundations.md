# Foundations and focused changes · L2–7, L9, L11–12

Use a new empty disposable directory for each subsection. Before each shell
command block, confirm that your terminal is in that lab, not your course checkout.

## L2–3: setup a clean indexed file and local authorship

```bash
mkdir training-index
cd training-index
git init -b main
git config --local user.name 'Training Contributor'
git config --local user.email 'training@example.invalid'
mkdir src
printf 'export function message() {\n  return "Ready";\n}\n' > src/message.js
git add src/message.js
git commit -m 'Add original ready message'
git status --short
```

Use L2's edit/stage/edit/commit sequence. In your record keep the literal two
status columns, including blanks. Compare `git show HEAD:src/message.js` to the
current file: only the current file contains `mode`. Check the author with
`git log -1 --format='%an <%ae>'` and the setting's origin with
`git config --show-origin --get user.email`. This exercises local authorship only.
Hosted identity requires approved access; a commit email does not authenticate.

## L4–7: history, ignore and foundations

- L4: run the two-commit starter; compare `git show HEAD` with
  `git diff HEAD^ HEAD -- shipping.py`. Test both the 20 and 50 boundaries with
  `python3 -B -m unittest discover -v`; expected two passes at the new revision.
- L5: start with a clean scratch repository with no existing `build/` contents. The
  updated card appends its rule without overwriting existing ignore rules. Confirm the tracked generated file remains tracked until
  `git rm --cached` and survives in the working tree. The fictional value remains
  in history after deletion; do not use a real secret.
- L6: follow its starter card as numbered steps, not as a single prose paste.
  Verify `No tasks yet.` and two tests before the initial commit. Record
  `git ls-tree -r --name-only HEAD` and confirm the listed four files.
- L7: start from that exact clean baseline in a disposable copy. The staged
  proposal initially has two paths, but the final commit changes only README.
  `git diff -- README.md` still shows the separate draft. Never clean the repo to
  get a green status; the remaining draft is your success condition.

## L9: JavaScript atomic commit

Start another empty scratch repo, initialize `main` and local identity as above,
commit a short README, then create `src/` and `test/` and copy the L9 fixture
with exact filenames. Run the supplied `node --test` command (three tests, zero
failures). `git diff --cached --name-only` must list only the two `.cjs` paths.
After commit, the meeting note must still be untracked.

## L11: stash vs linked worktree

From a fresh parent, initialize a repo named `collab-app` on `main`, set local
identity, and commit `src/search.js` with `export const emptyState = "No results";`.
`git switch -c feature/empty-state`, change the text to `No matching tasks`,
then create an untracked `notes/empty-state.txt` containing `Check the new copy.`
Follow the L11 stash card:
`--include-untracked` must retain both paths. Confirm the stash entry is gone
*only after* successful pop. Then follow the worktree block; original branch
still has both edits, hotfix has neither. Remove the hotfix worktree without force
only when clean. Preserve named stashes if pop conflicts; inspect before recovery.

## L12: independent changes on shared baseline

Create `cart-lab` with `main`; add the four starter files exactly as given in L12
and a `.gitignore` containing `__pycache__/`. First verify three base tests.
Commit this baseline, then create each feature branch **from main**, not from the
other branch. Add each new test before the code change. The cart check observes
175 instead of 400; the delivery check observes `Delivery in 1 days` instead of
`Delivery in 1 day`. Each corrected branch runs four passing tests and its
`git diff --name-only main...HEAD` contains exactly its implementation and test.
No publication is needed to verify isolation. If continuing from L6, keep that
repository; the separate cart fixture is the saved L12 implementation example.
