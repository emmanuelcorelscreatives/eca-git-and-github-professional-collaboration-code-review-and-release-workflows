# Local handover record guide and reference outcomes

Write a separate practice record outside the exercise checkout until you have
recorded the exact tested revision. Do not amend the release to insert its own
commit hash. Later documentation commits can point back to the tested revision.
Use the original lesson 48 templates for the full staged course submission.

## Project entry point and contributor route

The supplied solution README gives actual setup/test/demo commands: Python 3.10+
standard library; no install, credentials or listening server. Source `tasks.py`,
CLI `demo.py`, tests `tests/`, synthetic inputs in `demo.py` and the tests.
Original scenario: approved **local file read only**, no upstream push permission,
no established fork permission. Named maintainer: pending assignment. The local
bundle demonstrates reproducibility; it does not establish permission to fork,
open a PR, or run workflows. Escalate those steps to the actual maintainer, not
to invented access instructions.

## Local issue, review and decision trace

Record LOCAL-1/LOCAL-2 scope and acceptance checks, the seed `$BASE`, the failing
review-test revision `$RED`, corrected `$REVIEWED`, and `$MERGED`. Review location
is your local notes; reviewer is **simulated self-review**, not an approval. The
original lesson 45 two tests pass before the concern; adding outer spaces fails;
reference solution passes nine. Record your actual logs and verify merge parents.
Reason for `.strip().casefold()`: surrounding whitespace is not part of the title
query, and case-insensitive matching is required. Alternative: preserve literal
query spaces; rejected by LOCAL-1. Reconsider normalization for a documented
product-specific requirement. The state model only checks UI decisions. Use the [browser companion](browser/README.md) for a separate local rendered-interface check; neither fixture persists data.

## Release and recovery trace

Paths below are inside the disposable repo's `.git/capstone-evidence/`:

- `v1.0.0.txt` and `v1.0.0-tests.txt`: known-good merged commit, nine passing tests.
- `capstone-v1.0.0.tar` and its `.sha256`: local source archive and checksum.
- `v1.0.1-weak.txt`: deliberately insufficient lowercase smoke test passed.
- `v1.0.1-failures.txt`: full checks fail on the case-sensitive bad revision.
- `recovery-test-failure.txt`: an additional uppercase partial-title check fails
  before correction. Record the actual test name, input and observed mismatch.
- `recovery.txt`: immutable original tag targets, bad commit, new revert commit.
- `v1.0.2.txt` and `v1.0.2-tests.txt`: corrective source, ten passing tests.
- `capstone-v1.0.2.tar` and its `.sha256`: corrective local source archive.

Use `git show --no-patch v1.0.0`, `git rev-parse 'v1.0.0^{commit}'` and the
corresponding commands for the other tags. Compare complete IDs, not prefixes.
The bad commit remains an ancestor of the corrective commit. Revert is chosen
because it preserves shared-history structure. Resetting or moving the original
release tag would hide the incident history. These tags have never been pushed.

Release location is **local simulation only**. No trusted signature, independent
approval, workflow ID, browser checks, migration, hosted asset or live download
exists. An archive checksum validates bytes against a record; it is not proof of
a trusted author. Tests cover synthetic strings, not arbitrary data or UI input.

## Fresh contributor and independent challenge

`new-contributor/observed.txt` records a fresh local bundle import, no remotes,
annotated tag types, peeled and embedded commits, checksums and the complete archive file inventory and bytes against the tagged Git blobs,
ten passing tests and all three CLI demonstrations. This is a new working copy
on the same machine, **not an independent human or a fresh operating system**.

Challenge: in a second clean copy of the same fixture, introduce a no-match
regression that returns all tasks instead of `[]` for `xyz`. Before fixing it,
write expected output, run `test_no_match_does_not_delete_tasks` and preserve the
failure. Restore only the bad line, rerun the suite, and retain both results. Do
not alter existing tags or the supplied known-good evidence. Also try changing
only `tested_commit` in a copied release record: a checksum alone still passes,
but the contributor verifier's source-ID comparison must reject the claim. In a separate disposable copy, a repacked archive could also retain its embedded commit ID while carrying an altered test file. Even if both digest records were updated to match that tar, the full tagged-tree comparison must reject the changed member. This verifies the fixture against the local tag, not the publisher’s identity.

## Course stage reporting and handover decision

For lessons 48–49, create the eight-stage index and decision records from the
original templates; link earlier actual course evidence where it exists. This
small lab covers capstone traceability, not all eight stages. Mark unperformed
foundation/conflict/governance checks **unrun**, not “passed” because a later
suite succeeded. For each stage retain positive/negative command, commit/input,
observed result and evidence location.

Open issues: hosted
review/access/ruleset/workflow and delivery verification (actual maintainer),
independent-platform check (pending owner). Next improvement: connect the browser companion to the project’s own data source, then verify
no-match/empty-list/clearing interactions without changing saved tasks. Triage/review/admin responsibility and maintenance
schedule are pending assignment; this fixture invents neither team members nor
approved roles. Hand over the local evidence and blockers rather than assigning
an unsupported readiness score.
