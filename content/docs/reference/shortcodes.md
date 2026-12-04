---
title: "Shortcodes"
description: "常用 Shortcodes 速查，提升写作效率。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 20
type: docs
tags: ["reference", "Shortcodes"]
difficulty: "beginner"
status: "stable"
toc: true
---

## 概述

Shortcodes 让你在 Markdown 中复用复杂组件。

## 可用 Shortcodes

FixIt 主题内置了提示框、折叠面板、标签页、代码组等常用组件。

## 提示框示例

```md
{{</* callout note */>}}
这是一条提示信息。
{{</* /callout */>}}
```

## Mermaid 示例

```md
{{</* mermaid */>}}
graph TD
A[写作] --> B[构建]
B --> C[部署]
{{</* /mermaid */>}}
```
