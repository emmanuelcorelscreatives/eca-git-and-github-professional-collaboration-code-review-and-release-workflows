# Local synchronization and branch scope · L10, L13, L20

These original lesson cards use local bare repositories named `origin.git` or
`shared.git`. Only use those paths freshly created in your disposable exercise
parent. Verify `git remote -v` in each copy before a transfer. Do not replace a
path with a GitHub URL or run these commands in a real project. No sign-in or
network is required. Names like `origin/main` are local tracking refs.

## L10

Use the L10 setup from an empty parent (substitute `mkdir remote-sync-demo` then
`cd remote-sync-demo` for the `$HOME` commands). After copy B updates the bare
repository, run `git rev-parse origin/main` in A before and after `git fetch
origin`; the cached ref changes only after fetch. A's `main` doesn't move until
integration. After fetch, `git rev-list --left-right --count main...origin/main`
reports `1 1`. A plain push to the **local fixture** is rejected: both histories
must survive. A's merge preserves `local-notes.txt` and `shared-checklist.txt`.
In B, `git pull --ff-only origin main` succeeds because B has no new local
commit. `git log --graph --oneline --all` and exact ref IDs are your evidence.

## L13

Use both attached cards against the disposable `branch-scope-lab`. Record the
unexpected README and observe `origin/feature/export` one commit ahead. Preserve
the original search commit and correct only the README in a new commit. For
export, fast-forward only. Both out-of-scope path diffs should finish empty and
the local branch IDs should agree with the bare repo's branch IDs. Do not reset
or force a ref to make the graph match a worksheet.

## L20

Run the fixture through the last `config merge.conflictStyle` line. Use `git -C
first-copy merge origin/spring-promo`; the prepared merge must stop. Before
fixing anything, inspect `git -C first-copy ls-files -u` and the three `git show
:1:...`, `:2:...`, and `:3:...` index entries from the card. Thresholds are 50
(base), 75 (current), 40 (incoming). In this identification drill no policy is
chosen; `git -C first-copy merge --abort` should restore the exact original tip
and a clean tree. Do not carry a running merge into the L21 rebase lab.
