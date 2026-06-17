#!/usr/bin/env bash
set -euo pipefail

repo_name="${1:-la-montagne-sunlight-simulator}"
homepage_path="la-montagne.html"

cd "$(dirname "$0")"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh is required. Install GitHub CLI first." >&2
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "GitHub CLI is not authenticated." >&2
  echo "Run: gh auth login -h github.com" >&2
  exit 1
fi

if [[ ! -d .git ]]; then
  git init
fi

if [[ -n "$(git status --short)" ]]; then
  git add .
  git commit -m "feat: publish La Montagne sunlight simulator"
fi

if git remote get-url origin >/dev/null 2>&1; then
  git push -u origin main
else
  gh repo create "$repo_name" \
    --public \
    --description "La Montagne rough sunlight simulator" \
    --source=. \
    --remote=origin \
    --push
fi

owner_repo="$(gh repo view --json nameWithOwner -q .nameWithOwner)"
pages_payload='{"source":{"branch":"main","path":"/"}}'

if gh api "repos/${owner_repo}/pages" >/dev/null 2>&1; then
  printf '%s' "$pages_payload" | gh api --method PUT "repos/${owner_repo}/pages" --input - >/dev/null
else
  printf '%s' "$pages_payload" | gh api --method POST "repos/${owner_repo}/pages" --input - >/dev/null
fi

pages_url="https://${owner_repo%%/*}.github.io/${owner_repo#*/}/${homepage_path}"
gh repo edit --homepage "$pages_url" >/dev/null

echo "GitHub Pages requested."
echo "It can take a minute or two to publish."
echo "$pages_url"
