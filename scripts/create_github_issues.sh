#!/usr/bin/env bash
# scripts/create_github_issues.sh
set -euo pipefail

DIR="$(cd "$(dirname "$0")/../issues" && pwd)"
REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)

# Labels must exist before issues reference them
for l in phase-1 phase-2 phase-3 phase-4 complexity-S complexity-M complexity-L agent-solo agent-with-steer human-led; do
  gh label create "$l" --repo "$REPO" --color 0F766E --force >/dev/null 2>&1 || true
done

for f in "$DIR"/*.md; do
  title=$(head -n1 "$f" | sed 's/^# [0-9]*: //')
  labels=$(grep -m1 '^\*\*Labels:\*\*' "$f" | sed 's/^\*\*Labels:\*\* //' | tr -d ' ')
  gh issue create \
    --repo "$REPO" \
    --title "$title" \
    --body "$(tail -n +4 "$f")" \
    --label "$labels"
done
echo "Created 18 issues in GitHub Issues."
