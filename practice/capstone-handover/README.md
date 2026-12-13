# Lessons 44–49: offline task-search capstone and handover

This path connects the lesson 44 ordered task fixture to the lesson 45 Python
search, then to a locally checked tag/archive, recovery, and a fresh-contributor
check. It is a **simulation**, not proof of GitHub access, reviews, required
checks, release publication, or downloaded assets. The lesson 44 browser input
field is outside this terminal model; use the [browser companion](browser/README.md) separately. The lesson 47 checkout fixture remains
its own separate exercise. This path applies that lesson's revert decision to a
task-search regression. Python replaces the `npm test` example in lesson 46
because this fixture is the Python app from lesson 45.

Use Bash, Git 2.28+, Python 3.10+, GNU sha256sum and tar. Use a new disposable
parent beside (not inside) the course checkout. Set `COURSE` to the absolute path
to your local checkout and keep the same shell. The lab uses only local files.
Run the blocks one at a time: the intentionally failing test is explicitly
handled in its block. Do not continue after an unexpected result.

## 44–45: plan, review, and revise

Write two local change records before starting. `LOCAL-1` is title matching:
case/outer spaces independent, returns a list in original order, no mutation.
`LOCAL-2` is the view state: `book` shows Book train then Read book; whitespace
shows all tasks; `xyz` shows `No matching tasks`; no saved tasks means `No tasks
yet`. These are simulated issue references, not issue URLs.

```bash
LAB="$COURSE/practice/capstone-handover"
mkdir task-search
cp -R "$LAB/starter/." task-search/
cd task-search
git init -b main
git config user.name 'Training Contributor'
git config user.email 'training@example.invalid'
git add .
git commit -m 'Start task-search example'
BASE=$(git rev-parse HEAD)
python3 -m unittest discover -s tests -v
git switch -c feature/task-search
# Introduce the reviewer-requested test before implementing the correction.
cat >> tests/test_tasks.py <<'PY'

    def test_surrounding_spaces(self):
        self.assertEqual(find_tasks(["Pay rent", "Call team"], "  RENT "), ["Pay rent"])
PY
if python3 -m unittest discover -s tests -v; then
    echo 'STOP: expected a failing whitespace test' >&2; exit 1
fi
git add tests/test_tasks.py
git commit -m 'LOCAL-1: capture whitespace review concern'
RED=$(git rev-parse HEAD)
```

Expected: two initial tests pass. The new test fails with `[]` instead of
`['Pay rent']`. Save the actual command and output in your practice record.
Before looking at the solution, implement trimming, then the view state, and
check the issue criteria. To verify against the supplied solution in the same
fixture, apply the reviewed reference files and run the following:

```bash
cp -R "$LAB/solution/." .
python3 -m unittest discover -s tests -v
git diff --check
git add tasks.py tests demo.py README.md
git commit -m 'LOCAL-1 and LOCAL-2: trim query and test display states'
REVIEWED=$(git rev-parse HEAD)
git switch main
git merge --no-ff -m 'Integrate locally reviewed task search' feature/task-search
MERGED=$(git rev-parse HEAD)
```

Expected: nine tests pass and merge parents are `$BASE` and `$REVIEWED`. Write
“simulated review”; note the specific concern, `$RED`, `$REVIEWED`, and `$MERGED`.
Nine tests cover trim/case, order, retained inputs, no-match and empty-list state.
The terminal one-shot demo prints JSON and exits; there is no server to start or
stop, no local address, and no install step.

## 46–47: release trace and corrective history

Use `bash "$LAB/trace-local.sh"` **from the root of the clean merged disposable
`task-search` repository**. Read it before running: it creates annotated tags,
uses a separate local evidence directory inside `.git`, and adds **three** commits
on the throwaway `recovery/task-search` branch. It refuses a non-`main`, dirty,
or previously tagged fixture. It does not mutate a hosted ref or overwrite a
previous result. Do not run in an existing project.

Expected trace: tests pass at `v1.0.0`; a deliberately weak check passes before
`v1.0.1` is tagged with a case-sensitive regression. The full suite detects it.
A new test for an uppercase query still fails on the bad source. A new revert
commit then passes all ten tests; both existing tags stay put. `v1.0.2` points to
the passing corrective commit. The evidence directory contains two source
archives (good and corrected), their checksums, and observed test logs. It does
not claim a trusted build or separate reviewer approval. The bad tag is a
simulated pointer only, not a distributed asset.

## 48–49: hand over to a new contributor

Use [the handover record guide](HANDOVER.md) to write local decision/release/
recovery notes with actual IDs and logs. Then run `bash "$LAB/new-contributor.sh"`
from the **same repository root**. It exports refs and objects into a local Git
bundle, initializes a fresh working copy from that file (no configured remote),
checks tags, copies evidence, verifies archive hashes/embedded IDs, and executes
the passing checks and CLI demo. It refuses to overwrite the review directory.
The resulting `new-contributor/observed.txt` below `.git/capstone-evidence/` is
local evidence, not a hosted review or live download. See the guide for the
contributor's reporting and unresolved hosted access/check steps.
