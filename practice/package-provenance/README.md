# Lesson 35: runnable artifact and provenance exercise

The original command card assumes `package.json`, a lockfile, and a build script.
The `starter/` directory supplies all three with no external dependencies. It is
an intentionally small package, not the entire training app or a compiled binary.
Prerequisites: Bash, Git 2.28+, Node.js 22+, npm 10+, Python 3, tar and GNU sha256sum.
Run in an empty disposable parent directory, never in your course repository.

## Setup and exercise

Replace `/path/to/course` with your local course checkout. No clone or network
operation is needed. Copy dotfiles as well as ordinary files:

```bash
mkdir package-work
cp -R /path/to/course/practice/package-provenance/starter/. package-work/
cd package-work
git init -b main
git config user.name 'Training Contributor'
git config user.email 'training@example.invalid'
git add .
git commit -m 'Prepare offline package fixture'
```

Run the Bash section of the lesson 35 artifact command card from `package-work`.
The card deliberately refuses an existing `artifacts/` directory; retain your
previous records and use a new disposable copy for each independent run. Expected:
`npm ci` succeeds offline with zero dependencies, both Node tests pass, build
creates `dist/index.js`, pack creates `artifacts/collaboration-app-1.4.0.tgz`,
and checksum verification prints `OK`. Check the build record's complete
`source_commit` against `git rev-parse HEAD`. Ignored build output should not
change `git status --porcelain --untracked-files=all`.

## Exercise and solution checks

1. Predict the archive members, then inspect them with `tar -tzf`. Do not assume
   every source file is included: the package uses an explicit `files` allowlist.
2. Read the built module without extracting the archive:
   `tar -xOzf artifacts/collaboration-app-1.4.0.tgz package/dist/index.js`.
   Expected bytes: `// Built from src/index.js\n` followed by committed `src/index.js`.
   Compare the source via `git show HEAD:src/index.js`; the two byte streams are
   intentionally not identical because of the banner.
3. In a second fresh disposable repo at the same source commit, repeat `npm ci`,
   tests, build and pack. Compare the two tarballs with `cmp`. With the same
   Node/npm versions and identical committed inputs these fixture packs should
   have identical SHA-256. Record actual versions and results; do not generalize
   this to arbitrary npm builds or tool versions.
4. Negative control: copy the archive, append a byte to the copy, and compare its
   digest with the original checksum. It must differ. Do not edit your source
   record to disguise the mismatch.
5. Change `src/index.js` without committing. The card should stop at the clean
   source guard before creating any artifact. Restore your disposable file with
   `git restore -- src/index.js` only after preserving the observed failure.

A local reproducible comparison strengthens this fixture's source claim, but it
is not a signed attestation or proof of a trusted publisher. PowerShell commands
are supplied in the card but require separate Windows execution evidence.
