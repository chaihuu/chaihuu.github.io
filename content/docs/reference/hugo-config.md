---
title: "Hugo 配置"
description: "本站 hugo.toml 关键配置项速查。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 30
type: docs
tags: ["reference", "Hugo"]
difficulty: "beginner"
status: "stable"
toc: true
---

## 概述

本站配置集中在 `hugo.toml`，遵循 FixIt v1.0 的配置体系。

## 关键配置

| 配置项 | 说明 |
| --- | --- |
| title / baseURL | 站点名称与地址 |
| theme | 主题名称 FixIt |
| defaultContentLanguage | 默认语言 |
| mainSections | 主内容区 |
| [params.search] | 搜索配置 |
| [markup.highlight] | 代码高亮 |

## 构建命令

```bash
hugo --minify --gc
```
