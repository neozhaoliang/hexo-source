
#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"

# Validate plugin data.
node -e "require('./node_modules/hexo-filter-emoji/emojis.json')"

# Commit changes.
git add .

if ! git diff --cached --quiet; then
    git commit -m "save"
fi

# Push source code.
git push

# Generate website.
hexo g

# Copy ads.txt.
cp ads.txt public/

# Deploy website.
hexo d

echo "Successfully deployed!"
