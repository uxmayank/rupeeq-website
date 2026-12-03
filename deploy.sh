#!/bin/sh
# Commit everything and push to GitHub Pages (https://uxmayank.github.io/rupeeq-website/)
cd "$(dirname "$0")" || exit 1
git add -A
if git diff --cached --quiet; then echo "Nothing to deploy"; exit 0; fi
git commit -q -m "${1:-Update website}"
git push -q && echo "Pushed. Live in ~1 min: https://uxmayank.github.io/rupeeq-website/"
