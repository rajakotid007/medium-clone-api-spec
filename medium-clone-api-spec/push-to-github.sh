#!/bin/bash
USERNAME=${1:-"rajakotid007"}
REPO="medium-clone-api-spec"
echo "Pushing $REPO to GitHub..."
git init
git add .
git commit -m "feat: Medium clone API spec — OpenAPI 3.1, Playwright E2E, Astro docs, 100+ implementations"
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$USERNAME/$REPO.git"
git push -u origin main
echo "Live at: https://github.com/$USERNAME/$REPO"
