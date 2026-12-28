---
title: 如何部署博客到 GitHub Pages
---

# 如何部署博客到 GitHub Pages

- 注册空仓库，例如：

https://github.com/yumoz/blogs

- 克隆到本地，下载mkdocs工具；

```
# 下载mkdocs工具
pip install mkdocs
# 下载完成查看版本
CMD中输入命令：mkdocs --version
mkdocs, version 1.6.0 from C:\Users\*****
```

- 修改索引文件

修改mkdocs.yml大致格式如下

```yml
site_name: yumoz博客系统
site_url: https://www.gitee.com/yumoz
nav:
    - 首页: index.md
    - 关于: about.md
theme:
    name: mkdocs
    highlightjs: true
    hljs_languages:
        - yaml
        - rust
        - python
        - cpp

    locale: zh_CN

    markdown_extentions:
      - admonition

    plugins:
      - search

    extra_css:
      - resources/css/extra.css
```

进入写文档的页面

```
mkdocs gh-deploy
```

## 升级记录（2026-12）

上面记录的是 2024 年 6 月最初的做法：默认主题 + 手工 `mkdocs gh-deploy`，源码没有入库，中文搜索失效，图片链接也有不少断裂。2026 年 12 月按以下方式整体升级：

- **源码入库**：`docs/`、`mkdocs.yml`、`requirements.txt` 全部纳入 Git 管理，站点可随时从仓库重建；
- **主题升级**：换成 Material for MkDocs，支持浅色 / 深色自动切换、代码高亮与一键复制、导航树完整列出全部文章；
- **中文搜索**：启用 Material 内置搜索并引入 `jieba` 分词，界面语言改为简体中文；
- **路径英文化**：文档与图片统一为英文 slug，旧的中文地址由 `mkdocs-redirects` 生成跳转页，老链接不失效；
- **自动部署**：推送到 `main` 后由 GitHub Actions（`.github/workflows/deploy.yml`）执行 `mkdocs gh-deploy --force`，不再手工发布；也可以到仓库 Actions 页手动 Run workflow。

升级后的本地流程：

```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
mkdocs serve            # 本地预览 http://127.0.0.1:8000
mkdocs build --strict   # 严格模式构建到 site/
```

新的 `mkdocs.yml` 见仓库根目录，已改为 Material 主题配置。
