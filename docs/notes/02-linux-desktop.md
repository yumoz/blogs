---
title: 02 Linux 软件发布到桌面
---

# 02 Linux 软件发布到桌面

如何在 Linux 创建桌面图标程序。参考链接：[CSDN 教程](https://blog.csdn.net/qq_41539778/article/details/132186199)

## 需求分析

目前存在一个可执行程序 `demo.sh`，执行它可以打开应用程序；现在需要把 `demo.sh` 制作成 Linux 桌面带图标的软件。

## 步骤

1. 已有 `demo.sh` 脚本，并且该脚本可以打开应用；
2. 在系统 `/usr/share/applications/` 目录下创建一个 `app.desktop` 文件，`.desktop` 的配置写法见上面的参考链接；
3. 在文件管理器中找到 `/usr/share/applications/app.desktop`，右键选择 **Copy To…**，复制到桌面即可。
