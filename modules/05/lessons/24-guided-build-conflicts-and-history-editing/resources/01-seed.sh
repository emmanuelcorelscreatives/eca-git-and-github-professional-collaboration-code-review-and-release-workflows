#!/bin/sh
# Git and GitHub: Professional Collaboration, Code Review and Release Workflows — Lesson 24: Guided build: Conflicts and history editing
# Resource: seed.sh
# Purpose: Create the disposable local repository, competing edits, tests, and pre-rebase backup branch.
#
set -eu
mkdir rebase-lab
cd rebase-lab
git init -b main
mkdir app tests
printf '__pycache__/\n' > .gitignore
cat > app/notice.py <<'PY'
def notice(name):
    return f"Hello, {name}"
PY
cat > tests/test_notice.py <<'PY'
import unittest
from app.notice import notice

class NoticeTests(unittest.TestCase):
    def test_basic(self):
        self.assertEqual(notice("Sam"), "Hello, Sam")

if __name__ == "__main__":
    unittest.main()
PY
git add .gitignore app/notice.py tests/test_notice.py
git commit -m "Add basic notice"
git switch -c feature/trim-name
cat > app/notice.py <<'PY'
def notice(name):
    return f"Hello, {name.strip()}"
PY
cat > tests/test_trim.py <<'PY'
import unittest
from app.notice import notice

class TrimTests(unittest.TestCase):
    def test_surrounding_spaces(self):
        self.assertEqual(notice("  Sam  "), "Hello, Sam")

if __name__ == "__main__":
    unittest.main()
PY
git add app/notice.py tests/test_trim.py
git commit -m "Trim surrounding name spaces"
git switch main
cat > app/notice.py <<'PY'
def notice(name):
    return f"Hello, {name}!"
PY
cat > tests/test_notice.py <<'PY'
import unittest
from app.notice import notice

class NoticeTests(unittest.TestCase):
    def test_basic(self):
        self.assertEqual(notice("Sam"), "Hello, Sam!")

if __name__ == "__main__":
    unittest.main()
PY
git add app/notice.py tests/test_notice.py
git commit -m "Add exclamation to notices"
git switch feature/trim-name
git branch backup/trim-name-before-rebase


# Verified course plan date: 2026-11-03
