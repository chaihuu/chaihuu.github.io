---
title: "GriefPrevention：把家圈起来"
description: "面向玩家的领地保护保姆级教程：金铲子圈地、信任等级、子领地、领地额度与常见误区，附 Residence 对照。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 40
type: docs
tags: ["Minecraft", "GriefPrevention", "land-claim", "player-guide"]
difficulty: "beginner"
status: "stable"
toc: true
---

## 这一篇解决什么问题？

你建好了房子，第二天回来发现箱子被开、墙被挖、地上多了个岩浆坑。公共生存服里，这不是「运气不好」，是**没圈地**。

这篇讲最常见的 **GriefPrevention**（简称 GP）领地系统，从拿到金铲子讲到信任朋友。最后附 Residence 对照，因为有的服务器用的是另一套。

{{< admonition type="info" title="先分清两类保护" >}}
- **GriefPrevention / Residence**：玩家自己圈的地，归你管。
- **WorldGuard**：管理员划的区域，比如主城、出生大厅、竞技场，你通常改不了。

你在野外建家，要用的是第一类。
{{< /admonition >}}

## 核心概念：领地方块（Claim Blocks）

GP 不是让你无限圈地，而是给你一个「领地额度」，叫 **claim blocks**。

- 每在线一段时间会自动积累一些；
- 有些服务器按等级、任务或捐赠额外发放；
- 圈地会**消耗**额度，撤销领地会**退还**；
- 额度用完后不能再扩地，但已有领地不会消失。

查看自己的额度：

```
/claimslist        # 别名 /claimlist
```

输出里会显示你现有的领地数量、剩余方块数。`/playerinfo 你的ID` 也能看（如果服务器开放）。

额度不够时可以用钱买/卖（需要服务器开了经济）：

```
/buyclaimblocks 500
/sellclaimblocks 500
```

## 第一步：拿到圈地工具

GP 的圈地工具是一把**金铲子**。常见获取方式：

```
/kit claim
```

有些服务器是进服自动给、在菜单里领，或首次放箱子时直接触发自动保护。如果 `/kit claim` 提示不存在，看 `/kits` 列表或问管理。

拿到后拿在**主手**。

## 第二步：自动领地与手动圈地

### 自动领地（新手友好）

多数 GP 配置会在你**第一次放置箱子**时，自动保护箱子周围一小块区域。控制台/聊天栏会提示「自动领地创建」。

这意味着：新手开局的小窝，往往在放箱子那一刻就已经有保护了。

### 手动圈地（标准流程）

1. 站在你要保护区域的**一个角**，确保你拿的是金铲子。
2. **左键点击地面**，选中第一个角。会提示「第一角已设置」。
3. 走到**对角**，**右键点击地面**完成圈地。
4. 看到「领地创建成功」和边界提示（粒子/消息）就完成了。

圈出来的是一个**矩形**，高度通常从世界底部到顶部（除非服务器开了 3D 领地）。

{{< admonition type="warning" title="圈地前必须检查的三件事" >}}
1. **别圈到公共道路、主城、别人基地**——很多服务器会禁止，或被管理判定为恶意圈地。
2. **一次圈太大可能超额度**，先小范围圈，之后再扩。
3. **金铲子左键和右键别搞反**：左键定起点，右键完成。中途按 `Esc` 或切换物品可取消选择。
{{< /admonition >}}

### 验证成功

在领地内试着挖一块自己放的方块：

- 你能挖 → 正常；
- 提示「你无权在此处建造」但你明明是主人 → 可能圈到了管理员保护区，或者站错位置，用 `/claiminfo` 查看。

## 第三步：信任朋友（最容易出事的一步）

圈地后，别人不能碰你的东西。要给朋友权限，用下面几条命令，**站在自己的领地里**输入：

| 命令 | 给的权限 | 适合场景 |
| --- | --- | --- |
| `/trust 玩家ID` | 完整建造权限（挖、放、开箱） | 一起建家的搭档 |
| `/containertrust 玩家ID` | 能开箱子、用工作台、动物 | 只共享物资 |
| `/accesstrust 玩家ID` | 能用按钮、拉杆、床 | 只让进门、用机关 |
| `/permissiontrust 玩家ID` | 能再授权别人 | 领地管理员，谨慎给 |
| `/trustlist` | 查看当前领地的信任名单 | 定期检查 |
| `/untrust 玩家ID` | 取消全部信任 | 朋友退服/闹翻 |

