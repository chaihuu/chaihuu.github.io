---
title: "EssentialsX：家、传送与礼包"
description: "EssentialsX 插件玩家保姆级教程：设置家、传送请求、出生点、传送点、邮件、私聊、余额与礼包，含命令速查和常见坑。"
date: 2026-12-04
lastmod: 2026-12-04
weight: 30
type: docs
tags: ["Minecraft", "EssentialsX", "player-guide", "teleport"]
difficulty: "beginner"
status: "stable"
toc: true
---

## 这一篇解决什么问题？

EssentialsX 是 Paper 生存服最常见的插件，几乎所有「便利功能」都来自它：

- 把自己基地记成一个「家」，随时回去；
- 请求传送到朋友身边，或让朋友过来；
- 回出生点、去公共传送点；
- 给离线玩家留言、领取礼包、查余额。

这篇按**真实使用场景**讲，不按插件文档的命令顺序讲。

## 先分清三个「点」

新手最容易混的就是这三个：

| 名称 | 是谁设的 | 谁能用 | 命令 |
| --- | --- | --- | --- |
| **家 Home** | 你自己 | 基本只有你自己，数量有上限 | `/sethome`、`/home` |
| **传送点 Warp** | 管理员 | 通常是全服公用 | `/warp` |
| **出生点 Spawn** | 管理员 | 全服公用 | `/spawn` |

一句话：**家是你的，传送点是大家的，出生点是服务器的。**

## 场景一：把基地设成家

### 操作步骤

1. 走到你的基地里，站在一个**安全、脚下是实心方块、头顶有两格空间**的位置。
2. 输入：

   ```
   /sethome base
   ```

   `base` 是家名，可以换成 `home`、`farm`、`nether` 等英文或拼音。名字别太长，别带空格。
3. 看到「Home set!」之类的提示就成功了。
4. 以后回家输入：

   ```
   /home base
   ```

### 管理自己的家

| 想做什么 | 命令 |
| --- | --- |
| 看所有家 | `/home` 或 `/homes` |
| 回家（默认家） | `/home` |
| 去指定家 | `/home base` |
| 覆盖某个家到当前位置 | `/sethome base`（同名会覆盖） |
| 删除家 | `/delhome base` |

{{< admonition type="warning" title="设置家的三个坑" >}}
1. **不要站在矿道、岩浆旁、怪物刷怪点设家**——你会在最危险的地方复活传送。
2. **同名覆盖不会二次确认**，`/sethome base` 会把原来的 `base` 悄悄改掉。
3. 家数量有上限，常见是默认 1～4 个，VIP 更多。满了会提示 `You have reached your home limit`，删掉不用的再设。
{{< /admonition >}}

### 验证成功

输入 `/home base`，看自己是否回到了刚才站的位置。再输入 `/getpos` 对比坐标。

## 场景二：找朋友 / 叫朋友过来

### 你去找朋友

```
/tpa 朋友ID
```

对方聊天栏会收到请求，他输入 `/tpaccept` 你就传送过去；他输入 `/tpdeny` 就取消。

### 叫朋友来找你

```
/tpahere 朋友ID
```

对方同意后，他会传送到你身边。

### 收到请求怎么办

| 命令 | 作用 |
| --- | --- |
| `/tpaccept` | 同意最近一个请求 |
| `/tpdeny` | 拒绝最近一个请求 |
| `/tpauto` | 切换自动同意（**不建议在 PVP 服开**） |
| `/tpcancel` | 取消自己发出的请求 |

{{< admonition type="tip" title="传送礼仪" >}}
先 `/msg 对方 我要过来` 问一声，再发 `/tpa`。对方可能在打 Boss、在挖矿、或者在挂机，直接传送容易被误会成抢东西。
{{< /admonition >}}

### 为什么传送没成功？

EssentialsX 通常有 **3 秒左右传送延迟**，这段时间移动就会取消传送，还会扣掉一次冷却。

- 输入 `/tpa` 后**站稳别动**，等提示「传送中」结束；
- 被取消就重新发一次请求；
- 有冷却时提示 `You must wait ... before using this command`，等倒计时结束。

## 场景三：死亡后回到现场 / 传送后返回原地

```
/back
```

两个用途：

1. **死亡后**回到死亡地点，捡回掉落物（需要服务器开放 `essentials.back.ondeath` 权限）；
2. **传送后**回到传送前的位置。

{{< admonition type="warning" title="用 /back 捡东西前先看一眼" >}}
如果死亡地点周围有怪物或岩浆，`/back` 是「回案发现场」，不是「安全复活」。先在公屏问人，或从网页地图确认环境再回去。很多服会限制 `/back` 在 PVP 区使用。
{{< /admonition >}}

