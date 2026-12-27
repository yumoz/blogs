# yumoz 博客系统

基于 [MkDocs](https://www.mkdocs.org/) + [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/) 的个人技术博客。

- 线上地址：<https://yumoz.github.io/blogs/>
- 源码仓库：<https://github.com/yumoz/blogs>（`main` 分支）

## 目录结构

```text
.
├── mkdocs.yml              # 站点与主题配置（Material、中文搜索、旧链接重定向）
├── requirements.txt        # 构建依赖（锁定版本）
├── docs/
│   ├── index.md            # 首页
│   ├── about.md            # 关于
│   ├── tutorial/           # 教程
│   ├── notes/              # 软件开发笔记
│   ├── cmake/              # CMake 笔记
│   └── assets/             # 图片、样式、脚本（mermaid 本地自托管）
└── .github/workflows/deploy.yml  # push main 后自动构建并发布到 gh-pages
```

## 本地开发

```bash
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt

mkdocs serve                     # 预览 http://127.0.0.1:8000
mkdocs build --strict            # 严格模式构建到 site/
```

## 写文章

1. 复制空白模板：`cp docs/notes/_template.md docs/notes/<英文slug>.md`（或 `docs/cmake/` 等目录），把 front matter 的 `title:` 和 H1 改成真正的标题；
2. 图片放到 `docs/assets/images/notes/`，正文用相对路径引用 `../assets/images/notes/xxx.png`；
3. 在 `mkdocs.yml` 的 `nav` 中登记，否则文章不会出现在导航里；
4. 需要旧地址跳转时，在 `mkdocs.yml` 的 `plugins.redirects.redirect_maps` 里加一条映射。

模板 `docs/notes/_template.md` 已通过 `exclude_docs` 排除，不会被构建成页面。

## 部署

推送到 `main` 后由 GitHub Actions 自动执行 `mkdocs gh-deploy --force`，把构建产物推到 `gh-pages` 分支。

GitHub 仓库需要保持以下设置：`Settings → Pages → Source = Deploy from a branch`，分支选 `gh-pages`、目录选 `/ (root)`。

## 与 2024 年旧版的差异

| 项目 | 旧版（2024-06） | 当前版本 |
| --- | --- | --- |
| 主题 | MkDocs 默认主题（英文界面） | Material for MkDocs（简体中文、浅/深色自适应） |
| `site_url` | gitee 地址，canonical / sitemap / 404 全错 | `https://yumoz.github.io/blogs/` |
| 源码 | 仓库里只有构建产物，无 `.md` / `mkdocs.yml` | 全部源码入库，可随时重建 |
| 搜索 | lunr 2.3.9 + `lang: en`，中文搜不到 | jieba 中文分词 + 中文界面 |
| 导航 | 只挂了 3 页，11 个内容页是孤儿页 | 14 页全部进导航树 |
| 图片 | 6/9 处相对路径断裂 | 统一收到 `docs/assets/images/`，仅 2 张原图缺失 |
| 部署 | 本地手工 `mkdocs gh-deploy` | GitHub Actions 自动部署 |
| 旧链接 | — | `mkdocs-redirects` 生成 12 个旧地址跳转页 |

## 已知遗留

- `notes/linux-desktop-launcher.md` 中 2 张配图（`image-20231215203029975.png` 与一张 CSDN 水印图）在旧仓库中就已缺失，正文已用斜体标注占位。
- `docs/notes/markdown-format.md` 的「流程图」示例是旧版 Mermaid 语法，无法在新版渲染器解析，保留为普通代码块。
