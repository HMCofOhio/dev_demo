# 004: Database connection and migrations runner

**Labels:** phase-1,complexity-M,agent-with-steer
**Suggested branch:** `feature/004-db-migrations`

## Goal
`/server` can open a SQLite database and apply SQL migrations in order, exactly once.

## Scope
- In scope: `/server/db.js`, `/server/migrations/` folder, a runner, one test.
- Out of scope: any real tables (that is issue #5), seeds.

## Constraints
- Use better-sqlite3. Runner applies every `.sql` file in `/migrations` in filename order and
  records applied ones in a `schema_migrations` table.
- Tests use a temp database file, never the dev database.

## Tests
Running the runner twice applies nothing the second time; an applied migration is recorded.

## Definition of done
- Tests pass; running migrations twice is a no-op; no tables created yet.
