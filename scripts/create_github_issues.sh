#!/usr/bin/env bash
# scripts/create_github_issues.sh
# Requires: gh CLI authenticated (gh auth login) and run from the repo root.
set -euo pipefail

DIR="$(cd "$(dirname "$0")/../issues" && pwd)"

for f in "$DIR"/*.md; do
  title=$(head -n1 "$f" | sed 's/^# [0-9]*: //')
  labels=$(grep -m1 '^\*\*Labels:\*\*' "$f" | sed 's/^\*\*Labels:\*\* //' | tr -d ' ')
  gh issue create \
    --repo "$(gh repo view --json nameWithOwner -q .nameWithOwner)" \
    --title "$title" \
    --body "$(tail -n +4 "$f")" \
    --label "$labels"
done
echo "Created 18 issues in GitHub Issues."
