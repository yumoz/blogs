---
title: Linux 软件发布到桌面
---

# Linux 软件发布到桌面

如何在Linux创建桌面图标程序

[参考链接](https://blog.csdn.net/qq_41539778/article/details/132186199)；

需求分析：目前存在一个可执行程序demo.sh ，此demo.sh执行可以打开应用程序，现需要将demo.sh制作成Linux桌面显示的有图标软件。

步骤:

> 1. 已有demo.sh 脚本，并且此脚本可以打开应用；
> 2. 在系统/usr/share/applications/目录下创建一个文件（app.desktop）,内容如下配置，更多配置参考附录1。

配置

*（原图缺失：image-20231215203029975.png）*

> 1. 在系统文件中找到/usr/share/applications/app.desktop 对应文件，右键选择copy To... 选择桌面即可；

附录1：

*（原图缺失：watermark,type_d3F5LXplbmhlaQ,shadow_50,text_Q1NETiBA546p6L2s5pm66IO95py65Zmo5Lq6,size_20,color_FFFFFF,t_70,g_se,x_16-1702643800209-3.png）*
