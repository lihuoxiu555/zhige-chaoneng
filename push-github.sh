#!/bin/sh
set -eu
cd "$(dirname "$0")"

cp prototype/index.html index.html
git add prototype/index.html index.html README.md
git diff --cached --quiet || git -c user.name="lihuoxiu555" -c user.email="lihuoxiu555@users.noreply.github.com" \
  commit -m "Update battery card: add 我的电池 and remove package remaining days."

if command -v gh >/dev/null 2>&1; then
  if ! git rev-parse --verify origin/main >/dev/null 2>&1; then
    gh repo create zhige-chaoneng --public --source=. --remote=origin --push
  else
    git push -u origin main
  fi
  gh api "repos/lihuoxiu555/zhige-chaoneng/pages" -X POST \
    -f "source[branch]=main" -f "source[path]=/" 2>/dev/null || true
else
  git push -u origin main
fi

echo ""
echo "仓库: https://github.com/lihuoxiu555/zhige-chaoneng"
echo "在线预览: https://lihuoxiu555.github.io/zhige-chaoneng/"
