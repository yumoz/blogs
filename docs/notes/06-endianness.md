---
title: 06 大小端测试
---

# 06 大小端测试

测试大小端

```c
#include<stdio.h>

//大小端测试代码
//int check_sys1()
//{
//  int i = 1;
//  return (*(char *)&i);
//}
////有时间的话写上，解法2
////联合体解法
//int check_sys2()
//{
//  union
//  {
//      int i;
//      char c;
//  }un;
//  un.i = 1;
//  return un.c;
//}

//int main()
//{
//  int ret = check_sys2();//函数调用
//  if (ret == 1)
//  {
//      printf("小端\n");
//  }
//  else
//  {
//      printf("大端\n");
//  }
//  return 0;
//}

int main()
{
    int x = 1;
    char *p = (char *)&x;

    if (*p)
    {
        printf("小端机器\n");
    }
    else
    {
        printf("大端机器\n");
    }
    return 0;
}
```
