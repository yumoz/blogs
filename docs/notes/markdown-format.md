---
title: Markdown 格式笔记
---

# 1 字体颜色背景

<span style="font-family:'黑体'">黑体字示例：</span>
<span style="font-family:'微软雅黑'">微软雅黑示例</span>
<span style="font-family:'STCAIYUN'">华文彩云示例</span>
<span style="color:#0099ff; font-family:'STCAIYUN'; font-size:24px">color=#0099ff size=6 face="黑体"</span>
<span style="color:red; font-family:'黑体'; font-size:24px">color=#00ffff</span>
<span style="color:red">红色默认字体 </span>
<span style="color:yellow">黄色默认字体 </span>
<span style="color:green; font-family:'黑体'; font-size:18px">绿色黑体 </span>
<span style="color:#4aff76; font-family:'黑体'; font-size:18px">绿色黑体 </span>

<table>
  <tr><td bgcolor="#4aff76">背景色添加，测试。</td></tr>
</table>

<table>
  <tr><td bgcolor="yellow">背景色测试。</td></tr>
</table>

上述实现代码给出了。

```python
<font face="黑体">黑体字示例：</font>
<font face="微软雅黑">微软雅黑示例</font>
<font face="STCAIYUN">华文彩云示例</font>
<font color=#0099ff size=5 face="STCAIYUN">color=#0099ff size=6 face="黑体"</font>
<font color=red size=5 face="黑体">color=#00ffff</font>
<font color= red >红色默认字体 </font>
<font color= yellow >黄色默认字体 </font>
<font color= green size=4 face="黑体" >绿色黑体 </font>
<font color= #4aff76 size=4 face="黑体" >绿色黑体 </font>

<table>
<tr><td bgcolor=#4aff76>
背景色添加，测试。
</td></tr></table>

<table><td bgcolor=yellow>
背景色测试。
</td></table>
```

# 2 图形总结

## 2.1 UML图

```mermaid
sequenceDiagram
张三 ->> 李四: 你好！李四, 最近怎么样?
李四-->>王五: 你最近怎么样，王五？
李四--x 张三: 我很好，谢谢!
李四-x 王五: 我很好，谢谢!
Note right of 王五: 李四想了很长时间, 文字太长了<br/>不适合放在一行.

李四-->>张三: 打量着王五...
张三->>王五: 很好... 王五, 你怎么样?
```

*[THML]: zhushi

## 2.2 流程图

```text
flowchat
st=>start: 开始
e=>end: 结束
op=>operation: 我的操作
cond=>condition: 确认？

st->op->cond
cond(yes)->e
cond(no)->op
```

## 2.3 类图

```mermaid
classDiagram

classA <|-- classB
classA<|--classC
classB<|--classE
classC *-- classD
classC*--classG
classE o-- classF
classD o-- classI
classG <-- classH
classB <-- classK
classI -- classJ
classA -- classM
classA -- classP
classK <.. classL
classM <|.. classN
classO .. classP

hello ..>hi
classA <..hi
```

```mermaid
classDiagram
    Class01 <|-- AveryLongClass : Cool
    <<interface>> Class01
    Class09 --> C2 : Where am i?
    Class09 --* C3
    Class09 --|> Class07
    Class07 : equals()
    Class07 : Object[] elementData
    Class01 : size()
    Class01 : int chimp
    Class01 : int gorilla
    class Class10 {
        >>service>>
        int id
        size()
    }
```

Markdown
: Text-to-HTML conversion tool

Authors
: John
: Luke

*[HTML]: 超文本标记语言

Journey:

```mermaid
journey
    title My Everyday
    section Go to work
      GetUp: 5: Me
      Eat: 3: Me
      Drink: 1: Me, Cat
    section Go study
      Math: 5: Me,Cat
      English: 3: Me
```

Pie：

```mermaid
pie
 title Pie Chart
 "Dogs" : 386
 "cats" : 567
 "rabbit" : 700
 "pig":365
 "tiger" : 15
```

```mermaid
stateDiagram-v2
[*] --> s1
s1 --> s2: 01
s2 --> s1: 11
s2 --> s2: 00
s2 --> s3: 10
s3 --> [*]
```

# 3 List

环形：

```mermaid
graph LR
1((1))-->2((2))-->3((3))-->4((4))-->5((5))-->6((6))-->2
```

相交：

```mermaid
graph LR
1((1))-->2((2))-->3((3))-->4((4))-->5((5))
6((6))-->7((7))-->8((8))-->4((4))
```
