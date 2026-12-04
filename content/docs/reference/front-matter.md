---
title: "Front Matter 规范"
description: "统一的文档元数据字段说明与取值范围。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 10
type: docs
tags: ["reference", "standards"]
difficulty: "beginner"
status: "stable"
toc: true
---

## 概述

所有文档使用统一的 Front Matter，保证信息完整与可维护。

## 字段说明

| 字段 | 作用 |
| --- | --- |
| title | 文档标题 |
| description | SEO 描述、卡片摘要 |
| date / lastmod | 创建与更新时间 |
| weight | 排序权重 |
| type | 内容类型 |
| tags | 标签 |
| difficulty | 难度：beginner / intermediate / advanced |
| status | 状态：stable / draft / deprecated |
| toc | 是否显示页内目录 |

## 示例

```yaml
---
title: "快速开始"
description: "从零开始搭建 Hugo 文档站。"
weight: 10
tags: ["Hugo"]
difficulty: "beginner"
status: "stable"
toc: true
---
```
