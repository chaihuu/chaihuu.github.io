---
title: "快速开始"
description: "从零开始搭建一个基于 Hugo 与 FixIt 的现代化文档站。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 20
type: docs
tags: ["Hugo", "beginner"]
difficulty: "beginner"
status: "stable"
toc: true
---

## 概述

本文带你从零搭建一个 Hugo 文档站，并完成本地预览。

## 前置条件

- 已安装 Hugo Extended（≥ 0.156.0）
- 已安装 Git
- 已安装 Dart Sass（主题 SCSS 编译需要）

## 操作步骤

### 第一步：创建站点

```bash
hugo new site my-docs
cd my-docs
```

### 第二步：安装主题

```bash
git clone https://github.com/hugo-fixit/FixIt.git themes/FixIt
```

### 第三步：配置站点

在 `hugo.toml` 中设置：

```toml
title = "我的文档站"
theme = "FixIt"
baseURL = "https://example.com/"
```

### 第四步：创建内容并预览

```bash
hugo new content docs/getting-started/hello.md
hugo server
```

## 验证结果

浏览器访问 `http://localhost:1313/`，能看到站点首页即表示成功。

## 常见问题

**Q：构建时报 Dart Sass not found？**
A：安装 Dart Sass 并将其目录加入 PATH。

## 参考链接

- [Hugo 文档](https://gohugo.io/documentation/)
- [FixIt 主题](https://fixit.lruihao.cn/)
