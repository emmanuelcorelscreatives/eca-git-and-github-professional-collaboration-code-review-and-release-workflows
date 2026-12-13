#!/usr/bin/env bash
# Git and GitHub: Professional Collaboration, Code Review and Release Workflows — Lesson 25: Challenge and review: Conflicts and history editing
# Resource: setup-conflict-review.sh
# Purpose: Create the self-contained local conflict fixture, either with a completed but behavior-losing resolution or stopped at the conflict for independent practice.
#
set -eu

case "${1:-}" in
  ''|--stop-at-conflict) ;;
  *) printf 'Usage: bash setup-conflict-review.sh [--stop-at-conflict]\n' >&2; exit 2 ;;
esac

mkdir conflict-review
cd conflict-review
git init -b main
git config user.name 'Example Contributor'
git config user.email 'contributor@example.invalid'
mkdir tests
printf '__pycache__/\n' > .gitignore
cat > greeting.py <<'PY'
def greet(name):
    return f"Hello, {name}."
PY
cat > tests/test_default.py <<'PY'
import unittest
from greeting import greet

class DefaultGreetingTests(unittest.TestCase):
    def test_default(self):
        self.assertEqual(greet("Ada"), "Hello, Ada.")
PY
git add .gitignore greeting.py tests/test_default.py
git commit -m 'Start greeting example'
git branch topic

cat > greeting.py <<'PY'
def greet(name, formal=False):
    salutation = "Good day" if formal else "Hello"
    return f"{salutation}, {name}."
PY
cat > tests/test_formal.py <<'PY'
import unittest
from greeting import greet

class FormalGreetingTests(unittest.TestCase):
    def test_formal(self):
        self.assertEqual(greet("Ada", formal=True), "Good day, Ada.")
PY
git add greeting.py tests/test_formal.py
git commit -m 'Support formal greetings'

git switch topic
cat > greeting.py <<'PY'
def greet(name, excited=False):
    punctuation = "!" if excited else "."
    return f"Hello, {name}{punctuation}"
PY
cat > tests/test_excited.py <<'PY'
import unittest
from greeting import greet

class ExcitedGreetingTests(unittest.TestCase):
    def test_excited(self):
        self.assertEqual(greet("Ada", excited=True), "Hello, Ada!")
PY
git add greeting.py tests/test_excited.py
git commit -m 'Support excited greetings'
git branch backup/topic-before-rebase topic

if git -c rerere.enabled=false rebase main; then
    printf 'Expected greeting.py conflict did not occur.\n' >&2
    exit 1
fi

if [ "${1:-}" = '--stop-at-conflict' ]; then
    printf 'Stopped at the conflict in conflict-review.\n'
    exit 0
fi

cat > greeting.py <<'PY'
def greet(name, formal=False):
    salutation = "Good day" if formal else "Hello"
    return f"{salutation}, {name}."
PY
git add greeting.py
GIT_EDITOR=true git -c rerere.enabled=false rebase --continue
printf 'Completed the deliberately flawed resolution in conflict-review.\n'

# Verified course plan date: 2026-11-03
