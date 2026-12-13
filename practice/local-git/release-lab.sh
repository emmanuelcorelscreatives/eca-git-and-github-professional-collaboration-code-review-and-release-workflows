#!/usr/bin/env bash
# Run from a disposable parent directory; the fixed output folder must not exist.
set -euo pipefail
mkdir release-lab
cd release-lab
mkdir source evidence verify
git init -q -b main source
cd source
git config user.name 'Training Contributor'
git config user.email 'training@example.invalid'
printf 'Hello, release.\n' > app.txt
cat > test_app.py <<'PY'
from pathlib import Path
from unittest import TestCase


class ReleaseTest(TestCase):
    def test_message(self):
        self.assertEqual(Path('app.txt').read_text(), 'Hello, release.\n')
PY
git add app.txt test_app.py
git -c commit.gpgsign=false commit -qm 'Prepare local practice release'
test -z "$(git status --porcelain --untracked-files=all)"
python3 -B -m unittest -v
tested_commit=$(git rev-parse HEAD)
test -z "$(git status --porcelain --untracked-files=all)"
tag=v1.0.0
test -z "$(git tag --list "$tag")"
git -c tag.gpgSign=false tag -a "$tag" -m 'Local practice release' "$tested_commit"
test "$(git cat-file -t "refs/tags/$tag")" = tag
peeled=$(git rev-parse "refs/tags/$tag^{commit}")
test "$peeled" = "$tested_commit"
artifact="release-$tag.tar.gz"
git archive --format=tar --prefix="release-$tag/" "$peeled" | gzip -n > "../evidence/$artifact"
cd ../evidence
tar -tzf "$artifact"
sha256sum "$artifact" > SHA256SUMS
sha256sum -c SHA256SUMS
printf 'mode=local-simulation\ntag=%s\ntested_commit=%s\ncheck=python3 -B -m unittest -v\nresult=PASS\nartifact=%s\n' "$tag" "$tested_commit" "$artifact" > release-evidence.txt
cp -- "$artifact" SHA256SUMS release-evidence.txt ../verify/
cd ../verify
sha256sum -c SHA256SUMS
archive_commit=$(python3 - "$artifact" <<'PYTHON'
import sys
import tarfile

with tarfile.open(sys.argv[1], "r:gz") as archive:
    print(archive.pax_headers["comment"])
PYTHON
)
record_commit=$(sed -n 's/^tested_commit=//p' release-evidence.txt)
test "$archive_commit" = "$peeled"
test "$record_commit" = "$peeled"
printf 'Verified local tag, test record and copied archive: %s\n' "$peeled"
