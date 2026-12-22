# 010: Schema + API: fixed categories

**Labels:** phase-3,complexity-S,agent-solo
**Suggested branch:** `feature/010-categories`

## Goal
`GET /api/categories` serves the allowed category set from the database.

## Scope
- In scope: migration `002_categories.sql`, categories route, wiring create/update and the form dropdown to it.
- Out of scope: user-defined categories.

## Constraints
- Allowed set: Groceries, Dining, Transport, Housing, Health, Fun, Other.
- No duplicated category lists anywhere: one source of truth.

## Tests
One test asserts the API and the form dropdown offer the same set.

## Definition of done
- Adding a category in one place (and only one) is all it takes to see it everywhere.
