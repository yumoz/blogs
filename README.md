# yumoz 博客系统

基于 [MkDocs](https://www.mkdocs.org/) + [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/) 的个人技术博客。

- 线上地址：<https://yumoz.github.io/blogs/>
- 源码仓库：<https://github.com/yumoz/blogs>（`main` 分支）

## 特性

- 简体中文界面，浅色 / 深色模式跟随系统并自动切换
- 中文分词搜索（jieba）
- 左侧导航按分类折叠，分组带总览页
- 代码高亮与一键复制、Mermaid 图表（本地自托管脚本）
- 推送到 `main` 自动构建并发布到 GitHub Pages

## 目录结构

```text
.
├── mkdocs.yml              # 站点与主题配置（Material、中文搜索、旧链接重定向）
├── requirements.txt        # 构建依赖（锁定版本）
├── docs/
│   ├── index.md            # 首页
│   ├── about.md            # 关于
│   ├── tutorial/           # 教程
│   ├── notes/              # 软件开发笔记：index.md 总览 + 01~07 编号笔记 + _template.md 模板
│   ├── cmake/              # CMake 笔记：01-macros.md、02-variables.md
│   └── assets/             # 图片、样式、脚本（mermaid 本地自托管）
└── .github/workflows/deploy.yml  # push main 后自动构建并发布到 gh-pages
```

## 本地开发

```bash
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt

mkdocs serve                     # 预览 http://127.0.0.1:8000/blogs/
mkdocs build --strict            # 严格模式构建到 site/
```

## 写文章

1. 复制空白模板：`cp docs/notes/_template.md docs/notes/08-<英文名>.md`（序号顺延，文件名小写连字符、尽量简短直白；`docs/cmake/` 等同理），把 front matter 的 `title:` 和 H1 改成真正的标题；
2. 图片放到 `docs/assets/images/notes/`，正文用相对路径引用 `../assets/images/notes/xxx.png`；
3. 在 `mkdocs.yml` 的 `nav` 中登记，否则文章不会出现在导航里；
4. 需要旧地址跳转时，在 `mkdocs.yml` 的 `plugins.redirects.redirect_maps` 里加一条映射。

模板 `docs/notes/_template.md` 已通过 `exclude_docs` 排除，不会被构建成页面。

## 部署

推送到 `main` 后由 GitHub Actions 自动执行 `mkdocs gh-deploy --force`，把构建产物推到 `gh-pages` 分支。

GitHub 仓库需要保持以下设置：`Settings → Pages → Source = Deploy from a branch`，分支选 `gh-pages`、目录选 `/ (root)`。
