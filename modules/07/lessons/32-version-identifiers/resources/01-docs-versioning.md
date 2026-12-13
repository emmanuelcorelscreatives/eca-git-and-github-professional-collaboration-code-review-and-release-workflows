Git and GitHub: Professional Collaboration, Code Review and Release Workflows — Lesson 32: Version identifiers
Resource: docs/versioning.md
Purpose: A repository-ready versioning convention for the training application.

# Versioning convention

The training application uses Semantic Versioning in the form MAJOR.MINOR.PATCH.

Public contract:
- documented user-visible behavior
- supported saved-data format

Change rules:
- PATCH: compatible correction to documented behavior
- MINOR: compatible new behavior
- MAJOR: intentional incompatible change to the public contract
- Prerelease: append -rc.N, starting with -rc.1

Release rules:
- Use three numeric fields with no leading zeroes.
- Reset lower fields to zero when a higher field changes.
- Never reuse a released version for different contents.
- Future Git tag names use vMAJOR.MINOR.PATCH.

Verified course plan date: 2026-11-03