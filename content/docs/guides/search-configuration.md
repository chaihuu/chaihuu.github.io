---
title: "搜索配置"
description: "使用 Pagefind 为静态文档站添加全文搜索。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 20
type: docs
tags: ["search", "Pagefind"]
difficulty: "intermediate"
status: "stable"
toc: true
---

## 概述

Pagefind 与静态站点天然匹配，构建后生成索引，无需服务端。

## 前置条件

- 站点已能正常构建
- Node.js 与 npx 可用

## 操作步骤

### 构建站点

```bash
hugo --minify --gc
```

### 生成索引

```bash
npx pagefind --site public
```

### 配置主题

在 `hugo.toml` 中启用 Pagefind 搜索：

```toml
[params.search]
enable = true
type = "pagefind"
```

## 验证结果

打开站点，点击搜索按钮，输入关键词能看到结果即表示成功。
