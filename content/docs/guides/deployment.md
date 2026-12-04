---
title: "部署发布"
description: "将文档站构建产物发布到 GitHub Pages。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 30
type: docs
tags: ["deployment", "GitHub Pages"]
difficulty: "intermediate"
status: "stable"
toc: true
---

## 概述

本站部署到 GitHub Pages，源码在 `main` 分支，构建产物在 `gh-pages` 分支。

## 操作步骤

### 本地构建

```bash
hugo --minify --gc
npx pagefind --site public
```

### 推送产物

将 `public/` 目录内容推送到 `gh-pages` 分支即可。

## 验证结果

访问 `https://chaihuu.github.io/` 确认站点正常显示。
