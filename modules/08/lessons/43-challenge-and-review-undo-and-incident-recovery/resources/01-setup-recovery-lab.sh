#!/usr/bin/env bash
# Git and GitHub: Professional Collaboration, Code Review and Release Workflows — Lesson 43: Challenge and review: Undo and incident recovery
# Resource: setup-recovery-lab.sh
# Purpose: Create the reproducible repository and its already-published, incomplete recovery. Run in a disposable directory with Git, Bash, and Python 3 available; use your Git authorship configuration from earlier lessons.
#
set -euo pipefail

git init --bare --initial-branch=main recovery-origin.git
git init --initial-branch=main recovery-lab
cd recovery-lab
printf '__pycache__/\n' > .gitignore
cat > handles.py <<'PY'
def normalize_handle(value):
    return value.lower()
PY
cat > test_handles.py <<'PY'
import unittest

from handles import normalize_handle


class TestNormalizeHandle(unittest.TestCase):
    def test_plain_handle(self):
        self.assertEqual(normalize_handle("Ada"), "ada")
PY
git add .gitignore handles.py test_handles.py
git commit -m "Add handle normalization"
git remote add origin ../recovery-origin.git
git push -u origin main

cat > handles.py <<'PY'
def normalize_handle(value):
    return value.strip(" ").lower()
PY
cat >> test_handles.py <<'PY'

    def test_outer_spaces(self):
        self.assertEqual(normalize_handle(" Ada "), "ada")
PY
git add handles.py test_handles.py
git commit -m "Recover handles with surrounding spaces"
git push origin main

# Verified course plan date: 2026-11-03