{{< admonition type="danger" title="永远别随手打 /trust public" >}}
`public` 表示「所有人」。一旦执行，全服玩家都能在你的领地里建造和拿东西，等于没圈。GP 支持 `/trust public`、`/containertrust public` 等，给之前想清楚。
{{< /admonition >}}

**推荐做法：**

- 刚开始合作：`/containertrust` 就够，能拿东西但不能拆家；
- 确认可靠了再 `/trust`；
- 每次有人退服或关系变化，先 `/trustlist` 看一遍，再 `/untrust`。

## 第四步：子领地、改名和传送点

### 子领地（在同一块地内细分权限）

比如你想让朋友只能进仓库、不能进主楼：

1. 拿金铲子输入 `/claimsubdivide`（别名 `/sc`），切换到子领地模式；
2. 左键选角、右键完成，划出一块子领地；
3. 在子领地里单独 `/trust` 指定玩家；
4. 输入 `/basicclaims`（别名 `/bc`）切回普通圈地模式。

子领地默认继承父领地的权限，可用 `/inherit` 切换是否继承。

### 给领地起名和设传送点

```
/claimname 我的家
/claimsetspawn       # 把当前位置设为领地传送点
/claimspawn          # 传送到领地传送点
```

`/claimsetspawn` 一定要设在安全位置，否则 `/claimspawn` 会送你进墙里。

### 查看、转让与删除

| 命令 | 作用 |
| --- | --- |
| `/claimslist` | 列出全部领地和剩余额度；**找回基地坐标很有用** |
| `/claiminfo` | 查看当前站的领地详情 |
| `/claimtransfer 玩家ID` | 把当前领地转让给别人 |
| `/abandonclaim` | 删除当前所在的领地，**额度会返还** |
| `/abandonallclaims` | 删除全部领地，**确认前想清楚，通常不可撤销** |

{{< admonition type="danger" title="/abandonallclaims 不可随便用" >}}
它会把你所有领地一次删光。有些服务器允许用 CoreProtect 回档建筑，但领地记录未必能恢复。删除前先 `/claimslist` 截图备份坐标。
{{< /admonition >}}

## 常见误区与报错

| 现象 | 可能原因 | 怎么处理 |
| --- | --- | --- |
| `You don't have permission to claim` | 权限不足 / 在禁止圈地区域 | 看服务器规则，或 `/claiminfo` 确认位置 |
| `Not enough claim blocks` | 额度用完 | 删掉废弃领地返还，或 `/buyclaimblocks` |
| 圈地提示被别人领地挡住 | 与已有领地重叠 | 换位置，或找对方协商 |
| 朋友说「进不去/拿不到箱子」 | 只给了 `accesstrust` | 按需要升级到 `containertrust` 或 `trust` |
| 自己挖不了自己的方块 | 站在子领地/管理员区里 | `/claiminfo` 看归属 |
| 死了掉东西在别人领地捡不到 | 领地规则禁止进入 | 用 `/trapped` 尝试脱困，或私聊领主 |
| 领地莫名其妙没了 | 长期不上线被服务器清理 | 查服务器规则里的领地保留期限 |

## 如果你所在的服用的是 Residence

Residence 用命令圈地，不用金铲子。对照如下：

| 想做的事 | GriefPrevention | Residence |
| --- | --- | --- |
| 圈地 | 金铲子左键 + 右键 | `/res create 领地名` |
| 选区 | 金铲子点两角 | `/res select expand 数量` |
| 看信息 | `/claiminfo` | `/res info` |
| 列领地 | `/claimslist` | `/res list` |
| 加好友 | `/trust 玩家` | `/res addfriend 玩家` |
| 删领地 | `/abandonclaim` | `/res remove` |

Residence 的权限是按 flag 控制的，比如 `/res set use true`、`/res set container true`，具体以服务器给的说明为准。

## 验证结果

- `/claimslist` 里能看到你的领地和坐标；
- 让一个没被信任的朋友试着开你的箱子，应该被拦住；
- 让被 `/trust` 的朋友能放置方块；
- `/claimspawn` 能安全传送到你设的位置。

## 延伸阅读

- [GriefPrevention 官方 Wiki：命令列表](https://github.com/MinecraftPortCentral/GriefPrevention/wiki/Commands)
- [出问题怎么办：物品丢失与申诉]({{< relref "docs/minecraft/07-troubleshooting.md" >}})
- 站内：[进服第一天]({{< relref "docs/minecraft/01-first-day.md" >}})
