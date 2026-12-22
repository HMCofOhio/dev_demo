# 006: API: create and list expenses

**Labels:** phase-2,complexity-M,agent-with-steer
**Suggested branch:** `feature/006-create-list-expenses`

## Goal
`POST /api/expenses` and `GET /api/expenses` work with validation and pagination.

## Scope
- In scope: expenses route file, validation, tests.
- Out of scope: update/delete (issue #7), UI.

## Constraints
- Validation: description non-empty; `amount_cents` a positive integer; `category` from the
  allowed set; `spent_at` a valid date. Errors use the exact JSON pattern in CONVENTIONS.md.
- `GET` returns newest first with `limit`/`offset` pagination.

## Tests
Happy path for each endpoint; one test per validation error; pagination boundary.

## Definition of done
- All tests pass; error bodies match the conventions pattern byte for byte.
