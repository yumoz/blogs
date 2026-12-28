# AGENTS.md

`yumoz` 个人技术博客：MkDocs + Material 静态站点，线上 <https://yumoz.github.io/blogs/>。

## 项目结构

- `docs/`：内容源。`notes/`（软件开发笔记 01~07）、`cmake/`（01~02）、`tutorial/`（01）、`assets/`（图片、样式与脚本）；`index.md`、`about.md` 为入口页
- `mkdocs.yml`：站点配置与导航；`requirements.txt`：构建依赖
- `scripts/publish.sh`：写完笔记后一键校验、提交、推送
- `.github/workflows/deploy.yml`：push `main` 后自动部署到 GitHub Pages
- `site/`：构建产物，已被 `.gitignore` 忽略，勿手改或提交

## 发布

```bash
./scripts/publish.sh "docs: 新增 xxx 笔记"
```

脚本会校验笔记已在 `nav` 登记、执行严格构建，然后只提交 `docs/` 与 `mkdocs.yml` 并推送；线上部署由 CI 完成。

## 约定

- 文件名 `NN-英文短名.md`，显示标题 `NN <原标题>`；新增笔记需登记 `mkdocs.yml` 的 `nav`
- 模板 `docs/notes/_template.md` 不参与构建；图片放 `docs/assets/images/`，用相对路径引用
