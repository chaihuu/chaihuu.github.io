---
title: "性能优化"
description: "让文档站达到 Lighthouse 性能与 SEO 目标。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 30
type: docs
tags: ["性能"]
difficulty: "advanced"
status: "stable"
toc: true
---

## 概述

性能目标：Lighthouse Performance 95+、SEO 100，LCP < 2s。

## 优化手段

- 图片使用 WebP / AVIF，设置固定宽高
- CSS / JS 压缩
- 搜索 JS 按需加载
- Mermaid / KaTeX 按需加载
- 少用第三方脚本

## 构建命令

```bash
hugo --minify --gc
```
