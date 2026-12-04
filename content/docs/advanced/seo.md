---
title: "SEO 优化"
description: "完善文档站的元数据与结构化数据，提升搜索引擎表现。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 20
type: docs
tags: ["SEO"]
difficulty: "advanced"
status: "stable"
toc: true
---

## 概述

Hugo 静态站 SEO 天生不错，但模板层面仍需补全关键元数据。

## 必备元素

- 独立的 `<title>` 与 `description`
- canonical 链接
- Open Graph 与 Twitter Card
- sitemap.xml 与 robots.txt

## 结构化数据

文档页建议使用 TechArticle 与 BreadcrumbList 类型。

## 站点配置

```toml
enableRobotsTXT = true
```
