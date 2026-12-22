# 017: Refactor: shared validation module

**Labels:** phase-4,complexity-L,human-led
**Suggested branch:** `feature/017-shared-validation`

## Goal
Create and update validation (issues #6, #7) is duplicated. Extract one shared `validateExpense` module used by both routes.

## Scope
- In scope: new `/server` validation module, both routes, tests.
- Out of scope: any behavior change.

## Constraints
- This issue is deliberately human-led: discuss the module's shape in review BEFORE the agent refactors.
- Refactor-only diff: existing tests must pass unchanged.

## Tests
The existing test suite, untouched, stays green.

## Definition of done
- Route files shrink; zero behavior change; the diff contains no new features.
