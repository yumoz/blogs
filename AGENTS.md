# AGENTS.md — 项目协作约定

## 项目简介

`yumoz` 个人技术博客，基于 **MkDocs + Material for MkDocs** 构建为静态站点，托管在 GitHub Pages。

- 线上地址：<https://yumoz.github.io/blogs/>
- 源码仓库：<https://github.com/yumoz/blogs>（`main` 分支）
- 内容主题：C/C++、Linux 系统编程、CMake、VS/VS Code 工具配置与博客搭建记录
- 关键特性：简体中文界面、浅/深色跟随系统、jieba 中文分词搜索、代码高亮与复制、本地自托管 Mermaid

## 目录结构

| 路径 | 作用 | 是否入库 |
|---|---|---|
| `mkdocs.yml` | 站点配置：主题、`nav`、`exclude_docs`、搜索插件、Markdown 扩展、`extra_css`/`extra_javascript` | 是 |
| `requirements.txt` | 构建依赖锁定：`mkdocs-material==9.8.3`、`mkdocs-redirects==1.2.3`、`jieba==0.42.1` | 是 |
| `docs/` | 内容源目录：Markdown 笔记与图片/样式/脚本素材 | 是 |
| `docs/index.md`、`docs/about.md` | 首页与关于页 | 是 |
| `docs/notes/` | 软件开发笔记：`index.md` 总览 + `01-*.md` ~ `07-*.md` + `_template.md` 模板 | 是 |
| `docs/cmake/` | CMake 笔记：`01-macros.md`、`02-variables.md` | 是 |
| `docs/tutorial/` | 教程：`01-deploy-to-github-pages.md` | 是 |
| `docs/assets/` | 图片（`images/notes/`、`images/cmake/`）、`stylesheets/extra.css`、`javascripts/mermaid.min.js` | 是 |
| `scripts/publish.sh` | 写完笔记后的一键预检、提交与推送脚本（见下文） | 是 |
| `.github/workflows/deploy.yml` | push `main` 后执行 `mkdocs gh-deploy --force` 发布到 `gh-pages` | 是 |
| `AGENTS.md`、`README.md` | 协作约定与使用说明 | 是 |
| `site/` | MkDocs 构建产物（当前 13 个正式页面），可随时删除重建 | 否（`.gitignore` 忽略） |
| `.venv/` | 本地 Python 虚拟环境，含 `mkdocs` 1.6.1 | 否 |
| `.workbuddy/` | 工作区日志数据 | 不提交 |

## 构建与部署链路

```text
docs/ + mkdocs.yml + requirements.txt
    │  scripts/publish.sh（预检 + mkdocs build --strict --clean + commit + push）
    ▼
main 分支 ──► GitHub Actions (.github/workflows/deploy.yml)
                  │  mkdocs gh-deploy --force
                  ▼
             gh-pages 分支 ──► GitHub Pages
```

本地预览：`mkdocs serve`；本地严格构建：`mkdocs build --strict --clean`。
**不要手动编辑或提交 `site/`**，也不要直接推送 `gh-pages`；线上部署完全由 CI 负责。

## 发布脚本

`scripts/publish.sh` 用于写完笔记后一次性完成校验与提交：

```bash
./scripts/publish.sh "docs: 新增 xxx 笔记"

# 代理异常或需走本机代理时（启用 HTTP/1.1）
GIT_PROXY=http://127.0.0.1:7890 ./scripts/publish.sh "docs: 新增 xxx 笔记"
```

脚本行为：

1. 预检 `docs/` 下所有未排除的 `.md` 是否已在 `mkdocs.yml` 的 `nav` 登记，漏登则报错退出；
2. 执行 `.venv/bin/mkdocs build --strict --clean`，构建失败即中止；
3. 仅 `git add -- docs mkdocs.yml`，暂存区为空则跳过提交；
4. `git commit -m "<参数>"` 并 `git push origin main`；
5. 不提交 `site/`、不碰 `gh-pages`、不替代 CI 部署。

## 写作与命名约定

- **文件命名**：`docs/<分类>/<两位序号>-<英文短名>.md`，序号在各类别内独立顺延（当前 notes `01~07`、cmake `01~02`、tutorial `01`）；目录与文件名一律英文小写连字符。
- **标题序号**：front matter `title`、正文首个 H1、`mkdocs.yml` 的 `nav` 标签、总览页与首页链接文字统一使用 `NN <原标题>` 格式（如 `01 L03 信号与线程`），且 `title` 与首个 H1 保持一致。
- **登记导航**：新增笔记必须复制 `docs/notes/_template.md` 并在 `mkdocs.yml` 的 `nav` 中添加一行，否则不会出现在导航；`_template.md` 已由 `exclude_docs` 排除，不生成页面。
- **图片**：放 `docs/assets/images/notes/`（或 `cmake/`），正文用相对路径 `../assets/images/notes/xxx.png` 引用。
- **提交风格**： Conventional Commits 前缀，如 `docs:`、`feat:`、`fix:`、`chore:`（中文说明）。

## 注意事项

- `mkdocs.yml` 中已移除全部 `redirect_maps` 旧链接跳转配置；`requirements.txt` 仍保留 `mkdocs-redirects==1.2.3` 依赖但当前未启用，如需彻底清理可一并移除。
- 修改 `docs/` 或 `mkdocs.yml` 后若本地 `site/` 出现残留旧页面，使用 `mkdocs build --strict --clean` 清空重建即可。
