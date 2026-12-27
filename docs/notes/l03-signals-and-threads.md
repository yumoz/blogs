---
title: L03 信号与线程
---

# L03 信号与线程

## 27-11-10

组长：

进程组组长：命令行上启动的多个进程，协同完成某种任务，其中第一个被创建出来的进程，称之为组长进程。

守护进程本质也是孤儿进程。

会话首进程有权限打开终端。

ps axj | head -1 && ps axj | grep 文件名

killall 进程名称 杀掉进程

ls /dev/null -al字符文件、设备；所有设备往这个文件写，等于丢弃这个文件，通常用来进行屏蔽，drop输入输出信息。

```c
//void deamon(int nochidr , int noclose)
int main()
{
    umask(0);// sys/type.h sys/stat.h
    if(fork()>0){
        exit(0);
    }
    signal(SIGCHLD, SIG_IGN);
    setsid();//将非组长进程设为新的独立会话
    //if语句，可以选择不做，防御性编程
    if(fork()>0){
        //father
        exit(0);
    }

    //可选择选项
    chdir("/");//修改当前路径为根目录，无法打开终端设备

    if(nochld == 0)
    {
        //可选择选项
        chdir("/");//修改当前路径为根目录，无法打开终端设备
    }

    //可选择选项
    close(0);
    int fd = open("dev/null", O_RDWR);
    if(fd < 0){return;}
    dup2(fd, 1);
    dup2(fd, 2);

    if(noclose == 0)
    {
        close(0);
        int fd = open("dev/null", O_RDWR);
        if(fd < 0){return;}
        dup2(fd, 1);
        dup2(fd, 2);
    }

    //走到此处，孙子进程执行
    while(1){
    }
    return 0;
}
int main()
{
    my_daemon(1,1);
    while(1){
        sleep(1);
    }
}
```

ls /proc/进程编号/fd

PGRP标记进程组组长编号

父进程就是组长，

## 线程

时间点：2021-11-10-00:51:56

task_struct 共同指向同一个地址空间。

线程在进程内部运行，线程在进程地址空间内运行。

in Linux，站在CPU的角度，能否识别task_struct是进程还是线程？？

什么是进程？（站在内核角度）

> 承担分配系统资源的基本单位 称之为进程。 进程分配task_struct 和地址空间；

**之前对进程的理解**，所有进程都是只有一个task_struct ，该进程内部只有一个执行流。【单执行流进程】

站在CPU的角度，in Linux，站在CPU的角度，能否识别task_struct是进程还是线程？？【不能，也不需要识别，因为，CPU只关心一个一个的独立执行流。在CPU看来，task_struct <= OS原理上面的进程控制块的】

在linux下，并不存在真正的多线程，其实是用进程模拟的线程。怎么理解？当线程足够多时，操作系统需要管理线程。

**Linux中，所有执行流，都叫做轻量级进程**。

既然Linux并没有真正意义的线程，所以，Linux也没有绝对真正意义上的线程相关的同调用。Linux提供创建轻量级进程的接口，创建进程，共享空间。

那么在用户角度，原生线程库的方案解决，基于轻量级进程的系统调用，用户层模拟实现一套线程接口，pthread。

32位，4*8=32，页目录10个比特位、页表项10个比特位，物理内存12个比特位关系。物理内存中一个4KB，这个4KB对应的是叶框，每个页框对应$2^{12}$个地址。这些映射关系由MMU完成，MMU集成在CPU中。

```
NAME
       pthread_create - create a new thread

SYNOPSIS
       #include <pthread.h>

       int pthread_create(pthread_t *thread, const pthread_attr_t *attr,
                          void *(*start_routine) (void *), void *arg);

       Compile and link with -pthread.

DESCRIPTION
       The  pthread_create()  function starts a new thread in the calling process.  The new
       thread starts execution by invoking start_routine(); arg is passed as the sole argu‐
       ment of start_routine().

       pthread_create() 函数在调用进程中启动一个新线程。 新线程通过调用 start_routine() 开始执行； arg 作为        start_routine() 的唯一参数传递。

       The new thread terminates in one of the following ways:

       * It  calls  pthread_exit(3),  specifying  an exit status value that is available to
         another thread in the same process that calls pthread_join(3).

       * It returns from start_routine().  This is equivalent  to  calling  pthread_exit(3)
         with the value supplied in the return statement.

       * It is canceled (see pthread_cancel(3)).

       * Any  of  the  threads  in the process calls exit(3), or the main thread performs a
         return from main().  This causes the termination of all threads in the process.
```

从系统理解char *str = "hello yumoz"; str[1] = "o";出错原因。因为物理内存到栈的映射关系出现问题。

计算密集型：执行流的大部分任务，主要以计算为主：加密解密、排序

IO密集型：执行流的大部分任务，是以IO为主，刷磁盘，访问数据库，访问网络。

😊一组寄存器，栈，就是线程和进程的区别。

---
