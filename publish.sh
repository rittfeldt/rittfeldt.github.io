#!/bin/zsh
# Commits and pushes the site. GitHub Pages publishes https://rittfeldt.github.io/ from main.
#
# Usage: ./publish.sh ["commit message"]
set -euo pipefail
cd "${0:A:h}"

# Template and snippets are meant to keep their placeholders; published pages must not.
if grep -rl "{{" --include='*.html' --include='*.css' --exclude-dir=_template --exclude-dir=_snippets .; then
  echo "Placeholders ({{…}}) left in the files above – fill them in first." >&2
  exit 1
fi

git add -A
if git diff --cached --quiet; then
  echo "Nothing to publish."
else
  git commit -q -m "${1:-Update support and privacy pages}"
fi
git push -q origin main
echo "Published to https://rittfeldt.github.io/ (Pages can take a minute or two to update)."
