#!/usr/bin/env bash
# Local bundle import only; does not configure or contact a remote.
set -euo pipefail
test -z "$(git status --porcelain --untracked-files=all)"
gitdir=$(git rev-parse --absolute-git-dir)
evidence="$gitdir/capstone-evidence"
test -f "$evidence/recovery.txt"
review="$evidence/new-contributor"
mkdir "$review"
git bundle create "$review/handover.bundle" --all
git bundle verify "$review/handover.bundle" > "$review/bundle-check.txt" 2>&1
git init -q -b inspection "$review/checkout"
git -C "$review/checkout" bundle unbundle "$review/handover.bundle" > "$review/imported-refs.txt"
# Imported objects and ref names are local file data, not live ref observations.
while read -r oid ref; do
    case "$ref" in
        refs/tags/v1.0.[012]) git -C "$review/checkout" update-ref "$ref" "$oid" ;;
    esac
done < "$review/imported-refs.txt"
git -C "$review/checkout" switch --detach v1.0.2
mkdir "$review/received"
for tag in v1.0.0 v1.0.2; do
    cp "$evidence/capstone-$tag.tar" "$evidence/capstone-$tag.tar.sha256" "$evidence/$tag.txt" "$review/received/"
done
(
    cd "$review/received"
    sha256sum -c capstone-v1.0.0.tar.sha256
    sha256sum -c capstone-v1.0.2.tar.sha256
    python3 - "$review/checkout" <<'PY'
import hashlib
from pathlib import Path
import subprocess
import sys
import tarfile

for tag in ('v1.0.0', 'v1.0.2'):
    record = dict(line.split('=', 1) for line in Path(tag + '.txt').read_text().splitlines())
    peeled = subprocess.check_output(['git', '-C', sys.argv[1], 'rev-parse', tag + '^{commit}'], text=True).strip()
    kind = subprocess.check_output(['git', '-C', sys.argv[1], 'cat-file', '-t', tag], text=True).strip()
    assert kind == 'tag'
    assert record['mode'] == 'local-simulation' and record['tested_commit'] == peeled
    archive = Path('capstone-' + tag + '.tar')
    assert record['artifact'] == archive.name
    assert record['sha256'] == hashlib.sha256(archive.read_bytes()).hexdigest()
    with tarfile.open(archive) as tar:
        assert tar.pax_headers['comment'] == peeled
        entries = subprocess.check_output(
            ['git', '-C', sys.argv[1], 'ls-tree', '-rz', '--full-tree', peeled])
        expected = {}
        for entry in entries.split(b'\0'):
            if not entry:
                continue
            meta, raw_name = entry.split(b'\t', 1)
            mode, kind, oid = meta.decode().split()
            assert kind == 'blob' and mode == '100644', 'Unsupported fixture entry'
            expected[raw_name.decode()] = oid
        members = tar.getmembers()
        assert len({m.name for m in members}) == len(members), 'Duplicate archive path'
        actual = {m.name: m for m in members if m.isfile()}
        assert set(actual) == set(expected), 'Archive source inventory differs from tag'
        expected_dirs = {str(parent) + '/' for name in expected
                         for parent in Path(name).parents if str(parent) != '.'}
        for member in members:
            if not member.isfile():
                assert member.isdir() and member.name.rstrip('/') + '/' in expected_dirs
        for name, oid in expected.items():
            source = subprocess.check_output(['git', '-C', sys.argv[1], 'cat-file', 'blob', oid])
            with tar.extractfile(actual[name]) as packed:
                assert packed.read() == source, 'Archive member differs from tag: ' + name
    print(tag, 'tag, archive and evidence match', peeled)
PY
    cd "$review/checkout"
    test -z "$(git remote)"
    python3 -m unittest discover -s tests -v
    python3 demo.py '  BOOK  '
    python3 demo.py xyz
    python3 demo.py ''
    test -z "$(git status --porcelain --untracked-files=all)"
    echo 'Local fresh-checkout handover checks passed; hosted review and publication not tested.'
) > "$review/observed.txt" 2>&1
cat "$review/observed.txt"
