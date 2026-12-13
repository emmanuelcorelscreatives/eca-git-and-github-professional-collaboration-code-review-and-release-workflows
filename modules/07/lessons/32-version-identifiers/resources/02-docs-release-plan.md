Git and GitHub: Professional Collaboration, Code Review and Release Workflows — Lesson 32: Version identifiers
Resource: docs/release-plan.md
Purpose: A worked sample that applies the convention to an ordered release sequence.

# Sample release sequence

| Change | Version | Reason |
| --- | --- | --- |
| Initial documented release | 1.0.0 | First public contract |
| Correct empty-task validation | 1.0.1 | Compatible correction |
| Task filtering, candidate 1 | 1.1.0-rc.1 | Prerelease of the next minor version |
| Task filtering | 1.1.0 | Compatible new behavior |
| Remove legacy saved-data import | 2.0.0 | Incompatible saved-data change |

## Classification checklist

For each planned release:
1. State the documented behavior or data format affected.
2. Decide whether the effect is a compatible correction, compatible new behavior, or an intentional incompatible change.
3. Select PATCH, MINOR, or MAJOR from that effect.
4. Reset lower numeric fields when a higher field changes.
5. Add -rc.N only when identifying a prerelease candidate.
6. Assign a new identifier instead of changing the contents of an existing release.

Verified course plan date: 2026-11-03