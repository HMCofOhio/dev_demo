# 005: Schema: expenses table

**Labels:** phase-2,complexity-S,agent-solo
**Suggested branch:** `feature/005-expenses-table`

## Goal
Migration `001_expenses.sql` creates the `expenses` table.

## Scope
- In scope: one migration file, test setup helper.
- Out of scope: endpoints, UI.

## Constraints
- Columns: `expenses(id, description, amount_cents, category, spent_at, created_at)`.
- `amount_cents` is an integer, never negative (check constraint).
- Never seed data in a migration; test fixtures only in test setup.

## Tests
Insert and read a row through the migration-applied schema.

## Definition of done
- Migration applies cleanly via the issue #4 runner; test passes.
