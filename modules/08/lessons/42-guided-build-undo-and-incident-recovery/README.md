# 42. Guided build: Undo and incident recovery

[Course index](../../../../README.md)

## Learning objective

Find the seeded application regression and publish a revert or targeted fix without rewriting shared history.

## Materials

- [Shipping regression practice fixture](resources/01-Shipping-regression-practice-fixture.txt) — Create the same known-good revision, seeded regression, and later unrelated commit in a disposable local repository when the prepared training repository is unavailable. The primary lesson’s GitHub publication steps require a training repository with an origin remote.
- [Recovery evidence record](resources/02-Recovery-evidence-record.txt) — Capture the observed failure, its cause, the published correction, and the result on the shared branch.

- [Offline setup, checks and expected results](../../../../practice/course-review/history-and-recovery.md)

## Check your understanding

You have published a traceable correction while keeping shared history intact.

## Next lesson

Next, test whether the correction really covers the failing behavior.
