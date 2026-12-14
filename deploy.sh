#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
for cmd in gh git; do command -v "$cmd" >/dev/null || { echo "Install $cmd first." >&2; exit 1; }; done
gh auth status >/dev/null 2>&1 || { echo 'Run gh auth login first.' >&2; exit 1; }
owner=$(gh api user --jq .login)
repo=${1:-chongqing-trip}
[[ "$repo" =~ ^[A-Za-z0-9._-]+$ ]] || { echo 'Invalid repository name.' >&2; exit 1; }
full="$owner/$repo"
printf 'This will create PUBLIC repository %s and publish your itinerary, including exact trip dates, flights and accommodation. The theatre order reference is removed.\n' "$full"
read -r -p 'Type PUBLIC to proceed: ' approval
[[ "$approval" == PUBLIC ]] || { echo 'Cancelled.'; exit 1; }
if gh repo view "$full" >/dev/null 2>&1; then echo 'Repository already exists; refusing to overwrite it. Pick a new name as an argument.' >&2; exit 1; fi
if [[ -e .git ]]; then echo 'Use a fresh extracted directory to avoid modifying an existing Git repository.' >&2; exit 1; fi
git init -b main
git add index.html manifest.webmanifest sw.js assets README.md .nojekyll
git commit -m 'Initial Chongqing trip PWA'
gh auth setup-git
gh repo create "$full" --public --description 'Bilingual Chongqing travel companion PWA' --source=. --remote=origin --push
gh api --method POST "repos/$full/pages" --input - <<'JSON'
{"source":{"branch":"main","path":"/"},"build_type":"legacy"}
JSON
printf '\nRepository: https://github.com/%s\nPages URL (once GitHub builds it): https://%s.github.io/%s/\n' "$full" "$owner" "$repo"
