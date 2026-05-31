#!/usr/bin/env bash
# Bootstrap the private Ashley-Agent-V1 repo from this staged scaffold.
# Run locally on the MacBook control station (needs `gh` authenticated).
set -euo pipefail

REPO_NAME="Ashley-Agent-V1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$(dirname "$SCRIPT_DIR")"          # the ashley-agent-v1/ folder

command -v gh >/dev/null || { echo "error: gh CLI not found"; exit 1; }

OWNER="$(gh api user --jq .login)"
if gh repo view "$OWNER/$REPO_NAME" >/dev/null 2>&1; then
  echo "error: $OWNER/$REPO_NAME already exists — aborting to avoid clobber"; exit 1
fi

echo "Creating private repo $OWNER/$REPO_NAME ..."
gh repo create "$REPO_NAME" --private --confirm >/dev/null

WORK="$(mktemp -d)"
git clone "https://github.com/$OWNER/$REPO_NAME.git" "$WORK/$REPO_NAME"

echo "Transplanting scaffold (excluding this bootstrap script) ..."
rsync -av \
  --exclude 'scripts/bootstrap-repo.sh' \
  --exclude '.git' \
  "$SRC_DIR"/ "$WORK/$REPO_NAME"/

cd "$WORK/$REPO_NAME"
git add -A
git commit -m "Seed control/ops repo from scaffold

Charter, roadmap, runbooks, capability spec, redacted snapshot policy, and
durable memory for Ashley Agent v1 (the Hermes chief-of-staff on the Mac Studio)."
git push -u origin main

echo
echo "Done. $OWNER/$REPO_NAME is live (private)."
echo "Next: run /gsd:new-project in the new repo, then start Part A (harden Claude Code)."
echo "You can now delete the ashley-agent-v1/ folder from the portfolio repo."
