# 016: HOTFIX: list endpoint crashes on bad month filter

**Labels:** phase-4,complexity-M,agent-with-steer
**Suggested branch:** `hotfix/016-month-filter-crash`

## Goal (hotfix drill)
`GET /api/expenses?month=abc` returns a 500. It should return a 400 per the conventions pattern.

## Scope
- In scope: month query validation in the list endpoint, one regression test.
- Out of scope: any other query params.

## Constraints
- Same error JSON pattern as all other validation errors.
- Contrast with issue #15 in the debrief: same gate, smaller diff, hotfix branch.

## Tests
Bad month returns 400; valid month still filters correctly.

## Definition of done
- Regression test passes; 500 is gone.
