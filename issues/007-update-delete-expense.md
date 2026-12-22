# 007: API: update and delete an expense

**Labels:** phase-2,complexity-M,agent-with-steer
**Suggested branch:** `feature/007-update-delete-expense`

## Goal
`PUT /api/expenses/:id` and `DELETE /api/expenses/:id` work with the same validation as create.

## Scope
- In scope: the same expenses route file, tests for the new endpoints.
- Out of scope: UI.

## Constraints
- Same validation rules and error pattern as issue #6 (duplication here is acceptable; issue #17 refactors it).
- Missing id returns `404` with a JSON body.

## Tests
Happy paths, 404s, and validation errors for both endpoints.

## Definition of done
- All tests pass; no behavior change to create/list.
