#!/usr/bin/env bash
# Git and GitHub: Professional Collaboration, Code Review and Release Workflows — Lesson 37: Challenge and review: Tags and releases
# Resource: release-audit-setup.sh
# Purpose: Create a disposable local release whose recorded checksum passes although its artifact was copied from a later, untested commit.
#
set -eu
mkdir "release-audit"
cd "release-audit"
git init -b main
git config user.name "Training Contributor"
git config user.email "training@example.invalid"
printf 'Hello, release.\n' > app.txt
printf '#!/bin/sh\nset -eu\ngrep -Fx "Hello, release." app.txt\n' > check.sh
git add app.txt check.sh
git commit -m "Prepare tested release"
git tag -a v1.0.0 -m "Release v1.0.0"
tag_commit="$(git rev-parse 'v1.0.0^{commit}')"
if sh check.sh; then
  printf 'tested_commit=%s\ncheck=sh check.sh\nresult=PASS\n' "$tag_commit" > checks.txt
else
  exit 1
fi
printf 'Hello, next build.\n' > app.txt
git add app.txt
git commit -m "Start next version"
mkdir dist
git show 'main:app.txt' > dist/app.txt
printf 'tag=v1.0.0\nclaimed_tested_commit=%s\nartifact=dist/app.txt\n' "$tag_commit" > release-evidence.txt
printf 'source_commit=%s\nartifact=dist/app.txt\n' "$(git rev-parse HEAD)" > build-record.txt
sha256sum dist/app.txt > artifact.sha256
printf 'Fixture created in release-audit.\n'

# Verified course plan date: 2026-11-03
