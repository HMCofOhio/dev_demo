# Sample Project: TeamExpense

A tiny personal expense tracker the class builds together, issue by issue, with AI agents doing the branching and PRs and humans doing the review, testing, and merging.

## Why this app

- Every feature is small enough to finish in one session, yet real enough to review meaningfully.
- Natural progression: data model, then API, then UI, then polish. Later issues depend on earlier ones, so merges into `develop` matter.
- Two hotfix scenarios are planted to practice the hotfix branch flow.

## Stack

- Frontend: React (Vite), plain CSS to start
- Backend: Node.js + Express
- Storage: SQLite (better-sqlite3), schema in a migrations folder
- Tests: Vitest on the backend, React Testing Library on the frontend, run in CI
- Repo layout:

```
/client          React app (Vite)
/server          Express API
  /migrations    SQL schema files
  /routes
  /db.js
/docs            conventions, definition of done
  CONVENTIONS.md
  TICKET_TEMPLATE.md
/issues          one markdown file per backlog issue, ready to paste into GitHub/GitLab
```

## Working agreement (recap of the training)

1. Agents branch, humans merge. Every PR/MR gets human code review and testing.
2. Tickets before sessions. We assign well-scoped issues, not vague asks.
3. Small, labeled, auditable. One task per PR, agent work labeled, session logs kept.

---

# Backlog

Branch naming: `feature/<issue-number>-<slug>` or `hotfix/<issue-number>-<slug>`.
Complexity: S (agent can do solo), M (agent with one steer), L (human-led, agent assist).
Every issue follows the ticket template in `/docs/TICKET_TEMPLATE.md`.

## Phase 1: Skeleton

### 1. Set up the Express server with a health endpoint
**Branch:** `feature/001-health-endpoint` · **Complexity:** S
Create `/server` with Express. One route: `GET /api/health` returns `{ status: "ok" }`. Add npm scripts (`dev`, `test`). Add a Vitest smoke test that boots the app and hits the endpoint.
**Definition of done:** `npm run dev` starts the server; the test passes; no lint errors.

### 2. Set up the React client shell
**Branch:** `feature/002-client-shell` · **Complexity:** S
Create `/client` with Vite + React. One page with the app title "TeamExpense" and a note that the API is not connected yet. Add a placeholder test that renders the page.
**Definition of done:** `npm run dev` shows the page; the placeholder test passes.

### 3. CI pipeline: build and test both halves
**Branch:** `feature/003-ci-pipeline` · **Complexity:** M
Add a workflow (GitHub Actions or GitLab CI) that installs, lints, and tests `/client` and `/server` on every PR/MR. Keep it one job per half, cached installs.
**Definition of done:** A trivial branch shows both jobs green in CI before merge.

### 4. Database connection and migrations runner
**Branch:** `feature/004-db-migrations` · **Complexity:** M
Add SQLite in `/server`. Write a tiny runner that applies every `.sql` file in `/migrations` in order and records applied ones in a `schema_migrations` table. No tables yet; just the runner and a test using a temp database file.
**Definition of done:** Running migrations twice applies nothing the second time; test passes.

## Phase 2: Expenses core

### 5. Schema: expenses table
**Branch:** `feature/005-expenses-table` · **Complexity:** S
Migration `001_expenses.sql`: `expenses(id, description, amount_cents, category, spent_at, created_at)`. Amounts are integer cents; `amount_cents` is never negative (check constraint). Seed a couple of rows only in the test setup, never in the migration.
**Definition of done:** Migration applies cleanly; a test inserts and reads a row.

### 6. API: create and list expenses
**Branch:** `feature/006-create-list-expenses` · **Complexity:** M
`POST /api/expenses` (validate description non-empty, amount_cents a positive integer, category one of the allowed set, spent_at a valid date) and `GET /api/expenses` (newest first, simple pagination with `limit`/`offset`). Return 400 with a JSON error body on invalid input. Tests for happy path and each validation error.
**Definition of done:** All endpoint tests pass; validation errors match the pattern in `CONVENTIONS.md`.

### 7. API: update and delete an expense
**Branch:** `feature/007-update-delete-expense` · **Complexity:** M
`PUT /api/expenses/:id` with the same validation as create, `DELETE /api/expenses/:id`. Return 404 with a JSON body for a missing id. Tests for happy paths, 404s, and validation.
**Definition of done:** All endpoint tests pass; no code duplicated between create and update validation.

### 8. UI: expense list page
**Branch:** `feature/008-expense-list` · **Complexity:** M
Build the list page: fetch from `GET /api/expenses`, show description, amount formatted as currency, category, and date. Show a friendly empty state when there are no expenses, and an error state when the API is unreachable. Mock the API in tests.
**Definition of done:** Empty and error states render; a test asserts the fetched rows appear formatted.

