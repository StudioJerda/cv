#!/bin/bash
# Run this in Claude Code to push the CV to GitHub Pages
# Usage: bash deploy.sh YOUR_GITHUB_USERNAME

USERNAME=${1:-"jeroenreijnen"}
REPO="cv"

echo "→ Initialising git..."
cd /home/claude/cv-github
git init
git add .
git commit -m "Initial CV — Zammad Sales Manager application"

echo "→ Creating GitHub repo and pushing..."
gh repo create $USERNAME/$REPO --public --description "Jeroen Reijnen — CV 2026" --push --source .

echo "→ Enabling GitHub Pages..."
gh api repos/$USERNAME/$REPO/pages \
  --method POST \
  --field source='{"branch":"main","path":"/"}' \
  2>/dev/null || echo "(Pages may already be enabled via Actions workflow)"

echo ""
echo "✅ Done! Live in ~60 seconds at:"
echo "   https://$USERNAME.github.io/$REPO"
