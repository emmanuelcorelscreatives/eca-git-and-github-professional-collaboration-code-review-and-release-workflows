# Whole-course material review and acceptance boundaries

This review covers the saved 49-lesson curriculum, its original attached
materials and the additive offline companions. It is an editorial/local-runtime
review, **not whole-course hosted completion, recording approval or delivery**.

## Coherence findings resolved in this repository

1. Some earlier downloads named `.sh` and `.yml` were surrounded with plain prose.
   Runnable script/form headers were made comments; original content retained.
2. Several lessons assumed an existing app with a different language or file
   tree. The [practice map](README.md) identifies independent fixtures and gives
   missing baseline/setup, test ordering and correction checks. L6 Python is not
   silently converted to the L9 JavaScript or L12 cart example.
3. Ignoring Python caches in the L24 seeded repository made the clean-status
   requirement reproducible after tests. L22's check uses `-B` so that executing
   its test does not create an unexpected untracked cache tree.
4. L5's ignore demonstration now appends rather than overwrites existing ignore
   rules, including a safe separator when the file has no final newline. L10
   refuses an already-existing named setup folder instead of reusing its files.
5. L35 now has a dependency-free package, lockfile, two tests, deterministic
   build and explicit archive-member verification; a command card alone was not
   a runnable starter. Release blocks fail closed instead of continuing with a
   stale tested-commit variable. No previous evidence is deleted on a new run.
6. L44–49 has a complete local Python title-search/review/recovery/hand-over path
   plus a separate [browser-field companion](../capstone-handover/browser/README.md)
   for the planned search/empty-list/no-match interaction. Both use the exact
   three-title fixture. Browser lowercase matching is intentionally not described
   as identical to Python's broader Unicode casefold behavior.
7. Decision answers now distinguish qualifying approval, ordinary permission,
   bypass, and actual merge readiness. Local PASS/FAIL/PASS checks do not prove
   protected-branch enforcement, a peer approval or hosted job execution.

## Material review by lesson group

| Lessons | Local/document review outcome | What stays unrun or conditional |
| --- | --- | --- |
| 1 | Objective and eight-stage progression match the saved material. | No landing-page/media acceptance. |
| 2–7 | Setup, status columns, log/diff, tracked-to-ignored output, runnable four-file starter and retained unstaged draft checked. | L3 approved SSH/token host/account access unrun. Synthetic incident is not a credential rotation. |
| 8–13 | Refs, atomic scope, two-copy local sync, stash/worktree, cart/shipping branch isolation and out-of-scope correction exercised. | All transfers use local bare repositories; no hosted publication. |
| 14–19 | Issue/PR description worksheets and reasoned review record checked; behavioral red/green cases executed for missing name, preserved meaningful spacing and changed condition. Merge strategy snapshots/ancestry checked. | Actual issue links, PR creation and peer approval require approved hosted steps. Second local copy is a simulation. |
| 20–25 | Index stages, private replay IDs, reword/squash unchanged tree, abort/reflog/backup, conflict repair and both review modes tested. | No published-history rewrite performed or authorized by these results. |
| 26–31 | Protection/roles/labels/templates reviewed; distinct Python and Node checks run green/red/green; conditional role answers documented. | Saved action versions, hosted runner/Python availability, permissions, displayed check name and live ruleset enforcement are not independently verified offline. No workflow activated. |
| 32–34 | SemVer table and public-contract rules align; annotated tag/peeled target verified; release-note worksheet separates user benefit, breaking migration and internal-only changes. | Sample #84/#87/#89 are examples, not actual reviewed changes in this repository. Windows command equivalents unrun. |
| 35–37 | Exact committed package input reproduced; source archives/tag checks and wrong-source/wrong-checksum negatives exercised. | No signed provenance, independent publisher attestation or live download. |
| 38–43 | Revert/reset difference, duplicate/conflicting cherry-pick, bisect culprit, incident sequence, threshold fix and tabs follow-up exercised locally. | No real credential, issuer, investigation, hosted recovery PR or published correction. |
| 44–49 | Planned exact inputs, simulated review red/green, local release and new revert, fresh bundle import and false-provenance rejection checked; browser input/clear/empty behavior exercised separately. | No independent human reviewer, new operating system, data-store integration, hosted release or eight-stage operational acceptance inferred. |

## Saved narration is not an executable command source

The original narration/scenes are preserved, not silently edited by these
material fixes. Use the supplied command cards rather than punctuation in spoken
text. In particular, saved L11 narration fuses the branch/path in a worktree
command (the card correctly uses `hotfix/header ../collab-app-hotfix main`), and
L22 narration renders commit range punctuation as `main.HEAD` while the card
correctly uses `main..HEAD` for the log and `main...HEAD` for the diff. L22 narration
also runs tests without `-B`, which can create a cache absent an ignore rule.
Those are **source-to-recording fidelity issues** for the parent; not repaired
source or permission to record. The local material gives the correct commands.
Hosted availability references need a fresh authorized documentation check before
activation; this offline batch cannot certify current hosted action revisions.

## What a learner should hand over

Retain actual starting/final commits, exact input/command, failed diagnostic,
minimal correction and successful rerun. Use the L48–49 templates with actual
locations. Label local-only steps, hypothetical decisions and pending hosted
steps distinctly. Do not assign success to an unrun condition, reset original
negative receipts, or overwrite a released tag to make the evidence agree.
