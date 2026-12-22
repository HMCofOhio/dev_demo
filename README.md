# TeamExpense: AI Agents on the Dev Team

Sample project for the training session **"AI Agents on the Dev Team: GitOps-First Development"**.
The class builds a small expense tracker together, issue by issue. AI agents do the branching,
committing, and PRs. Humans do the code review, the testing, and the merge.

## How we work (the three agreements)

1. **Agents branch, humans merge.** No agent-authored change reaches `develop` without human
   code review and testing.
2. **Tickets before sessions.** We assign well-scoped issues, not vague asks, and we iterate
   on the PR.
3. **Small, labeled, auditable.** One task per PR, agent work labeled, session logs kept.

## Branching model

```
main (protected, release only)
  └── develop (protected; integration branch)
        └── feature/NNN-slug   (new work)
        └── hotfix/NNN-slug    (urgent fixes)
```

- Work targets `develop`. `main` receives tagged releases and hotfix-forward merges.
- Branch names come from the issue: `feature/006-create-list-expenses`, `hotfix/015-amount-rounding`.
- Every change needs a passing pipeline and at least one human approval. Agents never merge.

## What we build

A personal expense tracker: React (Vite) client, Express API, SQLite storage, CI on every PR/MR.
The backlog lives in [`issues/`](issues/) and mirrors the tracker issues. See
[`BACKLOG.md`](BACKLOG.md) for the full plan and session schedule.

## Repo layout (what exists now, what you build)

```
/issues        the 18 backlog issues, ready for the tracker
/docs          CONVENTIONS.md, TICKET_TEMPLATE.md
/scripts       helper scripts (issue import, repo bootstrap)
/client        <- you build this in issue #2
/server        <- you build this in issues #1, #4-#7
/.gitlab-ci.yml or .github/workflows/ci.yml   <- you build this in issue #3
```

The scaffold is deliberately minimal: issues #1-#4 ARE the setup work, assigned to the class
or to agents as the first training exercise.

## Getting started (after issue #1 lands)

```bash
npm install && npm run dev      # server (then client, once issue #2 lands)
npm test                        # Vitest
```

## Assigning work to agents

- **GitHub Copilot coding agent:** open the issue, Assignees -> Copilot, add a one-line hint
  (files to look at, pattern to follow).
- **GitLab Duo:** assign the issue to Duo Developer Flow if enabled for the group.
- **Chat agents:** point the agent at the issue file in `/issues` and the conventions in `/docs`.

Review the resulting PR/MR exactly as you would a teammate's: read the diff, run it, test it,
then merge.
