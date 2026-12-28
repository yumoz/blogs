#!/usr/bin/env bash
# 写完笔记后的一键校验、提交与推送脚本
# 用法：
#   ./scripts/publish.sh "docs: 新增 xxx 笔记"
#   GIT_PROXY=http://127.0.0.1:7890 ./scripts/publish.sh "docs: 新增 xxx 笔记"
#
# 说明：只提交 docs/ 与 mkdocs.yml 源文件，不提交 site/ 构建产物；
#       线上部署由 GitHub Actions 在 push main 后自动完成。

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

MSG="${1:-}"
if [[ -z "$MSG" ]]; then
  echo "用法: $0 \"<commit message>\"" >&2
  exit 2
fi

MKDOCS=".venv/bin/mkdocs"
if [[ ! -x "$MKDOCS" ]]; then
  echo "错误: 未找到 $MKDOCS，请先执行: python -m venv .venv && .venv/bin/pip install -r requirements.txt" >&2
  exit 1
fi

# 1. 预检：除 exclude_docs 排除项外，所有 .md 必须登记在 mkdocs.yml 的 nav 中
python3 - <<'PY'
import pathlib
import re
import sys

root = pathlib.Path.cwd()
cfg = (root / "mkdocs.yml").read_text(encoding="utf-8")

# 提取 exclude_docs 块中列出的文件
excluded = set()
m_ex = re.search(r"^exclude_docs:\s*\|\s*\n((?:[ \t]+.*\n)*)", cfg, re.M)
if m_ex:
    for line in m_ex.group(1).splitlines():
        item = line.strip()
        if item:
            excluded.add(item)

# 提取 nav 段中登记的所有 .md 路径
m_nav = re.search(r"^nav:\s*\n(.*?)(?=^[a-zA-Z_]+:|\Z)", cfg, re.M | re.S)
nav_paths = set(re.findall(r"([A-Za-z0-9_./-]+\.md)", m_nav.group(1))) if m_nav else set()

missing = []
for md in sorted((root / "docs").rglob("*.md")):
    rel = md.relative_to(root / "docs").as_posix()
    if rel in excluded or rel.startswith("assets/"):
        continue
    if rel not in nav_paths:
        missing.append(rel)

if missing:
    print("错误: 以下笔记未登记在 mkdocs.yml 的 nav 中，不会出现在导航：", file=sys.stderr)
    for item in missing:
        print(f"  - docs/{item}", file=sys.stderr)
    sys.exit(1)
print("预检通过: 所有笔记均已登记在 nav")
PY

# 2. 严格构建并清空旧产物，失败即中止
"$MKDOCS" build --strict --clean

# 3. 只暂存源文件，避免把 site/ 或 .workbuddy/ 一起提交
git add -- docs mkdocs.yml

if git diff --cached --quiet; then
  echo "没有需要提交的改动，已跳过 commit 与 push。"
  exit 0
fi

git commit -m "$MSG"

# 4. 推送；设置 GIT_PROXY 时显式走指定代理 + HTTP/1.1，规避代理 tunnel 502
if [[ -n "${GIT_PROXY:-}" ]]; then
  env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY \
    git -c http.proxy="$GIT_PROXY" -c https.proxy="$GIT_PROXY" \
    -c http.version=HTTP/1.1 push origin main
else
  git -c http.version=HTTP/1.1 push origin main
fi

echo "完成: 已推送到 main，GitHub Actions 将自动部署到 GitHub Pages。"
