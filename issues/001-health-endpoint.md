# 001: Set up the Express server with a health endpoint

**Labels:** phase-1,complexity-S,agent-solo
**Suggested branch:** `feature/001-health-endpoint`

## Goal
Create a runnable `/server` with Express and one route: `GET /api/health` returns `{ "status": "ok" }`.

## Scope
- In scope: `/server` folder, Express app, npm scripts `dev` and `test`, one smoke test.
- Out of scope: database, migrations, any other routes.

## Constraints
- Follow docs/CONVENTIONS.md (commit style, test style).
- No extra dependencies beyond express, vitest, and a supertest-style helper if needed.

## Tests
Boots the app and asserts `GET /api/health` returns 200 with `{ "status": "ok" }`.

## Definition of done
- `npm run dev` starts the server; the smoke test passes; no lint errors.
- Reviewer: clone the branch, run it, hit the endpoint yourself before approving.
