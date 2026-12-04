---
title: "基础概念"
description: "理解 Hugo 站点的内容、模板、配置三大核心概念。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 30
type: docs
tags: ["Hugo", "concepts"]
difficulty: "beginner"
status: "stable"
toc: true
---

## 概述

理解内容（Content）、模板（Layouts）、配置（Configuration）三大核心概念，是高效使用 Hugo 的基础。

## Content

`content/` 目录存放所有 Markdown 文档，目录结构直接映射到 URL 路径。

## Layouts

`layouts/` 目录存放 HTML 模板，决定内容如何渲染。主题通常已提供完整模板。

## Configuration

`hugo.toml` 是站点配置文件，控制站点名称、URL、菜单、参数等全局设置。

## 小结

Hugo 的工作流程：内容 + 模板 + 配置 → 静态 HTML → 部署到 CDN。
