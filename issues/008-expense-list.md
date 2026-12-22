# 008: UI: expense list page

**Labels:** phase-2,complexity-M,agent-with-steer
**Suggested branch:** `feature/008-expense-list`

## Goal
The list page shows expenses with formatted amounts, plus friendly empty and error states.

## Scope
- In scope: list page component, shared currency formatter, tests with a mocked API.
- Out of scope: add form (issue #9), filters (issue #11).

## Constraints
- Amounts formatted with the single shared helper (CONVENTIONS.md money rule).
- Never call the API directly from a component test; mock it.

## Tests
Fetched rows render formatted; empty state renders with no expenses; error state renders when the API is unreachable.

## Definition of done
- All three states demonstrable by the reviewer in a browser.
