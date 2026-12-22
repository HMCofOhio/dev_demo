#!/usr/bin/env bash
# Create the 18 backlog issues in a GitLab project tracker.
#
# Option A (glab/GitLab CLI, preferred):
#   glab auth login
#   ./scripts/create_gitlab_issues.sh
#
# Option B (API token):
#   GITLAB_TOKEN=glpat-... GITLAB_PROJECT=hcervantes%2Fdev_agent_training \
#     ./scripts/create_gitlab_issues.sh
#
# GITLAB_PROJECT is the URL-encoded project path (slashes as %2F).
set -euo pipefail

DIR="$(cd "$(dirname "$0")/../issues" && pwd)"

if command -v glab >/dev/null 2>&1; then
  for f in "$DIR"/*.md; do
    title=$(head -n1 "$f" | sed 's/^# [0-9]*: //')
    labels=$(grep -m1 '^\*\*Labels:\*\*' "$f" | sed 's/^\*\*Labels:\*\* //')
    glab issue create --title "$title" --description "$(tail -n +4 "$f")" --label "$labels"
  done
  echo "Created 18 issues via glab."
  exit 0
fi

if [ -z "${GITLAB_TOKEN:-}" ] || [ -z "${GITLAB_PROJECT:-}" ]; then
  echo "Install glab, or set GITLAB_TOKEN and GITLAB_PROJECT. See the header of this script." >&2
  exit 1
fi

for f in "$DIR"/*.md; do
  title=$(head -n1 "$f" | sed 's/^# [0-9]*: //')
  labels=$(grep -m1 '^\*\*Labels:\*\*' "$f" | sed 's/^\*\*Labels:\*\* //')
  jq -n --arg t "$title" --arg d "$(tail -n +4 "$f")" --arg l "$labels" \
    '{title: $t, description: $d, labels: ($l | split(","))}' > /tmp/issue.json
  curl --silent --show-error --fail \
    --header "PRIVATE-TOKEN: $GITLAB_TOKEN" \
    --header "Content-Type: application/json" \
    --data @/tmp/issue.json \
    "https://gitlab.com/api/v4/projects/$GITLAB_PROJECT/issues" > /dev/null
  echo "Created: $title"
done
echo "Created 18 issues via the GitLab API."
