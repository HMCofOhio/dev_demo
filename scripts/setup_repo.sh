#!/usr/bin/env bash
# Bootstrap the dev_agent_training repo and push to GitHub.
# Run from the repo root:
#   ./scripts/setup_repo.sh git@github.com:hcervantes/dev_agent_training.git
set -euo pipefail

REMOTE="${1:?Usage: setup_repo.sh <git-remote-url>}"
BRANCH="${2:-main}"

git init -b "$BRANCH"
git add .
git commit -m "chore: scaffold TeamExpense training repo (docs, backlog issues)"
git branch develop
git remote add origin "$REMOTE"
git push -u origin "$BRANCH" develop

cat <<'EOF'

Repo pushed with main + develop.
Next, on GitHub: Settings -> Branches -> Add rule for both branches:
  - Require pull request before merging (1 approval)
  - Require status checks to pass (after issue #003 lands)
  - Do NOT allow bypassing the above
Then: Settings -> Copilot -> allow Copilot coding agent for this repo.
EOF
