# 015: HOTFIX: expense amounts saved without cents

**Labels:** phase-4,complexity-M,agent-with-steer
**Suggested branch:** `hotfix/015-amount-rounding`

## Goal (hotfix drill)
Expenses entered as 12.50 are stored as 13. Fix so 12.50 stores 1250 cents.

## Scope
- In scope: the form layer conversion, one regression test.
- Out of scope: schema, API changes (the API was right).

## Constraints
- Fix in the client form with a clear dollars-to-cents conversion, not a server-side patch.
- Follow the hotfix flow: branch from where the bug lives, PR to `develop`, forward-merge to `main`.

## Tests
Regression test: enter 12.50 in the form, assert 1250 is stored.

## Definition of done
- Regression test passes; class walked the hotfix branch and review flow end to end.
