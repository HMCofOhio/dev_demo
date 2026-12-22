# 011: UI: filter and total bar

**Labels:** phase-3,complexity-M,agent-with-steer
**Suggested branch:** `feature/011-filter-total`

## Goal
The list filters by category and month, and shows a running total of what is displayed.

## Scope
- In scope: filter controls, total display, tests.
- Out of scope: server-side summary (issue #12).

## Constraints
- Totals computed from integer cents, formatted with the shared helper.
- Filtering client-side is fine at this size.

## Tests
Filter by category; mixed-expense total under combined filters.

## Definition of done
- Total is correct for every tested filter combination.