### 9. UI: add-expense form
**Branch:** `feature/009-add-expense-form` · **Complexity:** M
Form with description, amount, category dropdown, and date (defaulting to today). Submit posts to the API, then refreshes the list. Show the API's validation messages inline, field by field.
**Definition of done:** A test submits a valid expense and sees it in the list; a test submits an empty description and sees the inline error.

## Phase 3: Categories and totals

### 10. Schema + API: fixed categories
**Branch:** `feature/010-categories` · **Complexity:** S
Migration `002_categories.sql` plus `GET /api/categories` returning the allowed set (Groceries, Dining, Transport, Housing, Health, Fun, Other). The create/update endpoints and the form dropdown both source the list from here, no duplicated lists.
**Definition of done:** One test asserts the API and form use the same category set.

### 11. UI: filter and total bar
**Branch:** `feature/011-filter-total` · **Complexity:** M
Filter the list by category and by month. Show a total of the currently filtered expenses, computed from integer cents and formatted once in one shared helper. Tests cover filtering by category and the total for a mixed set of expenses.
**Definition of done:** Total is always correct for every filter combination tested.

### 12. API: monthly summary endpoint
**Branch:** `feature/012-monthly-summary` · **Complexity:** M
`GET /api/summary?month=YYYY-MM` returns total, count, and per-category totals for that month. Compute totals in SQL, not in JS. Tests cover a month with mixed categories and an empty month.
**Definition of done:** Empty month returns zeros, not an error.

## Phase 4: Polish and process drills

### 13. UI: summary page with a simple category breakdown
**Branch:** `feature/013-summary-page` · **Complexity:** M
A second page showing the month's total, count, and a plain CSS horizontal bar per category (width proportional to the total). Link it from the list page.
**Definition of done:** Bars render with proportional widths for a known fixture; page works on a phone-width viewport.

### 14. Docs: README and API reference
**Branch:** `feature/014-docs` · **Complexity:** S
README with setup, scripts, and branch/PR process. API reference table for the five endpoints. Written to a new dev joining the team.
**Definition of done:** A teammate can clone and run the app from the README alone.

### 15. Hotfix drill: expense amounts saved without cents
**Branch:** `hotfix/015-amount-rounding` · **Complexity:** M
Plant this with the class: users report expenses entered as 12.50 are stored as 13. Trace it to the form sending dollars and the API expecting cents. Fix in the form layer with a clear conversion, add a regression test that enters 12.50 and asserts 1250 is stored, then follow the hotfix flow into `develop` and forward to `main`.
**Definition of done:** Regression test passes; the class followed the hotfix branch and review flow.

### 16. Hotfix drill: list endpoint crashes on bad month filter
**Branch:** `hotfix/016-month-filter-crash` · **Complexity:** M
Second planted bug: `GET /api/expenses?month=abc` returns a 500 instead of a 400. Fix with input validation, add a regression test, and contrast this with issue 15: same gate, but a hotfix branch and a smaller diff.
**Definition of done:** Bad month returns 400; regression test passes.

### 17. Refactor: shared validation module
**Branch:** `feature/017-shared-validation` · **Complexity:** L (human-led)
Create and delete validation has drifted (issue 7 duplication). Extract a shared `validateExpense` module, use it in both routes, and keep behavior identical. This is the deliberate human-led issue: discuss the design in the review before the agent refactors.
**Definition of done:** All existing tests pass unchanged; route files shrink; the diff is refactor-only with no behavior change.

### 18. Capstone: CSV export
**Branch:** `feature/018-csv-export` · **Complexity:** L (human-led)
Download button on the list page that exports the current filtered set as CSV (the same example ticket shown in the training deck, now for real). Decide as a team: client-side generation or an API endpoint; write the decision in the ticket before assigning.
**Definition of done:** CSV of filtered expenses downloads and opens correctly in a spreadsheet app, including a description containing a comma or quote.

---

## Suggested session plan

- Session 1: issues 1-4 (each pair or attendee takes one; agents assigned, humans review).
- Session 2: issues 5-9, the core loop repeated until it feels routine.
- Session 3: issues 10-14.
- Session 4: hotfix drills 15-16, then 17-18 as the capstone review.

## Delegation mapping

- Issues 1, 2, 5, 10, 14: **delegate freely** (agent solo, human gate).
- Issues 3, 4, 6-13, 15, 16: **agent with one steer** (expect a PR comment round).
- Issues 17, 18: **human-led**, agent assist. Architecture and breaking decisions stay with people.
