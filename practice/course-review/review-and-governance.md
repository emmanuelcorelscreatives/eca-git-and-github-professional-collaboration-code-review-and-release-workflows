# Review and governance · L14–19, L26–31

## Review a behavior, not a diff alone

Use local issue label `LOCAL-12` when no actual issue/PR exists. Draft a YAML-free
review note with problem, before/after, risk and validation (L14–15). Do not put
a made-up GitHub URL or claim a local link would close an issue. Example:
“Whitespace-only titles should use Untitled. Nonblank text must keep spacing.
Risk: normalizing an accepted title changes user-visible bytes. Test ordinary,
blank and meaningful padded titles. No hosted review yet.”

- **L16:** place the exact fixture into `src/displayName.js` and
  `test/displayName.test.js` of a scratch repo with no `type: module` setting.
  Run the card's Node command: `null` fails first; after the revision all three
  assertions in the test pass. Explicitly state why a quote-only preference is
  accepted/declined separately from the substantive behavior.
- **L18:** create the baseline CommonJS file from the card and commit it. Start
  the feature, add the proposed file and its two initial tests, then commit.
  Inspect that revision from a second disposable copy. Both tests pass but the
  spaced title assertion fails. Add that assertion as a test; the tested fix
  has three passing tests and keeps significant whitespace. Record both commit
  IDs and compare the complete diff relative to `main` (L17 for merge shape).
- **L19:** use `app/labels.py` and `tests/test_labels.py` in a fresh Python repo.
  Create the original function from the card, plus `import unittest`,
  `from app.labels import display_label` and `class LabelTests(unittest.TestCase):`
  in the test file. First use a method asserting `display_label('') == 'Untitled'`;
  add both new methods from the card inside `LabelTests` (indent by four spaces).
  Empty input still passes; only the whitespace-only case fails. Reference fix:
  `return value if value.strip() else 'Untitled'`. For the independent condition,
  change the padded-text expectation before changing code. Only then use
  `return value.strip() or 'Untitled'`. Both corrections should pass three tests
  under their own acceptance rule. A passing earlier revision is not evidence
  for the changed rule or a different commit.

## Governance checks, permissions and limits

- **L26–28:** use the protection agreement and role worksheet as documented plans
  unless you actually verify enforcement. Keep a single bug form in your
  fixture (L28 YAML form *or* L30 Markdown template, not both with the same name).
  A fictional `bug` report with missing steps is `needs-info`, not automatically
  `priority:high`. A repeatable blocker with no workaround is high; ordinary
  reproducible failure with workaround is normal.
- **L29:** use `greeting.py` and `tests/test_greeting.py` exactly as supplied.
  Run `python3 -B -m unittest discover -s tests -v` on baseline, missing-comma
  edit, and restored implementation. Expected PASS/FAIL/PASS; exact broken
  text `Welcome Ada!` differs from expected `Welcome, Ada!`. Do not copy the
  workflow into an active repository during offline practice. The card's
  hosted action/runtime references must be verified when that route is approved.
- **L30:** the alternative Node summary example has different source and tests;
  do not relabel it as the L29 Python workflow. In a disposable directory put
  the three files at the exact paths in the fixture. `npm test` needs no install
  for this dependency-free project. Empty input should pass, fail after the
  specified edit, and pass again after correcting it. Retain the failed output
  and never merge it as evidence of a successful check.
- **L31 model answer:** under the supplied hypothetical *active matching* rule
  with no bypass, nobody can bypass the failure. Reviewer and Steward can
  ordinarily merge if all gates pass and can supply a qualifying distinct
  approval under the stated conditions. Author has ordinary merge permission
  subject to gates but cannot approve their own PR. Triage is not ordinary merge
  permission nor qualifying Write-level approval. “Ordinary permission” is not
  “can merge this failing revision.” Evaluate/Disabled or a different check name
  does not establish enforcement of this failing check; look for other active
  applicable rules. Record this as reasoning, not an observed hosted action.
