---
title: "Minecraft Paper 服务器插件指南"
description: "面向玩家的 Minecraft Java 版 Paper 服务器常用插件整理与保姆级使用教程。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 10
type: docs
tags: ["Minecraft", "Paper", "plugins", "player-guide"]
difficulty: "beginner"
status: "stable"
toc: true
---

## 这篇指南是给谁看的？

给**玩家**看的，不是给服主看的。

这里不教你下载 `paper.jar`、不教你改 `config.yml`，也不教你怎么给自己加 OP。这里只解决一件事：

> 进了一个 Paper 服务器，聊天栏里别人发的 `/home`、`/claim`、`/qs`、`/tpa` 到底是什么意思？我该怎么用？用错了会怎样？

Paper 是 Minecraft Java 版常用的服务端核心，性能比原版服务端好，绝大多数公共服务器都在用它。Paper 本身只有原版功能，服务器里那些"家""领地""箱子商店""网页地图"都是插件带来的。

{{< admonition type="info" title="先记住一个公式" >}}
**服务器功能 = Paper 核心 + 插件 + 权限组。**

插件决定了"有什么功能"，权限组决定了"你能用多少"。所以同一条命令，在 A 服务器能用、在 B 服务器提示"没有权限"，是完全正常的。
{{< /admonition >}}

## 三条通用约定

看后面所有教程前，先花 30 秒记住这三条；教程里不再重复解释。

**1. 命令的写法**

```
/sethome <家名>        # <...> 表示必填，必须替换成你自己的内容
/home [家名]           # [...] 表示可选，不填就用默认值
```

输入时**不要**输入尖括号或方括号，也不要输入井号注释。直接打 `/sethome base` 这种。

**2. 命令基本都支持 Tab 补全**

打到一半按 `Tab`，能把玩家名、家名、传送点名补全出来。名字记不全时先按 Tab，比手打快，也不容易输错。

**3. 每个服务器都可以改命令**

本指南写的是插件的**默认命令**和通用行为。服务器可能汉化别名、改权限、关掉某些功能。判断依据优先级：

1. 服务器进服提示 / 规则书 / 官网说明
2. 游戏里输入 `/help` 看实际列出的命令
3. 问管理员或客服

## 常用插件总表

按"玩家会不会用到"来分类，而不是按插件重要性排。

### 一、进服就要接触的

| 插件 | 它是什么 | 你会用到的功能 | 教程 |
| --- | --- | --- | --- |
| **AuthMe Reloaded** / CatSeedLogin | 账号注册登录 | `/register` `/login` `/changepassword`，离线服防账号被盗 | [进服第一天]({{< relref "01-first-day.md" >}}) |
| **EssentialsX** | 基础便利命令集，生存服标配 | 家、传送、出生点、私聊、邮件、礼包、余额 | [家园与传送]({{< relref "02-essentialsx.md" >}}) |
| **VentureChat** / TrChat | 聊天增强 | 频道、私聊、忽略玩家、聊天间距 | [进服第一天]({{< relref "01-first-day.md" >}}) |

### 二、保护你的建筑

| 插件 | 它是什么 | 你会用到的功能 | 教程 |
| --- | --- | --- | --- |
| **GriefPrevention** | 玩家自助领地，靠金铲子圈地 | 圈地、信任好友、子领地、卖领地 | [领地保护]({{< relref "03-land-claim.md" >}}) |
| **Residence** | 另一种领地系统，命令式圈地 | `/res create`、领地朋友权限 | [领地保护]({{< relref "03-land-claim.md" >}})（对照） |
| **WorldGuard** | 管理员划定的保护区，如主城、活动区 | 你一般只能用 `/rg info` 看区域信息 | 了解即可 |
| **CoreProtect** | 方块与容器记录，可回档 | 物品/建筑被破坏后**申诉的依据** | [出问题怎么办]({{< relref "07-troubleshooting.md" >}}) |

### 三、钱和交易

| 插件 | 它是什么 | 你会用到的功能 | 教程 |
| --- | --- | --- | --- |
| **Vault** / VaultUnlocked | 经济与权限的"桥梁"，本身没有命令 | 让商店插件能读你的余额 | [箱子商店与经济]({{< relref "04-shop-economy.md" >}}) |
| **QuickShop-Hikari** | 箱子商店，最流行 | 左键箱子开商店、买/卖模式、交易记录 | [箱子商店与经济]({{< relref "04-shop-economy.md" >}}) |
| **ChestShop** / Shopkeepers | 另两类商店：牌子商店 / NPC 商店 | 看牌子或在村民处交易 | [箱子商店与经济]({{< relref "04-shop-economy.md" >}})（对照） |
| **Jobs Reborn** | 打工赚钱 | 挖矿、砍树、钓鱼拿报酬 | [箱子商店与经济]({{< relref "04-shop-economy.md" >}})（了解） |

