# Course practice map: choose the right starting repository

The lessons use different small repositories to show specific behavior. Do not
paste the JavaScript snippets into the Python Task List app or assume that every
example shares a dependency tree. Keep successful work; start each fixture in a
new directory. The examples below complement the original lesson resources.

**Tools:** Git 2.43+, Bash, Python 3.10+, Node 22+ and npm 10+ for Node fixtures;
GNU tar and sha256sum for release labs. Local Git identity is sufficient below.
Hosted exercises additionally require an authorized training repository, real
roles and, where relevant, configured checks. Never use production repositories
or credentials. Record unavailable steps as unrun; never invent hosted approval.

See [review status and explicit boundaries](REVIEW-STATUS.md) for what has been checked and what remains unrun.

## Study and verification routes

| Stage | Start and exercise | Expected evidence |
| --- | --- | --- |
| 1 · L2–7 | [Foundations and focused changes](foundations.md). Finish L6 using its own starter commands, then run L7 in a disposable copy of that history. | Four intended starter files; ` M` → `M ` → `MM`; only the indexed edit commits; unrelated draft retained. |
| 2 · L8–13 | Use the [ref lab](../local-git/README.md), [focused-change setup](foundations.md), and [local synchronization](synchronization.md). | Separate cart/shipping paths and tests; remote-tracking ref stale before fetch; rejected non-fast-forward followed by deliberate integration. |
| 3 · L14–19 | [Review practice](review-and-governance.md), then [three merge shapes](../local-git/README.md). | Scenario issue, exact diff/revision and validation; broad trim fails meaningful-spacing requirement; targeted fix preserves it. |
| 4 · L20–25 | Use L20's two-copy shipping conflict, then the [rebase lab](../local-git/README.md). See [history and recovery](history-and-recovery.md) for L22–23. | Index stages show 50/75/40; private rebase replaces IDs, abort restores exact tip, no lost behavior. |
| 5 · L26–31 | [Review and governance](review-and-governance.md). | Green/red/green on exact local source; role reasoning and protection status separate from test outcomes. |
| 6 · L32–37 | Versioning and notes worksheets, [package practice](../package-provenance/README.md), then [archive/tag lab](../local-git/README.md). | Select version against the actual public contract; archive bytes, checksum and peeled commit checked independently. |
| 7 · L38–43 | [History and recovery](history-and-recovery.md); use synthetic inputs only. | Contrast revert and reset; detect seed regression, preserve unrelated history, and test the altered recovery. |
| 8 · L44–49 | [Capstone handover](../capstone-handover/README.md). | Trace planned behavior to review, tested commits, source archives, corrective history and fresh-local contributor checks. |

For each exercise, save the starting revision, exact test command and observed
result before editing; retain failed output as well as successful reruns. A local
bare repository in L10/L13/L20/L43 simulates a shared repository; it is never a
GitHub connection. A copied archive is not a hosted download. Keep those limits
in the final evidence record.
