# 012: API: monthly summary endpoint

**Labels:** phase-3,complexity-M,agent-with-steer
**Suggested branch:** `feature/012-monthly-summary`

## Goal
`GET /api/summary?month=YYYY-MM` returns the month's total, count, and per-category totals.

## Scope
- In scope: summary route, tests.
- Out of scope: UI (issue #13), auth.

## Constraints
- Compute totals in SQL, not by loading rows into JS.
- An empty month returns zeros, not an error and not 404.

## Tests
Mixed-category month; empty month; invalid month format returns 400 per the conventions pattern.

## Definition of done
- All tests pass; no N+1 style row loading.