Vault 原版已多年不更新，不少新服务器改用维护中的 **VaultUnlocked**。二者二选一，玩家侧体验基本一样，不用纠结。

### 四、身份与权限

| 插件 | 它是什么 | 你会用到的功能 | 教程 |
| --- | --- | --- | --- |
| **LuckPerms** | 权限组系统，几乎所有服都在用 | 组别、前缀、能用哪些命令的原因 | [看懂你的身份与权限]({{< relref "05-luckperms-for-players.md" >}}) |
| **PlaceholderAPI** | 变量库，给计分板、聊天提供动态文本 | 你看到的前缀、余额显示来自它 | 了解即可 |

### 五、版本、地图与体验

| 插件 | 它是什么 | 你会用到的功能 | 教程 |
| --- | --- | --- | --- |
| **ViaVersion** | 允许较新客户端进较旧服务器 | 不用换客户端版本就能进服 | [跨版本进服与网页地图]({{< relref "06-version-and-map.md" >}}) |
| **ViaBackwards** | 允许较旧客户端进较新服务器（需配 ViaVersion） | 老版本客户端进新服 | [跨版本进服与网页地图]({{< relref "06-version-and-map.md" >}}) |
| **BlueMap** / Dynmap | 浏览器里的服务器地图 | 找基地、找矿物、看在线玩家 | [跨版本进服与网页地图]({{< relref "06-version-and-map.md" >}}) |
| **Multiverse-Core** | 多世界 | `/mv warp` 在生存/资源/地狱世界间切换 | 了解即可 |
| **WorldEdit** | 大型建筑编辑 | 通常只有建造组可用，普通玩家别碰 | 了解即可 |
| **spark** / Chunky | 性能分析与区块预生成 | 你只会看到管理员在查卡顿 | 了解即可 |
| **GrimAC** 等反作弊 | 检测作弊 | 被误踢时如何申诉 | [出问题怎么办]({{< relref "07-troubleshooting.md" >}}) |

## 常见服务器"配方"

看到这些组合，大致能猜出服务器风格：

- **小而稳的亲友生存服**：Paper + EssentialsX + LuckPerms + GriefPrevention，装 4 个就够。
- **公共生存 / 经济服**：上面再加 VaultUnlocked + QuickShop-Hikari + CoreProtect + ViaVersion + BlueMap。
- **建筑服**：EssentialsX + LuckPerms + WorldEdit + WorldGuard + Multiverse-Core。
- **小游戏 / 群组服**：Velocity/BungeeCord 代理 + LuckPerms + ViaVersion，各子服再装自己的功能插件。

插件不是越多越好。每个插件都要吃内存和 CPU，装了四十多个插件的服务器往往比装 8 个的更卡。

## 一条安全提醒

只从 **Hangar**、**Modrinth**、**SpigotMC** 或插件官网下载。标着"免费版付费插件""破解版"的 jar 极可能带后门，会盗取账号和聊天记录。作为玩家，如果你发现服务器装了来路不明的插件，别在里面输入任何在别处也用的密码。

## 阅读路线

完全新手按这个顺序读，每篇 5～10 分钟：

1. [进服第一天：注册、登录与聊天]({{< relref "01-first-day.md" >}})
2. [EssentialsX：家、传送与礼包]({{< relref "02-essentialsx.md" >}})
3. [GriefPrevention：把家圈起来]({{< relref "03-land-claim.md" >}})
4. [QuickShop-Hikari：开商店和赚钱]({{< relref "04-shop-economy.md" >}})
5. [LuckPerms：看懂你的身份与权限]({{< relref "05-luckperms-for-players.md" >}})
6. [ViaVersion 与 BlueMap：跨版本和网页地图]({{< relref "06-version-and-map.md" >}})
7. [出问题怎么办：常见报错与申诉]({{< relref "07-troubleshooting.md" >}})

老玩家可以直接用上面的插件表跳转，或者用站内搜索找具体命令。

## 参考链接

- [Paper 官方文档](https://docs.papermc.io/)
- [LuckPerms 官网与 Wiki](https://luckperms.net/)
- [EssentialsX](https://essentialsx.net/)
- [GriefPrevention Wiki](https://github.com/MinecraftPortCentral/GriefPrevention/wiki)
- [QuickShop-Hikari 中文文档](https://quickshop-community.github.io/QuickShop-Hikari-Documents/zh-CN/)
- [BlueMap Wiki](https://github.com/BlueMap-Minecraft/BlueMap/wiki)
- [ViaVersion](https://viaversion.com/)
