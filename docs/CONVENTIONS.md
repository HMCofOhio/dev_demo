# Conventions

Agents and humans follow the same rules. Point every agent session at this file.

## Branches and commits

- Branch from `develop`: `feature/NNN-slug`, `hotfix/NNN-slug` (NNN = issue number).
- Conventional commits: `feat:`, `fix:`, `test:`, `docs:`, `refactor:`, `chore:`.
- One issue per branch and per PR. Keep diffs small enough to read in one sitting.

## Validation error pattern (all API routes)

Errors return `400` (or `404` for a missing id) with this exact JSON body:

```json
{ "error": { "code": "validation_error", "field": "amount_cents", "message": "must be a positive integer" } }
```

- `field` names the offending field, or is `"general"` for cross-field errors.
- Never leak stack traces or SQL errors to the client.

## Money

- Store amounts as integer cents, `amount_cents`, never floating point.
- Format for display in one shared client helper only.

## Tests

- Vitest on the server, React Testing Library on the client.
- Every bug fix adds a regression test that fails without the fix.
- Mock the API in client tests; never hit a real server from tests.
- Happy path plus each validation error for endpoints; empty and error states for UI.

## Definition of done

- Tests pass, CI green, no lint errors.
- No new dependency without a note in the ticket explaining why.
- Docs updated when behavior or setup changes.
- Human review done; the human who tested merges.

## Agent PRs

- Label agent-authored PRs with `agent` (and the agent's name in the description).
- Keep the session log link in the PR description.
- If a session drifts, take over the branch rather than pushing the agent through it.
