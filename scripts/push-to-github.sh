#!/usr/bin/env bash
set -Eeuo pipefail

REPOSITORY="wazimBadsha/365-days-content-studio"
REMOTE="https://github.com/${REPOSITORY}.git"
BRANCH="main"
SOURCE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK_DIR="$(mktemp -d "365-days-content-studio-push.XXXXXX")"
CHECKOUT="${WORK_DIR}/repo"

cleanup() { rm -rf "$WORK_DIR"; }
trap cleanup EXIT

command -v git >/dev/null 2>&1 || { echo "ERROR: git is required." >&2; exit 1; }
command -v rsync >/dev/null 2>&1 || { echo "ERROR: rsync is required (available by default on macOS)." >&2; exit 1; }

if command -v gh >/dev/null 2>&1; then
  gh auth status >/dev/null 2>&1 || {
    echo "ERROR: GitHub CLI is installed but not authenticated. Run: gh auth login" >&2
    exit 1
  }
  gh auth setup-git >/dev/null 2>&1 || true
fi

echo "Cloning ${REPOSITORY} (${BRANCH})..."
git clone --branch "$BRANCH" --single-branch "$REMOTE" "$CHECKOUT"

echo "Syncing application source and assets..."
rsync -a --delete \
  --exclude='/.git/' \
  --exclude='/.grok/' \
  --exclude='/.vercel/' \
  --exclude='/.tanstack/' \
  --exclude='/node_modules/' \
  --exclude='/.venv/' \
  --exclude='/__pycache__/' \
  --exclude='/.DS_Store' \
  --exclude='/.env' \
  --exclude='/.env.*' \
  --exclude='**/.env' \
  --exclude='**/.env.*' \
  --exclude='/screenshots/' \
  "$SOURCE_ROOT/" "$CHECKOUT/"

cd "$CHECKOUT"
if git status --short --untracked-files=all | grep -E '(^|[[:space:]])([^[:space:]]*/)?\.env($|\.)' >/dev/null; then
  echo "ERROR: an environment file appears in the staged workspace; refusing to continue." >&2
  exit 1
fi

git add -A
if git diff --cached --quiet; then
  echo "No changes detected; repository is already in sync."
  exit 0
fi

echo "Files queued: $(git diff --cached --name-only | wc -l | tr -d ' ')"
git diff --cached --stat

git -c user.name="Muhammed Badhusha K" \
    -c user.email="41858648+wazimBadsha@users.noreply.github.com" \
    commit -m "chore: import complete Meridian 365 content studio"

echo "Pushing to origin/${BRANCH}..."
git push origin "HEAD:${BRANCH}"
echo "SUCCESS: ${REPOSITORY} is synced to the local workspace."
echo "Latest commit: $(git rev-parse --short HEAD)"