## 场景四：出生点与公共传送点

```
/spawn                    # 回出生点
/warp                     # 列出所有公共传送点
/warp spawn               # 去名为 spawn 的传送点
/warp farm                # 去公共农场（名字以服务器实际列表为准）
```

先 `/warp` 看列表再传送，别猜名字。`/warp` 列表会随服务器配置变化，管理员可能设置了付费传送点或权限传送点。

## 场景五：私聊、离线留言与「暂时离开」

### 私聊与回复

```
/msg 玩家名 你好
/r 收到，马上来
```

`/r` 回复的是**最后一条私聊你的人**，多人同时私聊时看清楚名字再回。

### 给离线玩家留言

```
/mail send 玩家ID 明天一起打龙
```

对方上线后输入：

```
/mail read       # 读邮件
/mail clear      # 读完清空
```

邮件是跨上线的，比微信/QQ留言更适合游戏内约人。

### 标记 AFK

```
/afk
```

再输一次取消。AFK 状态下有些服务器会：

- 不把你计为在线玩家，防止被当成挂机刷资源；
- 自动传送到挂机区；
- 免疫怪物伤害或停止饥饿。

## 场景六：钱、礼包和便利小命令

| 命令 | 作用 |
| --- | --- |
| `/balance`、`/money` | 查看余额 |
| `/pay 玩家名 金额` | 给其他玩家转钱 |
| `/baltop` | 富豪榜（有些服关了） |
| `/kits` | 查看可领取的礼包 |
| `/kit 礼包名` | 领取礼包，通常有冷却 |
| `/hat` | 把手上的物品戴头上（再输一次拿下来） |
| `/craft` | 打开工作台界面 |
| `/echest` | 打开末影箱界面 |
| `/grindstone` | 打开砂轮界面 |
| `/whois 玩家名` | 查看玩家信息 |
| `/near [半径]` | 查看附近玩家 |
| `/getpos` | 查看当前坐标 |

`/echest`、`/craft` 这类命令在一些服务器属于「捐赠特权」，普通玩家用了会提示无权限，这是服务器配置，不是插件坏了。

## 权限不足是什么意思？

输入命令后看到 `You do not have permission to use this command`，原因通常是：

- 你的权限组没有对应节点，例如 `/home` 需要 `essentials.home`；
- 你的 VIP 到期了，权限组被自动降级；
- 这个功能被服务器关掉了。

可以输入 `/lp user 你的ID info` 查看自己的组（需要服务器开放对应权限），或者直接截图问管理。详见 [LuckPerms：看懂你的身份与权限]({{< relref "docs/minecraft/05-luckperms-for-players.md" >}})。

## 命令速查表

```text
【家】
/sethome [名字]     设置家
/home [名字]        回家
/delhome [名字]     删除家

【传送】
/tpa 玩家           请求去对方身边
/tpahere 玩家       请求对方来身边
/tpaccept           同意请求
/tpdeny             拒绝请求
/back               回到上一个位置 / 死亡地点
/spawn              回出生点
/warp [名字]        公共传送点

【交流】
/msg 玩家 内容      私聊
/r 内容             回复私聊
/mail send 玩家 内容 离线留言
/mail read          读邮件
/afk                切换挂机状态

【其他】
/balance            余额
/pay 玩家 金额      转账
/kits /kit [名字]   礼包
/hat /craft /echest 便利功能
```

## 常见问题

**Q：`/sethome` 提示 `Home limit reached`？**
A：家的数量到上限了。`/home` 列出后 `/delhome` 删掉不用的。想增加上限通常要升级 VIP。

**Q：`/tpa` 发出去没人理？**
A：对方可能 AFK 或拒绝。先私聊问一声，别连发十几次请求。

**Q：传送到一半被取消还进了冷却？**
A：传送倒计时期间移动、受伤或切换世界都会中断。站稳几秒再动。

**Q：`/back` 提示没权限？**
A：死亡返回需要单独的 `essentials.back.ondeath` 节点，很多服只给 VIP 或不给。这是服务器设定。

**Q：家消失了？**
A：先确认有没有输错名字（`/home` 不带参数看列表）；再看是不是服务器重置过世界或清理过数据；都不是就带 ID 和坐标找管理。

## 参考链接

- [EssentialsX 官网](https://essentialsx.net/)
- [EssentialsX 命令文档（社区整理）](https://wiki.dekatater.com/doku.php?id=plugins:essentialsx)
- 站内：[进服第一天]({{< relref "docs/minecraft/01-first-day.md" >}})
