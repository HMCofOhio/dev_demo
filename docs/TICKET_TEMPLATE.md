# Ticket template

Every issue (for a human or an agent) contains all of these. Copy this into your tracker's
issue template.

```
## Goal
One sentence, stated as a user-facing outcome.

## Scope
- In scope: files or modules this touches.
- Out of scope: explicitly not included (a "later" note prevents drift).

## Constraints
- Follow docs/CONVENTIONS.md (validation pattern, money rules, test style).
- Any deps, security, or design constraints go here.

## Tests
What the tests must cover, by name of the case.

## Definition of done
The checklist a reviewer will actually run before approving.

## Suggested branch
feature/NNN-slug or hotfix/NNN-slug
```

Write it the way you would for a strong new dev who has never seen this repo.
