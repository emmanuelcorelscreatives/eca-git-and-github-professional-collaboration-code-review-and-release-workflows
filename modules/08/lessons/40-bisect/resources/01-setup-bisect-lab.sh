#!/bin/sh
# Git and GitHub: Professional Collaboration, Code Review and Release Workflows — Lesson 40: Bisect
# Resource: setup-bisect-lab.sh
# Purpose: Create the isolated six-commit repository, its repeatable regression check, and the known-good and known-bad tags used in the lesson.
#
set -eu

git init -b main bisect-lab
cd bisect-lab
git config user.name 'Lab Contributor'
git config user.email 'lab@example.invalid'

cat > app.sh <<'APP'
#!/bin/sh
printf 'Total: %s\n' "$((10 + 2))"
APP
cat > check.sh <<'CHECK'
#!/bin/sh
actual=$(sh app.sh)
test "$actual" = 'Total: 12'
CHECK
git add app.sh check.sh
git commit -m 'Add total app and regression check'

printf '%s\n' 'Small total calculator practice repo.' > README.md
git add README.md
git commit -m 'Describe the practice app'
git tag bisect-good

cat > app.sh <<'APP'
#!/bin/sh
base=10
printf 'Total: %s\n' "$((base + 2))"
APP
git add app.sh
git commit -m 'Name the base amount'

cat > app.sh <<'APP'
#!/bin/sh
base=10
printf 'Total: %s\n' "$((base + 3))"
APP
git add app.sh
git commit -m 'Adjust fee calculation'

printf '%s\n' 'Run sh app.sh to print the total.' >> README.md
git add README.md
git commit -m 'Add run instruction'

printf '%s\n' 'Run sh check.sh to check the expected total.' >> README.md
git add README.md
git commit -m 'Document regression check'
git tag bisect-bad


# Verified course plan date: 2026-11-03
