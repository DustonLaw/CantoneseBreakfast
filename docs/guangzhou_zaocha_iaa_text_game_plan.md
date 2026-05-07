# 《一盅两件：广州早茶店》IAA文字经营游戏详细策划案

> 文档版本：v1.0  
> 类型：移动端 IAA 文字经营 / 轻模拟 / 收集养成  
> 题材：广州早茶、茶楼经营、街坊社交、点心研发  
> 建议平台：Android / iOS / 小游戏平台  
> 核心商业模式：IAA 为主，激励视频为主力，插屏与原生广告低频辅助  
> 数据方案：SQLite 本地库 + 云端配置表可选；本文附核心数据库 DDL 与种子数据

---

## 目录

1. 项目概述
2. 文化与市场定位
3. 玩家画像与设计目标
4. 核心体验与卖点
5. 世界观与剧情框架
6. 核心循环
7. 经营系统
8. 点心与菜单系统
9. 顾客系统
10. 员工系统
11. 店铺设施与分店系统
12. 事件系统
13. 任务、成就与收集
14. IAA 广告变现设计
15. 数值模型
16. UI/UX 与文本表现
17. 内容数据库设计
18. SQLite 数据库 DDL
19. 种子数据示例
20. 埋点与数据分析
21. MVP 范围与开发拆分
22. 风险与解决方案
23. 参考资料

---

## 1. 项目概述

### 1.1 一句话概念

玩家从西关街口的一间小茶档起步，通过经营茶市、研发点心、招揽街坊、处理茶楼人情世故，逐步把一家广州早茶店做成“得闲饮茶”的城市名片。

### 1.2 设计关键词

- **广州早茶**：一盅两件、虾饺、干蒸烧卖、叉烧包、蛋挞、茶位、开盖续水、叩谢礼。
- **文字经营**：低美术成本，以文字事件、订单选择、顾客反馈、菜单组合驱动体验。
- **轻量数值**：每局 3 到 8 分钟，一个营业日就是一次完整经营回合。
- **IAA 友好**：广告不打断主要经营过程，以“自愿获取补货、双倍结算、加速研发、挽回差评”为主要广告价值。
- **长期留存**：点心图鉴、街坊熟客、老字号升级、分店地图、节气茶点、每周美点。

### 1.3 游戏定位

| 项目 | 方案 |
|---|---|
| 游戏名称 | 一盅两件：广州早茶店 |
| 品类 | 文字经营 / 模拟经营 / 放置收集 |
| 核心用户 | 喜欢轻经营、餐厅题材、文字互动、地方文化的移动端玩家 |
| 单局时长 | 3 到 8 分钟 |
| 付费方式 | IAA 为主；可预留 IAP 扩展，但 MVP 不依赖 IAP |
| 美术规格 | 文字界面 + 少量图标 + 简易店铺背景 + 点心卡片 |
| 技术建议 | Unity / Cocos / Godot / Flutter 均可；数据层使用 SQLite 或 JSON 配置 |

### 1.4 设计目标

1. **让经营决策有取舍**：备货、排班、研发、服务速度、点心品质之间相互牵制。
2. **让广州味道变成玩法**：点心不是单纯商品，而是带有茶配、客群偏好、师傅手艺、节气变化的经营资产。
3. **让广告成为帮手而非惩罚**：玩家主动观看广告，用来解决“差一点就能更好”的需求。
4. **让文字产生画面感**：通过街坊闲聊、跑堂吆喝、茶壶续水、蒸笼出炉等文本反馈营造茶楼氛围。

---

## 2. 文化与市场定位

### 2.1 文化基底

本作参考广府饮茶习俗中的以下元素，并将其游戏化：

| 文化元素 | 游戏化表达 |
|---|---|
| 一盅两件 | 每位顾客的基础消费由“茶位 + 两件点心”构成 |
| 叹早茶 | 顾客满意度不只由味道决定，还受等待、环境、聊天氛围影响 |
| 开盖续水 | 茶水服务事件；及时处理可提高满意度与翻台效率 |
| 叩谢礼 | 服务细节文本反馈；可解锁“老广礼数”成就 |
| 推车仔 | 高峰期随机出现“抢手点心车”，考验库存与出餐速度 |
| 星期美点 | 每周限定研发主题，是长期活动与留存入口 |
| 老街坊熟客 | 熟客等级越高，越容易带来口碑传播与特殊剧情 |

### 2.2 题材差异化

市面餐厅经营游戏常集中在点击合成、装修、烹饪动作。本项目差异在于：

- 用**文字事件**表现茶楼的市井人情。
- 用**菜单数据库**驱动长期收集，而非只做数值升级。
- 用**广州早茶地域文化**形成强记忆点。
- 用**低频强收益广告点位**提高 IAA 转化，避免广告疲劳。

### 2.3 标题备选

| 名称 | 风格 | 说明 |
|---|---|---|
| 一盅两件：广州早茶店 | 最推荐 | 地域和玩法都明确 |
| 得闲饮茶 | 轻松生活感 | 适合偏治愈方向 |
| 西关茶楼记 | 剧情感强 | 更像章节经营叙事 |
| 虾饺出笼了 | 轻喜剧 | 年轻化传播强 |
| 老广茶市 | 地方感强 | 适合偏文化模拟 |

---

## 3. 玩家画像与设计目标

### 3.1 核心玩家

1. **轻度经营玩家**  
   喜欢餐厅、超市、农场、放置类游戏，接受广告换收益。

2. **文本互动玩家**  
   喜欢事件选择、经营日志、顾客评论、图鉴收集。

3. **岭南文化与美食爱好者**  
   对广州、粤菜、早茶、茶楼文化有兴趣。

4. **碎片时间玩家**  
   通勤、午休、睡前打开一局，完成一个营业日。

### 3.2 体验承诺

玩家每次上线都能完成三件事：

- 开一轮茶市，看到今日客人和订单。
- 解锁一点新内容，例如新点心、新顾客、新设施或新剧情。
- 通过广告或经营决策拿到可感知的收益提升。

---

## 4. 核心体验与卖点

### 4.1 核心卖点

1. **文字版茶楼烟火气**  
   顾客会催单、聊天、夸点心、投诉茶淡、问有没有靠窗位。

2. **点心研发像抽卡但不依赖付费**  
   玩家通过食材、师傅、茶配和事件解锁新品，形成收集循环。

3. **广告奖励自然嵌入经营情境**  
   看广告不是“拿金币”，而是“叫街口师傅临时送一筐鲜虾”“请老师傅指点一次火候”。

4. **广州地图成长**  
   从西关老街到天河商圈、珠江新城、游客区、老字号茶楼，分店对应不同客群与经营难题。

5. **熟客剧情**  
   老街坊、粤剧迷、退休阿伯、上班族、游客、食评 KOL 都会形成长期关系。

### 4.2 MVP 体验样例

玩家进入游戏后：

1. 今日天气：小雨。提示“雨天街坊来得慢，但愿意坐久一点”。
2. 玩家备货：虾仁 20、叉烧 12、澄面 30、茶叶 15。
3. 早市开始：第一桌老街坊点“普洱 + 虾饺 + 凤爪”。
4. 玩家选择优先出虾饺，凤爪等待。
5. 高峰期出现“旅游团进店”，茶位不足。
6. 玩家选择看激励视频，获得“临时加桌 2 张，持续本日”。
7. 收市结算：收入、口碑、熟客经验、研发灵感。
8. 玩家用灵感研发“黑松露素粉果”或升级蒸柜。

---

## 5. 世界观与剧情框架

### 5.1 背景故事

主角继承了外公在西关老街留下的小茶档。街坊都叫这间店“阿公茶档”。店面不大，只有三张圆桌、一台旧蒸柜和几把竹椅。主角原本只想把店铺简单收拾后转租，却在一次清晨开档时发现：那些每天来饮茶的老街坊，记得的不只是味道，还有几十年的人情。

于是主角决定留下来，把这间小茶档重新做起来。

### 5.2 章节结构

| 章节 | 名称 | 目标 | 解锁内容 |
|---|---|---|---|
| 第 1 章 | 街口第一笼 | 学会备货、接单、出餐 | 虾饺、叉烧包、普洱茶、老街坊 |
| 第 2 章 | 西关熟客 | 建立熟客关系 | 凤爪、排骨、艇仔粥、叩谢礼事件 |
| 第 3 章 | 星期美点 | 引入研发系统 | 每周限定点心、研发灵感、点心师傅 |
| 第 4 章 | 茶楼高峰 | 引入排队与翻台 | 卡座、推车仔、茶水阿姐 |
| 第 5 章 | 探店风波 | 引入 KOL 与评论 | 食评人、游客团、差评补救 |
| 第 6 章 | 老字号之路 | 引入分店与品牌 | 招牌升级、园林茶座、粤剧茶座 |
| 第 7 章 | 广府茶宴 | 高阶组合挑战 | 点心宴、主题茶市、城市荣誉 |

### 5.3 主要角色

| 角色 | 身份 | 功能 | 口头禅 |
|---|---|---|---|
| 主角 | 新任店主 | 玩家代入 | “今日一定要出好第一笼。” |
| 阿公 | 老店创办人 | 教程回忆、文化说明 | “茶可以淡，人情不可以淡。” |
| 芳姨 | 茶水阿姐 | 服务系统导师 | “开盖即系要续水啦。” |
| 坤叔 | 点心师傅 | 研发系统导师 | “虾饺皮要薄，手势要稳。” |
| 阿俊 | 年轻跑堂 | 高峰期与吐槽文本 | “又爆场？我跑快两步！” |
| 麦太 | 老街坊熟客 | 熟客剧情 | “照旧，一盅普洱，两件先。” |
| 林小姐 | 白领常客 | 午茶客群代表 | “中午得一个钟，快靓正最紧要。” |
| 阿Ken | 食评 KOL | 评分事件 | “这家店，有老味道。” |

---

## 6. 核心循环

### 6.1 单局循环：一个营业日

```text
查看今日情报
  -> 备货与排班
  -> 开市接客
  -> 订单处理 / 服务选择 / 随机事件
  -> 高峰挑战
  -> 收市结算
  -> 升级、研发、招募、广告奖励
  -> 进入下一日
```

### 6.2 长线循环

```text
营业日收益
  -> 菜品升级
  -> 口碑提升
  -> 新客群出现
  -> 解锁新区域
  -> 新食材与设施
  -> 更复杂订单与事件
  -> 更高广告价值点
```

### 6.3 经营决策三角

| 决策方向 | 收益 | 风险 |
|---|---|---|
| 多备货 | 高峰不缺货 | 食材过期、成本高 |
| 快出餐 | 翻台快 | 品质下降、差评概率高 |
| 提品质 | 口碑高、熟客成长快 | 出餐慢、队伍变长 |
| 多上新品 | 吸引年轻客与游客 | 备货复杂、失败率高 |
| 多看广告 | 短期收益提高 | 过度依赖会影响节奏，需要限制频率 |

---

## 7. 经营系统

### 7.1 核心资源

| 资源 | 说明 | 主要来源 | 主要消耗 |
|---|---|---|---|
| 现金 cash | 基础货币 | 售卖点心、任务、广告双倍 | 采购、升级、招募 |
| 口碑 reputation | 解锁客流与区域 | 好评、熟客、任务 | 差评、卫生事件 |
| 灵感 inspiration | 研发点心 | 收市总结、特殊顾客、广告 | 研发新品、改良配方 |
| 街坊情谊 neighbor_favor | 熟客社交货币 | 老街坊满意、剧情选择 | 解锁熟客故事、特殊帮忙 |
| 食材 ingredients | 菜品生产材料 | 采购、供应商、广告补货 | 出餐、研发 |
| 体力 stamina | 员工工作能力 | 休息、茶点福利 | 高峰出餐、事件处理 |
| 卫生 hygiene | 店铺安全评分 | 清洁、设施升级 | 忙碌、突发事件 |
| 茶香 tea_aroma | 茶水服务质量 | 好茶叶、茶艺设施 | 高客流时下降 |

### 7.2 营业日阶段

| 阶段 | 游戏时间 | 玩法重点 | 事件类型 |
|---|---:|---|---|
| 备货 | 05:30 | 采购、排班、菜单选择 | 食材价格、天气提示 |
| 开市 | 07:00 | 第一批熟客，低压力 | 教程、口碑事件 |
| 早高峰 | 08:30 | 排队、缺货、等待 | 推车仔、催单、加桌 |
| 午前 | 10:30 | 游客、商务客、家庭客 | 大单、特殊偏好 |
| 收尾 | 12:30 | 清库存、处理差评 | 打包、剩余食材 |
| 结算 | 13:30 | 收益、口碑、广告奖励 | 双倍收益、复盘 |

### 7.3 店铺状态

| 状态 | 范围 | 影响 |
|---|---:|---|
| 客流 heat | 0-999 | 决定每阶段来客数量 |
| 翻台率 table_turnover | 0-300% | 影响单位时间订单数 |
| 出餐能力 kitchen_speed | 0-999 | 影响等待时间 |
| 环境 comfort | 0-999 | 影响坐店顾客耐心 |
| 茶水服务 tea_service | 0-999 | 影响基础满意度 |
| 点心品质 dimsum_quality | 0-999 | 影响售价倍率、好评、复购 |
| 品牌 brand | 0-999 | 解锁高价值客群 |

### 7.4 订单处理方式

文字经营不做复杂实时操作，而采用“订单队列 + 关键选择”。

每桌订单包含：

```text
顾客类型：老街坊
茶位：普洱
点心：虾饺 x1、凤爪 x1、叉烧包 x1
耐心：80
偏好：传统、热气、不要等太久
特殊文本：麦太说今天要赶去买菜，叫你“快少少”。
```

玩家选择：

1. **按顺序出餐**：稳定，无额外风险。
2. **优先蒸点**：适合热销点心，可能让其他顾客等待。
3. **推荐替代**：缺货时推荐相似菜品，成功看顾客偏好。
4. **赠茶安抚**：消耗茶香，提升耐心。
5. **广告急救**：看激励视频获得临时补货或加速。

---

## 8. 点心与菜单系统

### 8.1 菜品分类

| 分类 | 例子 | 经营特点 |
|---|---|---|
| 茶位 | 普洱、铁观音、菊普、香片 | 提供基础收入和满意度加成 |
| 蒸点 | 虾饺、干蒸烧卖、凤爪、排骨 | 早高峰主力，依赖蒸柜 |
| 包点 | 叉烧包、奶黄包、流沙包 | 成本较低，适合大众客群 |
| 肠粉 | 牛肉肠、鲜虾肠、叉烧肠 | 出餐快，适合白领 |
| 粥粉面 | 艇仔粥、及第粥、云吞面 | 坐店时间长，提升客单价 |
| 煎炸 | 咸水角、春卷、萝卜糕 | 香气加成，卫生压力更高 |
| 甜点 | 蛋挞、马拉糕、椰汁糕 | 家庭客、游客偏好 |
| 创新点 | 黑松露素粉果、金汤虾饺 | 高客单价，高研发门槛 |

### 8.2 菜品属性

每道菜品使用以下属性驱动：

| 字段 | 类型 | 说明 |
|---|---|---|
| item_id | string | 菜品 ID |
| name | string | 菜名 |
| category | enum | 菜品分类 |
| unlock_level | int | 解锁等级 |
| base_price | int | 基础售价 |
| base_cost | int | 基础成本 |
| cook_time | int | 出餐时间，单位秒 |
| station | enum | 蒸、煎、炸、煮、烤、茶水 |
| flavor_tags | string[] | 鲜、甜、酥、软糯、传统、创新等 |
| popularity_tags | string[] | 老街坊、游客、白领、家庭等 |
| freshness_decay | float | 过期速度 |
| quality_weight | float | 对口碑影响权重 |
| upgrade_curve | enum | 升级曲线 |

### 8.3 点心升级

每道点心有 5 个星级。

| 星级 | 变化 | 说明 |
|---:|---|---|
| 1 星 | 解锁基础售卖 | 默认品质 |
| 2 星 | 成本 -5% | 熟练采购和备料 |
| 3 星 | 售价 +10% | 顾客愿意多付 |
| 4 星 | 出餐时间 -8% | 工序熟练 |
| 5 星 | 解锁专属文本与熟客偏好 | 形成招牌菜 |

### 8.4 菜品研发

研发由三类输入组成：

```text
研发灵感 + 主食材 + 师傅技能 = 候选新品
```

例子：

| 主食材 | 技能方向 | 可能产物 |
|---|---|---|
| 鲜虾 | 澄面皮技巧 | 虾饺 |
| 叉烧 | 发酵面团 | 叉烧包 |
| 牛肉 | 肠粉炉 | 牛肉肠 |
| 蛋奶 | 烘烤 | 蛋挞 |
| 香菇 + 素菜 | 创新粉果 | 黑松露素粉果 |

### 8.5 茶配系统

茶不是独立装饰，而是影响满意度。

| 茶 | 适配点心 | 效果 |
|---|---|---|
| 普洱 | 凤爪、排骨、叉烧包 | 油腻感 -10，老街坊满意 +5 |
| 铁观音 | 虾饺、烧卖、鲜虾肠 | 鲜味感知 +5 |
| 菊普 | 煎炸、咸水角、萝卜糕 | 火气投诉概率 -10% |
| 香片 | 甜点、蛋挞、马拉糕 | 家庭客满意 +5 |
| 寿眉 | 粥粉面 | 坐店时长 +5%，客单价 +3% |

---

## 9. 顾客系统

### 9.1 顾客类型

| 顾客 ID | 名称 | 消费能力 | 耐心 | 偏好 | 特殊机制 |
|---|---|---:|---:|---|---|
| old_neighbor | 老街坊 | 中 | 高 | 传统、茶水、稳定 | 可成为熟客，带口碑 |
| retiree_opera | 粤剧迷阿伯 | 中 | 高 | 茶香、坐得舒服 | 下午茶座剧情 |
| office_worker | 白领 | 中高 | 低 | 快速、肠粉、打包 | 等待惩罚高 |
| tourist | 外地游客 | 高 | 中 | 招牌、拍照、新奇 | 受 KOL 影响 |
| family | 家庭客 | 中高 | 中 | 甜点、环境、儿童友好 | 一桌点单多 |
| business | 商务茶客 | 高 | 中 | 包间、服务、品质 | 投诉影响大 |
| food_kol | 食评 KOL | 高 | 中 | 特色、品质、故事 | 触发流量或差评 |
| student | 学生 | 低 | 中 | 便宜、甜点、活动 | 易参与限时任务 |

### 9.2 顾客满意度

顾客满意度由以下部分组成：

```text
满意度 = 点心品质分 + 茶配分 + 等待分 + 环境分 + 服务分 + 偏好命中分 + 事件修正
```

建议范围：0 到 100。

| 分数 | 结果 |
|---:|---|
| 90-100 | 五星好评，可能成为熟客 |
| 75-89 | 满意，正常复购 |
| 60-74 | 一般，不加口碑 |
| 40-59 | 轻微不满，可能给出建议 |
| 0-39 | 差评，扣口碑，触发补救机会 |

### 9.3 熟客等级

| 等级 | 名称 | 条件 | 效果 |
|---:|---|---|---|
| 1 | 认得你 | 满意 3 次 | 偶尔带朋友来 |
| 2 | 照旧 | 满意 8 次 | 点单更快，减少等待惩罚 |
| 3 | 街坊 | 满意 15 次 | 提供小道消息，提前知道事件 |
| 4 | 老友记 | 满意 30 次 | 解锁专属剧情和招牌推荐 |
| 5 | 自己人 | 满意 60 次 | 高概率抵消一次差评或带来特殊客流 |

### 9.4 顾客文本例子

```text
麦太把茶壶盖斜斜搭在壶边，笑着看你：
“后生仔，识做啦？”

芳姨在旁边提醒：
“开盖就系要续水，快啲，茶淡咗就冇意思。”
```

```text
游客举起手机：
“这个透明皮的虾饺好漂亮，可以拍照吗？”

你选择：
A. 让他拍，还送上一句点心故事。游客满意 +10，排队速度 -5。
B. 先请他趁热吃。点心品质感知 +8，社交传播不变。
```

---

## 10. 员工系统

### 10.1 员工岗位

| 岗位 | 作用 | 核心属性 |
|---|---|---|
| 点心师傅 | 决定菜品品质与研发成功率 | 手艺、稳定、创新 |
| 茶水阿姐 | 决定茶位满意度与续水速度 | 茶艺、服务、观察 |
| 跑堂 | 决定接单与翻台速度 | 速度、亲和、抗压 |
| 收银 | 决定结算效率与小费 | 算账、礼貌、细心 |
| 采购 | 决定食材成本与新鲜度 | 议价、眼光、人脉 |
| 清洁工 | 决定卫生状态 | 效率、细致、稳定 |

### 10.2 员工属性

| 属性 | 范围 | 影响 |
|---|---:|---|
| skill | 1-999 | 专业能力 |
| speed | 1-999 | 处理速度 |
| stamina | 1-999 | 单日可工作强度 |
| charm | 1-999 | 顾客满意度 |
| creativity | 1-999 | 研发成功率 |
| reliability | 1-999 | 失误率 |

### 10.3 员工品质

| 品质 | 颜色建议 | 特点 |
|---|---|---|
| 普通 | 灰 | 成本低，能力单一 |
| 熟手 | 蓝 | 有一个岗位技能 |
| 名师 | 紫 | 有专属菜品加成 |
| 老字号传人 | 橙 | 有剧情与稀有技能 |

### 10.4 员工技能例子

| 技能 | 岗位 | 效果 |
|---|---|---|
| 薄皮十三褶 | 点心师傅 | 虾饺品质 +12，研发虾类点心成功率 +10% |
| 火候稳阵 | 点心师傅 | 蒸点失败率 -15% |
| 眼观六路 | 茶水阿姐 | 开盖续水事件自动成功率 +20% |
| 快脚七 | 跑堂 | 高峰期等待惩罚 -8% |
| 熟人价 | 采购 | 传统食材成本 -5% |
| 光洁如新 | 清洁 | 卫生每日恢复 +15 |

---

## 11. 店铺设施与分店系统

### 11.1 设施类型

| 设施 | 作用 | 升级方向 |
|---|---|---|
| 蒸柜 | 蒸点出餐能力 | 容量、速度、品质稳定 |
| 肠粉炉 | 肠粉类出餐能力 | 速度、口感、午市适配 |
| 烤炉 | 蛋挞与酥点 | 温控、批量、香气 |
| 茶水台 | 茶位服务 | 续水速度、茶香、茶类解锁 |
| 圆桌 | 座位数 | 翻台、家庭客容量 |
| 卡座 | 舒适度 | 白领、商务客满意 |
| 包间 | 高消费客群 | 商务订单、投诉权重 |
| 招牌 | 客流与品牌 | 游客、KOL、口碑扩散 |
| 后厨冷柜 | 食材保鲜 | 降低过期损耗 |
| 粤剧茶座 | 文化氛围 | 粤剧迷、长者、下午茶活动 |

### 11.2 分店地图

| 区域 | 特点 | 主要客群 | 解锁条件 |
|---|---|---|---|
| 西关老街 | 传统、熟客多 | 老街坊、家庭客 | 初始 |
| 北京路商圈 | 游客多、翻台快 | 游客、学生 | 口碑 300 |
| 天河写字楼 | 午市强、等待敏感 | 白领、商务 | 口碑 800 + 现金 20000 |
| 珠江新城 | 客单高、品质要求高 | 商务、KOL | 品牌 500 |
| 白云游客区 | 波动大、活动多 | 游客团、家庭 | 完成第 5 章 |
| 园林茶座 | 高端、慢节奏 | 长者、文化客 | 完成老字号任务 |

### 11.3 分店差异化

每家分店不是单纯复制，而有独立修正：

```text
西关老街：熟客经验 +20%，创新点心销量 -10%
天河写字楼：午市客流 +30%，等待惩罚 +20%
珠江新城：客单价 +25%，差评口碑损失 +30%
游客区：游客客流 +50%，菜品拍照标签收益 +15%
```

---

## 12. 事件系统

### 12.1 事件类型

| 类型 | 触发时机 | 作用 |
|---|---|---|
| 天气事件 | 开市前 | 改变客流和耐心 |
| 食材事件 | 采购时 | 改变成本、新鲜度、供应量 |
| 顾客事件 | 营业中 | 产生选择题和即时结果 |
| 设施事件 | 高峰中 | 造成故障或临时收益 |
| 口碑事件 | 收市后 | 影响次日客流 |
| 剧情事件 | 特定条件 | 解锁人物、章节、设施 |
| 广告机会事件 | 关键压力点 | 提供自愿广告补救 |

### 12.2 事件设计原则

1. **每个事件至少有两个可理解选择**。
2. **不要把唯一正确答案藏在广告后**。
3. **广告选项是“更舒服”，不是“必须”**。
4. **事件结果要有文字反馈**，让数值变化有情绪价值。
5. **老广礼数类事件应偏文化表现，不惩罚不了解文化的玩家**。

### 12.3 事件样例

#### 事件：茶壶开盖

```text
一桌老街坊把茶壶盖掀开半边，继续聊着街口新开的糖水铺。
芳姨向你递了个眼神：这是要续水。
```

| 选项 | 条件 | 结果 |
|---|---|---|
| 立刻续水 | 茶水阿姐空闲 | 满意 +8，茶香 -2 |
| 先出餐再续 | 后厨繁忙 | 等待 +10 秒，满意 +2 |
| 让新人练手 | 有跑堂 | 30% 失误，成功则员工经验 +10 |

#### 事件：KOL 探店

```text
一个举着手机稳定器的年轻人走进店里，镜头扫过蒸笼和招牌。
他问：“老板，第一次来应该点什么？”
```

| 选项 | 结果 |
|---|---|
| 推荐招牌虾饺 | 若虾饺品质 >= 70，获得流量；否则容易被吐槽 |
| 推荐套餐 | 客单价 +20%，但需要多种库存 |
| 讲阿公故事 | 品牌 +10，出餐变慢 |
| 广告选项：请老师傅现场指导一笼 | 看激励视频，本次招牌品质临时 +15 |

#### 事件：鲜虾涨价

```text
采购阿叔皱着眉头说：“今日靓虾少，价钱硬咗少少。”
```

| 选项 | 结果 |
|---|---|
| 照买靓虾 | 成本 +20%，虾类品质 +8 |
| 改推叉烧包 | 虾类供应 -50%，包点销量 +15% |
| 少量采购 | 成本正常，但高峰可能缺货 |
| 广告选项：联系熟人补一筐 | 看激励视频，获得额外鲜虾 10 份 |

---

## 13. 任务、成就与收集

### 13.1 日常任务

| 任务 | 目标 | 奖励 |
|---|---|---|
| 今日第一笼 | 完成 5 桌订单 | 现金、灵感 |
| 茶水不断 | 处理 3 次续水 | 口碑 |
| 不浪费食材 | 过期损耗低于 5% | 现金 |
| 招牌推荐 | 售出 10 份招牌点心 | 点心经验 |
| 老街坊满意 | 老街坊满意度平均 80+ | 街坊情谊 |

### 13.2 周常任务

| 任务 | 目标 | 奖励 |
|---|---|---|
| 星期美点 | 研发或售卖限定点心 | 稀有灵感 |
| 高峰不乱 | 早高峰无差评 | 设施材料 |
| 茶楼人情 | 完成 5 个熟客事件 | 熟客礼物 |
| 点心图鉴 | 点亮 3 个新品 | 抽取员工券 |

### 13.3 成就

| 成就 | 条件 | 奖励 |
|---|---|---|
| 一盅两件 | 完成第一桌茶位 + 两件点心订单 | 现金 500 |
| 开盖识做 | 第一次成功续水 | 茶香上限 +2 |
| 虾饺出笼 | 虾饺升到 3 星 | 虾饺专属文本 |
| 得闲饮茶 | 累计营业 30 日 | 招牌装饰 |
| 老友记 | 任意熟客达到 5 级 | 熟客头像框 |
| 爆场都稳 | 高峰 20 桌无差评 | 蒸柜升级材料 |

### 13.4 图鉴系统

图鉴分为：

1. **点心图鉴**：菜品、来源、口味、适配茶、招牌文本。
2. **茶叶图鉴**：茶类、适配客群、服务事件。
3. **街坊图鉴**：熟客故事、偏好、解锁奖励。
4. **茶楼器物图鉴**：蒸笼、茶壶、点心车、旧报纸、账本。
5. **广州街景图鉴**：西关骑楼、商圈茶楼、园林酒家等。

---

## 14. IAA 广告变现设计

### 14.1 总原则

本作采用 IAA 主导，广告点位围绕“补救、加速、翻倍、惊喜”设计。

**不建议做法：**

- 不在顾客订单处理中强制插屏。
- 不在玩家失败瞬间强制插屏。
- 不把关键剧情锁在广告后。
- 不让广告奖励永久破坏经济平衡。

**建议做法：**

- 激励视频给明确、即时、可量化的收益。
- 插屏只出现在自然断点，如收市后、章节切换后。
- Banner 只放在低操作压力页面，如店铺主页、图鉴页。
- 原生广告包装为“街口报纸”“城市公告”“茶楼小票背面推荐”，但必须清晰标识广告。
- 为每个广告位设置冷却、日上限和用户分层。

### 14.2 广告点位总表

| 广告位 ID | 类型 | 触发位置 | 奖励 | 冷却 | 日上限 | 优先级 |
|---|---|---|---|---:|---:|---:|
| rv_double_daily | 激励视频 | 收市结算 | 当日现金 x2，上限受等级限制 | 0 | 3 | 最高 |
| rv_urgent_supply | 激励视频 | 缺货事件 | 随机补货或指定食材 +N | 180 秒 | 8 | 高 |
| rv_patience_boost | 激励视频 | 排队过长 | 全体顾客耐心 +20，持续本阶段 | 300 秒 | 5 | 高 |
| rv_master_hint | 激励视频 | 研发失败前 | 本次研发成功率 +25% | 600 秒 | 3 | 中高 |
| rv_bad_review_fix | 激励视频 | 收到差评后 | 获得一次补救选择，最多抵消 50% 口碑损失 | 900 秒 | 2 | 高 |
| rv_offline_income | 激励视频 | 离线收益页 | 离线现金 x2 | 0 | 2 | 高 |
| rv_temp_table | 激励视频 | 爆场事件 | 临时加桌 +2，持续本日 | 600 秒 | 2 | 中 |
| int_day_end | 插屏 | 收市结算后 | 无直接奖励 | 240 秒 | 6 | 中 |
| int_chapter_transition | 插屏 | 章节切换 | 无直接奖励 | 600 秒 | 3 | 低 |
| banner_lobby | Banner | 店铺主页 | 无 | 常驻但可关闭刷新 | - | 低 |
| native_notice_board | 原生广告 | 公告栏 | 无或轻奖励 | 300 秒 | 8 | 低 |

### 14.3 激励视频设计

#### 14.3.1 双倍收市

触发：收市结算页。  
文案：

```text
街坊帮你把今日茶点推荐给更多人。
观看广告：今日现金收益翻倍
```

奖励：

```text
reward_cash = min(today_cash, double_cap_by_level)
```

限制：

- 新手前 2 个营业日可免费体验一次，不播放广告。
- 第 3 日开始显示广告入口。
- 日上限 3 次，防止刷收益。

#### 14.3.2 急速补货

触发：高峰期关键食材不足。  
文案：

```text
街口供应商刚好有一批新鲜虾仁。
观看广告：立即补充鲜虾 x10
```

奖励规则：

- 根据缺货菜品推断食材。
- 补货数量为当前店铺等级需求的 20% 到 35%。
- 不直接给大量现金，避免绕过采购系统。

#### 14.3.3 挽回差评

触发：收市后出现低满意顾客评论。  
文案：

```text
芳姨建议你亲自回访这桌客人。
观看广告：获得一次补救机会
```

补救选择：

| 补救 | 效果 |
|---|---|
| 送茶券 | 口碑损失 -30%，现金 -100 |
| 道歉回访 | 口碑损失 -50%，街坊情谊 +2 |
| 解释原因 | 仅当事件由缺货导致时，口碑损失 -40% |

### 14.4 插屏广告设计

插屏只在自然断点出现：

1. 收市结算点击“继续”后。
2. 章节剧情完整结束后。
3. 连续游戏 8 分钟以上，且刚离开经营主界面。

频控建议：

```text
if player_day <= 2: 不显示插屏
if time_since_last_interstitial < 240s: 不显示
if session_interstitial_count >= 3: 不显示
if player_just_watched_rewarded_video_within_60s: 不显示
```

### 14.5 Banner 与原生广告

Banner 页面：

- 店铺主页底部。
- 图鉴页底部。
- 离线收益页底部。

不出现页面：

- 订单处理主界面。
- 事件选择弹窗。
- 剧情对话关键页面。

原生广告包装：

- 公告栏广告。
- 报纸广告。
- 小票广告。

必须清晰标记“广告”，不能伪装成系统消息。

### 14.6 广告用户分层

| 用户类型 | 行为 | 策略 |
|---|---|---|
| 新手用户 | 第 1 到 2 日 | 少广告，重点教学 |
| 主动广告用户 | 经常看激励视频 | 提供更多高价值激励入口，但控制经济上限 |
| 广告敏感用户 | 频繁关闭或流失风险高 | 降低插屏频率，保留自愿激励 |
| 高留存用户 | D7+ | 推图鉴、研发、活动广告点位 |
| 低收益用户 | 不看广告 | 保证可正常通关，用任务引导而非强迫 |

### 14.7 IAA 经济安全

广告奖励上限由配置表控制：

```text
广告奖励 <= 玩家当前阶段正常 1 到 1.5 局收益
补货广告 <= 当前阶段单日消耗的 20% 到 35%
研发广告只提高成功率，不直接解锁最高级点心
差评补救广告只减少损失，不制造额外收益
```

---

## 15. 数值模型

### 15.1 点心品质

```text
quality = clamp(
  base_quality
  + chef_skill * 0.06
  + facility_quality_bonus
  + ingredient_freshness * 0.20
  + tea_pairing_bonus
  - rush_penalty
  - overwork_penalty
  + random(-3, 3),
  0, 100
)
```

字段说明：

| 字段 | 建议范围 | 说明 |
|---|---:|---|
| base_quality | 30-80 | 菜品基础品质 |
| chef_skill | 1-999 | 员工技能 |
| facility_quality_bonus | 0-20 | 设施加成 |
| ingredient_freshness | 0-100 | 食材新鲜度 |
| tea_pairing_bonus | -5 到 10 | 茶配 |
| rush_penalty | 0-20 | 加急出餐惩罚 |
| overwork_penalty | 0-15 | 员工疲劳惩罚 |

### 15.2 等待分

```text
wait_score = clamp(100 - max(0, wait_time - patience_time) * wait_penalty_rate, 0, 100)
```

顾客最终等待相关满意：

```text
wait_satisfaction = wait_score * customer_wait_weight
```

白领的 `customer_wait_weight` 高，老街坊低。

### 15.3 顾客满意度

```text
satisfaction = clamp(
  quality * 0.35
  + wait_score * 0.25
  + comfort * 0.15
  + tea_service * 0.10
  + preference_match * 0.10
  + event_bonus * 0.05,
  0, 100
)
```

### 15.4 单桌收入

```text
order_income = sum(item_price * quantity) * satisfaction_multiplier * district_price_multiplier
```

满意倍率：

| 满意度 | 倍率 | 说明 |
|---:|---:|---|
| 90+ | 1.15 | 小费与主动加单 |
| 75-89 | 1.00 | 正常 |
| 60-74 | 0.95 | 不加单 |
| 40-59 | 0.85 | 可能少点 |
| <40 | 0.70 | 投诉、免单概率 |

### 15.5 客流模型

```text
customers = base_flow
  * district_flow_multiplier
  * day_of_week_multiplier
  * weather_multiplier
  * reputation_multiplier
  * event_multiplier
```

```text
reputation_multiplier = 1 + min(reputation, 2000) / 4000
```

### 15.6 食材损耗

```text
spoilage = max(0, stock_after_day - cold_storage_capacity) * spoilage_rate
```

保鲜设施降低 `spoilage_rate`。

### 15.7 口碑变化

```text
reputation_delta = good_reviews * 3 + perfect_reviews * 8 - bad_reviews * 10 + event_reputation_delta
```

### 15.8 研发成功率

```text
research_success_rate = clamp(
  base_rate
  + chef_creativity * 0.05
  + ingredient_rarity_bonus
  + inspiration_quality_bonus
  + facility_bonus
  + ad_bonus,
  5,
  95
)
```

广告加成建议固定为 +25%，但总成功率不超过 95%。

---

## 16. UI/UX 与文本表现

### 16.1 主界面结构

```text
顶部：现金 / 口碑 / 灵感 / 今日时段
中部：店铺状态卡 + 当前订单队列
底部：备货、菜单、员工、设施、图鉴、开市按钮
```

### 16.2 营业界面

```text
左侧：顾客队列
中部：当前桌详情与文本
右侧：后厨队列、食材库存、员工状态
底部：操作按钮：出餐 / 推荐 / 续水 / 加急 / 广告帮忙
```

### 16.3 结算界面

展示顺序：

1. 今日收入。
2. 最受欢迎点心。
3. 最满意顾客。
4. 差评与原因。
5. 食材损耗。
6. 获得灵感。
7. 广告双倍入口。

### 16.4 文本风格

原则：

- 普通说明用普通话，人物口吻适量加入粤语词。
- 粤语后尽量通过语境解释，不影响非广州玩家理解。
- 少用复杂方言长句，避免阅读门槛过高。
- 每次经营反馈应有短句，节奏轻快。

例子：

```text
蒸柜一开，虾饺皮透着淡淡粉红。麦太点点头：“今次皮够薄。”
```

```text
阿俊端着三笼点心从人缝里挤出来：“借过借过，热辣辣！”
```

```text
茶壶盖半掀着，像在悄悄提醒你：该续水了。
```

---

## 17. 内容数据库设计

### 17.1 数据库选型

MVP 建议使用：

- **SQLite**：本地单机数据、离线体验、易于调试。
- **JSON/CSV 配置导入**：策划使用表格维护，构建时导入 SQLite。
- **云端配置可选**：广告位、数值平衡、活动内容建议可远程配置。

### 17.2 数据分层

| 层级 | 表类型 | 说明 |
|---|---|---|
| 静态配置 | `_def` 结尾表 | 菜品、食材、顾客、设施、员工、广告位等 |
| 玩家存档 | `player_`、`branch_`、`inventory_` | 玩家进度、店铺状态、库存等 |
| 运行记录 | `day_run`、`order_record`、`ad_impression_log` | 单局和埋点数据 |
| 本地化 | `localization_text` | 文本多语言扩展 |
| 版本控制 | `balance_version`、`migration_log` | 数据版本与迁移 |

### 17.3 核心实体关系

```text
player_profile 1 - N branch
branch 1 - N branch_facility
branch 1 - N inventory_stack
branch 1 - N staff_instance
menu_item_def N - N ingredient_def through recipe_ingredient
customer_archetype_def N - N menu_item_def through customer_preference
chapter_def 1 - N level_def
level_def 1 - N random_event_def
ad_placement_def 1 - N ad_reward_rule_def
```

---

## 18. SQLite 数据库 DDL

> 说明：以下 DDL 可直接作为 SQLite 初始化脚本基础。字段保留了足够扩展空间，MVP 可以先实现核心表。

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS balance_version (
    version_id TEXT PRIMARY KEY,
    version_name TEXT NOT NULL,
    created_at TEXT NOT NULL,
    is_active INTEGER NOT NULL DEFAULT 0,
    notes TEXT
);

CREATE TABLE IF NOT EXISTS player_profile (
    player_id TEXT PRIMARY KEY,
    nickname TEXT NOT NULL DEFAULT '新店主',
    created_at TEXT NOT NULL,
    last_login_at TEXT,
    current_day INTEGER NOT NULL DEFAULT 1,
    current_chapter_id TEXT,
    tutorial_step INTEGER NOT NULL DEFAULT 0,
    reputation INTEGER NOT NULL DEFAULT 0,
    brand INTEGER NOT NULL DEFAULT 0,
    neighbor_favor INTEGER NOT NULL DEFAULT 0,
    inspiration INTEGER NOT NULL DEFAULT 0,
    total_cash_earned INTEGER NOT NULL DEFAULT 0,
    total_orders_served INTEGER NOT NULL DEFAULT 0,
    total_ads_watched INTEGER NOT NULL DEFAULT 0,
    settings_json TEXT DEFAULT '{}'
);

CREATE TABLE IF NOT EXISTS currency_wallet (
    player_id TEXT NOT NULL,
    currency_type TEXT NOT NULL,
    amount INTEGER NOT NULL DEFAULT 0,
    updated_at TEXT NOT NULL,
    PRIMARY KEY (player_id, currency_type),
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS restaurant_branch (
    branch_id TEXT PRIMARY KEY,
    player_id TEXT NOT NULL,
    branch_def_id TEXT NOT NULL,
    branch_name TEXT NOT NULL,
    district_id TEXT NOT NULL,
    opened_day INTEGER NOT NULL DEFAULT 1,
    level INTEGER NOT NULL DEFAULT 1,
    comfort INTEGER NOT NULL DEFAULT 50,
    hygiene INTEGER NOT NULL DEFAULT 80,
    tea_service INTEGER NOT NULL DEFAULT 50,
    kitchen_speed INTEGER NOT NULL DEFAULT 50,
    table_count INTEGER NOT NULL DEFAULT 3,
    seat_count INTEGER NOT NULL DEFAULT 12,
    active_menu_json TEXT DEFAULT '[]',
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS district_def (
    district_id TEXT PRIMARY KEY,
    district_name TEXT NOT NULL,
    unlock_condition TEXT,
    base_flow INTEGER NOT NULL,
    price_multiplier REAL NOT NULL DEFAULT 1.0,
    flow_multiplier REAL NOT NULL DEFAULT 1.0,
    main_customer_tags TEXT NOT NULL DEFAULT '[]',
    description TEXT
);

CREATE TABLE IF NOT EXISTS ingredient_def (
    ingredient_id TEXT PRIMARY KEY,
    ingredient_name TEXT NOT NULL,
    category TEXT NOT NULL,
    base_cost INTEGER NOT NULL,
    freshness_hours INTEGER NOT NULL DEFAULT 24,
    rarity INTEGER NOT NULL DEFAULT 1,
    supplier_tags TEXT NOT NULL DEFAULT '[]',
    description TEXT
);

CREATE TABLE IF NOT EXISTS inventory_stack (
    branch_id TEXT NOT NULL,
    ingredient_id TEXT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 0,
    freshness INTEGER NOT NULL DEFAULT 100,
    updated_at TEXT NOT NULL,
    PRIMARY KEY (branch_id, ingredient_id),
    FOREIGN KEY (branch_id) REFERENCES restaurant_branch(branch_id) ON DELETE CASCADE,
    FOREIGN KEY (ingredient_id) REFERENCES ingredient_def(ingredient_id)
);

CREATE TABLE IF NOT EXISTS menu_item_def (
    item_id TEXT PRIMARY KEY,
    item_name TEXT NOT NULL,
    category TEXT NOT NULL,
    station TEXT NOT NULL,
    unlock_level INTEGER NOT NULL DEFAULT 1,
    unlock_condition TEXT,
    base_price INTEGER NOT NULL,
    base_cost INTEGER NOT NULL,
    cook_time_sec INTEGER NOT NULL,
    base_quality INTEGER NOT NULL DEFAULT 50,
    freshness_decay REAL NOT NULL DEFAULT 1.0,
    flavor_tags TEXT NOT NULL DEFAULT '[]',
    customer_tags TEXT NOT NULL DEFAULT '[]',
    tea_pairing_tags TEXT NOT NULL DEFAULT '[]',
    description TEXT,
    story_text TEXT
);

CREATE TABLE IF NOT EXISTS player_menu_item (
    player_id TEXT NOT NULL,
    item_id TEXT NOT NULL,
    star_level INTEGER NOT NULL DEFAULT 1,
    exp INTEGER NOT NULL DEFAULT 0,
    is_unlocked INTEGER NOT NULL DEFAULT 0,
    unlocked_at TEXT,
    sold_count INTEGER NOT NULL DEFAULT 0,
    perfect_count INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (player_id, item_id),
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES menu_item_def(item_id)
);

CREATE TABLE IF NOT EXISTS recipe_ingredient (
    item_id TEXT NOT NULL,
    ingredient_id TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    is_core INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (item_id, ingredient_id),
    FOREIGN KEY (item_id) REFERENCES menu_item_def(item_id) ON DELETE CASCADE,
    FOREIGN KEY (ingredient_id) REFERENCES ingredient_def(ingredient_id)
);

CREATE TABLE IF NOT EXISTS tea_def (
    tea_id TEXT PRIMARY KEY,
    tea_name TEXT NOT NULL,
    base_price INTEGER NOT NULL,
    base_cost INTEGER NOT NULL,
    unlock_level INTEGER NOT NULL DEFAULT 1,
    aroma_bonus INTEGER NOT NULL DEFAULT 0,
    pairing_tags TEXT NOT NULL DEFAULT '[]',
    customer_tags TEXT NOT NULL DEFAULT '[]',
    description TEXT
);

CREATE TABLE IF NOT EXISTS customer_archetype_def (
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT NOT NULL,
    spending_power INTEGER NOT NULL,
    patience INTEGER NOT NULL,
    wait_weight REAL NOT NULL DEFAULT 1.0,
    quality_weight REAL NOT NULL DEFAULT 1.0,
    comfort_weight REAL NOT NULL DEFAULT 1.0,
    preferred_tags TEXT NOT NULL DEFAULT '[]',
    disliked_tags TEXT NOT NULL DEFAULT '[]',
    unlock_condition TEXT,
    special_mechanic TEXT,
    description TEXT
);

CREATE TABLE IF NOT EXISTS customer_preference (
    customer_id TEXT NOT NULL,
    item_id TEXT NOT NULL,
    preference_score INTEGER NOT NULL DEFAULT 0,
    comment_text TEXT,
    PRIMARY KEY (customer_id, item_id),
    FOREIGN KEY (customer_id) REFERENCES customer_archetype_def(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES menu_item_def(item_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS regular_customer (
    regular_id TEXT PRIMARY KEY,
    player_id TEXT NOT NULL,
    customer_id TEXT NOT NULL,
    display_name TEXT NOT NULL,
    friendship_level INTEGER NOT NULL DEFAULT 0,
    friendship_exp INTEGER NOT NULL DEFAULT 0,
    visit_count INTEGER NOT NULL DEFAULT 0,
    last_visit_day INTEGER DEFAULT 0,
    story_stage INTEGER NOT NULL DEFAULT 0,
    is_unlocked INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES customer_archetype_def(customer_id)
);

CREATE TABLE IF NOT EXISTS staff_def (
    staff_def_id TEXT PRIMARY KEY,
    staff_name TEXT NOT NULL,
    role TEXT NOT NULL,
    rarity INTEGER NOT NULL DEFAULT 1,
    base_skill INTEGER NOT NULL,
    base_speed INTEGER NOT NULL,
    base_stamina INTEGER NOT NULL,
    base_charm INTEGER NOT NULL,
    base_creativity INTEGER NOT NULL,
    base_reliability INTEGER NOT NULL,
    hire_cost INTEGER NOT NULL,
    skill_tags TEXT NOT NULL DEFAULT '[]',
    description TEXT
);

CREATE TABLE IF NOT EXISTS staff_instance (
    staff_id TEXT PRIMARY KEY,
    player_id TEXT NOT NULL,
    branch_id TEXT,
    staff_def_id TEXT NOT NULL,
    level INTEGER NOT NULL DEFAULT 1,
    exp INTEGER NOT NULL DEFAULT 0,
    stamina_current INTEGER NOT NULL DEFAULT 100,
    mood INTEGER NOT NULL DEFAULT 80,
    hired_at TEXT NOT NULL,
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES restaurant_branch(branch_id) ON DELETE SET NULL,
    FOREIGN KEY (staff_def_id) REFERENCES staff_def(staff_def_id)
);

CREATE TABLE IF NOT EXISTS staff_skill_def (
    skill_id TEXT PRIMARY KEY,
    skill_name TEXT NOT NULL,
    role TEXT NOT NULL,
    effect_type TEXT NOT NULL,
    effect_value REAL NOT NULL,
    condition_json TEXT DEFAULT '{}',
    description TEXT
);

CREATE TABLE IF NOT EXISTS staff_skill_link (
    staff_def_id TEXT NOT NULL,
    skill_id TEXT NOT NULL,
    unlock_level INTEGER NOT NULL DEFAULT 1,
    PRIMARY KEY (staff_def_id, skill_id),
    FOREIGN KEY (staff_def_id) REFERENCES staff_def(staff_def_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES staff_skill_def(skill_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS facility_def (
    facility_id TEXT PRIMARY KEY,
    facility_name TEXT NOT NULL,
    facility_type TEXT NOT NULL,
    max_level INTEGER NOT NULL DEFAULT 5,
    unlock_condition TEXT,
    base_cost INTEGER NOT NULL,
    effect_json TEXT NOT NULL DEFAULT '{}',
    description TEXT
);

CREATE TABLE IF NOT EXISTS branch_facility (
    branch_id TEXT NOT NULL,
    facility_id TEXT NOT NULL,
    level INTEGER NOT NULL DEFAULT 0,
    installed_at TEXT,
    PRIMARY KEY (branch_id, facility_id),
    FOREIGN KEY (branch_id) REFERENCES restaurant_branch(branch_id) ON DELETE CASCADE,
    FOREIGN KEY (facility_id) REFERENCES facility_def(facility_id)
);

CREATE TABLE IF NOT EXISTS chapter_def (
    chapter_id TEXT PRIMARY KEY,
    chapter_name TEXT NOT NULL,
    chapter_order INTEGER NOT NULL,
    unlock_condition TEXT,
    intro_text TEXT,
    complete_reward_json TEXT DEFAULT '{}'
);

CREATE TABLE IF NOT EXISTS level_def (
    level_id TEXT PRIMARY KEY,
    chapter_id TEXT NOT NULL,
    level_order INTEGER NOT NULL,
    level_name TEXT NOT NULL,
    target_json TEXT NOT NULL DEFAULT '{}',
    base_flow INTEGER NOT NULL DEFAULT 10,
    difficulty INTEGER NOT NULL DEFAULT 1,
    event_pool_tags TEXT NOT NULL DEFAULT '[]',
    reward_json TEXT NOT NULL DEFAULT '{}',
    FOREIGN KEY (chapter_id) REFERENCES chapter_def(chapter_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS random_event_def (
    event_id TEXT PRIMARY KEY,
    event_name TEXT NOT NULL,
    event_type TEXT NOT NULL,
    trigger_phase TEXT NOT NULL,
    weight INTEGER NOT NULL DEFAULT 100,
    min_day INTEGER NOT NULL DEFAULT 1,
    condition_json TEXT DEFAULT '{}',
    event_text TEXT NOT NULL,
    choice_json TEXT NOT NULL,
    cooldown_days INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS day_run (
    run_id TEXT PRIMARY KEY,
    player_id TEXT NOT NULL,
    branch_id TEXT NOT NULL,
    day_number INTEGER NOT NULL,
    level_id TEXT,
    started_at TEXT NOT NULL,
    ended_at TEXT,
    weather TEXT,
    total_customers INTEGER NOT NULL DEFAULT 0,
    served_customers INTEGER NOT NULL DEFAULT 0,
    bad_reviews INTEGER NOT NULL DEFAULT 0,
    perfect_reviews INTEGER NOT NULL DEFAULT 0,
    cash_earned INTEGER NOT NULL DEFAULT 0,
    cost_spent INTEGER NOT NULL DEFAULT 0,
    reputation_delta INTEGER NOT NULL DEFAULT 0,
    inspiration_delta INTEGER NOT NULL DEFAULT 0,
    ads_watched INTEGER NOT NULL DEFAULT 0,
    result_json TEXT DEFAULT '{}',
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES restaurant_branch(branch_id) ON DELETE CASCADE,
    FOREIGN KEY (level_id) REFERENCES level_def(level_id)
);

CREATE TABLE IF NOT EXISTS order_record (
    order_id TEXT PRIMARY KEY,
    run_id TEXT NOT NULL,
    customer_id TEXT NOT NULL,
    regular_id TEXT,
    table_no INTEGER,
    created_at_phase TEXT NOT NULL,
    wait_time_sec INTEGER NOT NULL DEFAULT 0,
    satisfaction INTEGER NOT NULL DEFAULT 0,
    income INTEGER NOT NULL DEFAULT 0,
    status TEXT NOT NULL DEFAULT 'pending',
    feedback_text TEXT,
    FOREIGN KEY (run_id) REFERENCES day_run(run_id) ON DELETE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES customer_archetype_def(customer_id),
    FOREIGN KEY (regular_id) REFERENCES regular_customer(regular_id)
);

CREATE TABLE IF NOT EXISTS order_item_record (
    order_item_id TEXT PRIMARY KEY,
    order_id TEXT NOT NULL,
    item_id TEXT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    final_quality INTEGER NOT NULL DEFAULT 0,
    final_price INTEGER NOT NULL DEFAULT 0,
    was_recommended INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY (order_id) REFERENCES order_record(order_id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES menu_item_def(item_id)
);

CREATE TABLE IF NOT EXISTS ad_placement_def (
    placement_id TEXT PRIMARY KEY,
    placement_name TEXT NOT NULL,
    ad_type TEXT NOT NULL,
    trigger_scene TEXT NOT NULL,
    reward_type TEXT,
    reward_rule_json TEXT DEFAULT '{}',
    cooldown_sec INTEGER NOT NULL DEFAULT 0,
    daily_cap INTEGER NOT NULL DEFAULT 0,
    unlock_day INTEGER NOT NULL DEFAULT 1,
    priority INTEGER NOT NULL DEFAULT 0,
    is_active INTEGER NOT NULL DEFAULT 1,
    description TEXT
);

CREATE TABLE IF NOT EXISTS ad_impression_log (
    log_id TEXT PRIMARY KEY,
    player_id TEXT NOT NULL,
    placement_id TEXT NOT NULL,
    run_id TEXT,
    shown_at TEXT NOT NULL,
    ad_type TEXT NOT NULL,
    completed INTEGER NOT NULL DEFAULT 0,
    reward_granted INTEGER NOT NULL DEFAULT 0,
    reward_json TEXT DEFAULT '{}',
    network_name TEXT,
    revenue_micros INTEGER DEFAULT 0,
    currency_code TEXT DEFAULT 'USD',
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE,
    FOREIGN KEY (placement_id) REFERENCES ad_placement_def(placement_id),
    FOREIGN KEY (run_id) REFERENCES day_run(run_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS quest_def (
    quest_id TEXT PRIMARY KEY,
    quest_name TEXT NOT NULL,
    quest_type TEXT NOT NULL,
    target_json TEXT NOT NULL,
    reward_json TEXT NOT NULL,
    unlock_condition TEXT,
    reset_type TEXT NOT NULL DEFAULT 'none',
    description TEXT
);

CREATE TABLE IF NOT EXISTS quest_progress (
    player_id TEXT NOT NULL,
    quest_id TEXT NOT NULL,
    progress_json TEXT NOT NULL DEFAULT '{}',
    is_completed INTEGER NOT NULL DEFAULT 0,
    completed_at TEXT,
    PRIMARY KEY (player_id, quest_id),
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE,
    FOREIGN KEY (quest_id) REFERENCES quest_def(quest_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS achievement_def (
    achievement_id TEXT PRIMARY KEY,
    achievement_name TEXT NOT NULL,
    target_json TEXT NOT NULL,
    reward_json TEXT DEFAULT '{}',
    description TEXT
);

CREATE TABLE IF NOT EXISTS player_achievement (
    player_id TEXT NOT NULL,
    achievement_id TEXT NOT NULL,
    unlocked_at TEXT,
    PRIMARY KEY (player_id, achievement_id),
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE,
    FOREIGN KEY (achievement_id) REFERENCES achievement_def(achievement_id)
);

CREATE TABLE IF NOT EXISTS localization_text (
    text_key TEXT NOT NULL,
    locale TEXT NOT NULL,
    text_value TEXT NOT NULL,
    PRIMARY KEY (text_key, locale)
);

CREATE TABLE IF NOT EXISTS economy_log (
    log_id TEXT PRIMARY KEY,
    player_id TEXT NOT NULL,
    source_type TEXT NOT NULL,
    currency_type TEXT NOT NULL,
    amount INTEGER NOT NULL,
    balance_after INTEGER NOT NULL,
    ref_id TEXT,
    created_at TEXT NOT NULL,
    FOREIGN KEY (player_id) REFERENCES player_profile(player_id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_day_run_player_day ON day_run(player_id, day_number);
CREATE INDEX IF NOT EXISTS idx_order_record_run ON order_record(run_id);
CREATE INDEX IF NOT EXISTS idx_ad_log_player_placement_time ON ad_impression_log(player_id, placement_id, shown_at);
CREATE INDEX IF NOT EXISTS idx_inventory_branch ON inventory_stack(branch_id);
CREATE INDEX IF NOT EXISTS idx_staff_player_branch ON staff_instance(player_id, branch_id);
CREATE INDEX IF NOT EXISTS idx_menu_category ON menu_item_def(category);
```

---

## 19. 种子数据示例

### 19.1 地区数据

```sql
INSERT INTO district_def
(district_id, district_name, unlock_condition, base_flow, price_multiplier, flow_multiplier, main_customer_tags, description)
VALUES
('xiguan_old_street', '西关老街', 'default', 12, 1.00, 1.00, '["old_neighbor","family"]', '熟客多，节奏稳，是新手店铺所在地。'),
('beijing_road', '北京路商圈', 'reputation>=300', 18, 1.05, 1.25, '["tourist","student"]', '游客和年轻人较多，适合招牌点心与甜点。'),
('tianhe_office', '天河写字楼', 'reputation>=800;cash>=20000', 22, 1.15, 1.35, '["office_worker","business"]', '午市强，白领等待惩罚高。'),
('zhujiang_new_town', '珠江新城', 'brand>=500', 20, 1.35, 1.10, '["business","food_kol"]', '客单价高，但品质和服务要求高。'),
('baiyun_tourist', '白云游客区', 'chapter>=5', 25, 1.10, 1.45, '["tourist","family"]', '客流波动大，适合活动和拍照点心。');
```

### 19.2 食材数据

```sql
INSERT INTO ingredient_def
(ingredient_id, ingredient_name, category, base_cost, freshness_hours, rarity, supplier_tags, description)
VALUES
('shrimp', '鲜虾仁', 'seafood', 12, 12, 2, '["morning_market","premium"]', '虾饺、鲜虾肠的核心食材。'),
('pork', '猪肉', 'meat', 6, 18, 1, '["morning_market"]', '烧卖、肉丸、排骨类基础食材。'),
('char_siu', '叉烧', 'roast', 9, 18, 2, '["roast_shop"]', '叉烧包与叉烧肠核心食材。'),
('wheat_starch', '澄面', 'grain', 3, 72, 1, '["dry_goods"]', '虾饺皮常用基础材料。'),
('flour', '面粉', 'grain', 2, 72, 1, '["dry_goods"]', '包点、酥点基础材料。'),
('rice_milk', '米浆', 'grain', 3, 10, 1, '["fresh_mill"]', '肠粉类基础材料。'),
('egg', '鸡蛋', 'dairy', 4, 24, 1, '["morning_market"]', '蛋挞、马拉糕等甜点常用。'),
('milk', '牛奶', 'dairy', 5, 24, 1, '["cold_chain"]', '蛋挞和奶黄包材料。'),
('tea_leaf_puer', '普洱茶叶', 'tea', 5, 168, 1, '["tea_shop"]', '传统茶位基础茶叶。'),
('chicken_feet', '凤爪', 'meat', 7, 16, 1, '["morning_market"]', '豉汁凤爪核心食材。'),
('spare_rib', '排骨', 'meat', 10, 16, 2, '["morning_market"]', '蒸排骨核心食材。'),
('taro', '芋头', 'vegetable', 4, 48, 1, '["vegetable_market"]', '芋角、芋头糕常用。'),
('radish', '萝卜', 'vegetable', 3, 48, 1, '["vegetable_market"]', '萝卜糕核心食材。'),
('truffle', '黑松露', 'premium', 35, 24, 5, '["premium"]', '创新高价点心材料。');
```

### 19.3 菜品数据

```sql
INSERT INTO menu_item_def
(item_id, item_name, category, station, unlock_level, unlock_condition, base_price, base_cost, cook_time_sec, base_quality, freshness_decay, flavor_tags, customer_tags, tea_pairing_tags, description, story_text)
VALUES
('tea_puer', '普洱茶位', 'tea', 'tea_bar', 1, 'default', 8, 2, 20, 55, 0.2, '["tea","traditional"]', '["old_neighbor","business"]', '["rich"]', '最稳妥的传统茶位。', '茶色温润，适合慢慢叹。'),
('har_gow', '虾饺', 'steam', 'steamer', 1, 'default', 18, 9, 90, 62, 1.0, '["fresh","traditional","signature"]', '["old_neighbor","tourist","food_kol"]', '["tieguanyin","puer"]', '透明薄皮裹着鲜虾，是茶市招牌。', '蒸笼一开，虾仁的粉红透过薄皮。'),
('siu_mai', '干蒸烧卖', 'steam', 'steamer', 1, 'default', 16, 7, 80, 58, 1.0, '["savory","traditional"]', '["old_neighbor","family"]', '["puer"]', '肉香饱满，适合高峰稳定出餐。', '一笼烧卖上桌，街坊点头说够火候。'),
('char_siu_bao', '叉烧包', 'bun', 'steamer', 1, 'default', 14, 5, 75, 55, 0.9, '["sweet_savory","traditional"]', '["old_neighbor","student","family"]', '["puer","jasmine"]', '成本低、接受度高的新手主力。', '白白胖胖的包子裂开笑口，叉烧香气冒出来。'),
('egg_tart', '蛋挞', 'dessert', 'oven', 2, 'facility:oven', 12, 5, 120, 54, 0.8, '["sweet","crispy"]', '["tourist","family","student"]', '["jasmine"]', '外酥内嫩，适合家庭客和游客。', '刚出炉的蛋挞边缘微微焦香。'),
('phoenix_claw', '豉汁凤爪', 'steam', 'steamer', 2, 'chapter>=2', 15, 6, 100, 56, 1.0, '["savory","rich","traditional"]', '["old_neighbor","retiree_opera"]', '["puer","chrysanthemum_puer"]', '老街坊喜爱的传统蒸点。', '凤爪软糯入味，茶客慢慢啃得认真。'),
('steamed_rib', '豉汁蒸排骨', 'steam', 'steamer', 2, 'chapter>=2', 17, 8, 110, 58, 1.0, '["savory","rich"]', '["old_neighbor","business"]', '["puer"]', '客单价稳定，适合午前客群。', '排骨带着豆豉香，热气腾腾。'),
('shrimp_rice_roll', '鲜虾肠粉', 'rice_roll', 'rice_roll_stove', 3, 'facility:rice_roll_stove', 20, 10, 70, 60, 1.1, '["fresh","smooth"]', '["office_worker","tourist"]', '["tieguanyin"]', '出餐快，午市表现好。', '肠粉滑过碟面，酱油香气刚刚好。'),
('beef_rice_roll', '牛肉肠粉', 'rice_roll', 'rice_roll_stove', 3, 'facility:rice_roll_stove', 17, 7, 65, 57, 1.1, '["savory","smooth"]', '["office_worker","student"]', '["puer"]', '适合白领和学生，速度优势明显。', '阿俊端着肠粉说：快靓正，趁热。'),
('boat_congee', '艇仔粥', 'congee', 'stove', 3, 'chapter>=2', 16, 6, 130, 55, 0.7, '["warm","soft"]', '["old_neighbor","retiree_opera","family"]', '["shoumei"]', '提高坐店时长，适合慢节奏客群。', '粥面撒着葱花，热气在碗边打转。'),
('radish_cake', '香煎萝卜糕', 'pan_fry', 'pan', 4, 'facility:pan', 14, 5, 85, 56, 0.9, '["crispy","savory"]', '["family","student","tourist"]', '["chrysanthemum_puer"]', '香气吸引排队客，但会增加油烟与卫生压力。', '萝卜糕煎到边角金黄。'),
('truffle_veggie_fun_gor', '黑松露素粉果', 'innovation', 'steamer', 5, 'research:innovation', 36, 18, 140, 68, 1.0, '["premium","innovation","vegetarian"]', '["food_kol","business","tourist"]', '["tieguanyin"]', '高端创新点心，适合商圈与探店。', '黑松露香气一出，隔壁桌都望了过来。');
```

### 19.4 配方数据

```sql
INSERT INTO recipe_ingredient (item_id, ingredient_id, quantity, is_core) VALUES
('tea_puer', 'tea_leaf_puer', 1, 1),
('har_gow', 'shrimp', 2, 1),
('har_gow', 'wheat_starch', 1, 1),
('siu_mai', 'pork', 2, 1),
('siu_mai', 'shrimp', 1, 0),
('char_siu_bao', 'char_siu', 1, 1),
('char_siu_bao', 'flour', 2, 1),
('egg_tart', 'egg', 1, 1),
('egg_tart', 'milk', 1, 1),
('egg_tart', 'flour', 1, 0),
('phoenix_claw', 'chicken_feet', 2, 1),
('steamed_rib', 'spare_rib', 2, 1),
('shrimp_rice_roll', 'shrimp', 2, 1),
('shrimp_rice_roll', 'rice_milk', 1, 1),
('beef_rice_roll', 'pork', 1, 0),
('beef_rice_roll', 'rice_milk', 1, 1),
('boat_congee', 'rice_milk', 2, 1),
('radish_cake', 'radish', 2, 1),
('radish_cake', 'flour', 1, 0),
('truffle_veggie_fun_gor', 'truffle', 1, 1),
('truffle_veggie_fun_gor', 'wheat_starch', 1, 1);
```

### 19.5 茶数据

```sql
INSERT INTO tea_def
(tea_id, tea_name, base_price, base_cost, unlock_level, aroma_bonus, pairing_tags, customer_tags, description)
VALUES
('puer', '普洱', 8, 2, 1, 5, '["rich","traditional"]', '["old_neighbor","business"]', '传统稳妥，适合油香较重的蒸点。'),
('tieguanyin', '铁观音', 10, 3, 2, 7, '["fresh","seafood"]', '["tourist","food_kol"]', '香气清扬，适合鲜虾类点心。'),
('chrysanthemum_puer', '菊普', 9, 3, 2, 6, '["fried","rich"]', '["old_neighbor","family"]', '适合煎炸点心，降低火气投诉。'),
('jasmine', '香片', 8, 2, 1, 4, '["sweet","dessert"]', '["family","student"]', '适合甜点与轻松客群。'),
('shoumei', '寿眉', 11, 4, 4, 8, '["warm","congee"]', '["retiree_opera","business"]', '适合慢坐细品。');
```

### 19.6 顾客数据

```sql
INSERT INTO customer_archetype_def
(customer_id, customer_name, spending_power, patience, wait_weight, quality_weight, comfort_weight, preferred_tags, disliked_tags, unlock_condition, special_mechanic, description)
VALUES
('old_neighbor', '老街坊', 60, 85, 0.8, 1.1, 1.0, '["traditional","tea"]', '["too_expensive"]', 'default', 'regular_growth_bonus', '熟悉茶楼礼数，重视稳定味道。'),
('retiree_opera', '粤剧迷阿伯', 65, 90, 0.7, 1.0, 1.3, '["traditional","warm","tea"]', '["noisy"]', 'chapter>=2', 'opera_event', '喜欢慢慢坐，环境越舒服越满意。'),
('office_worker', '白领', 80, 45, 1.6, 0.9, 0.8, '["fast","rice_roll","takeaway"]', '["slow"]', 'district:tianhe_office', 'rush_order', '时间紧，愿意为效率付费。'),
('tourist', '外地游客', 90, 65, 1.0, 1.2, 1.0, '["signature","photo","sweet"]', '["ordinary"]', 'reputation>=200', 'share_bonus', '喜欢招牌菜和有故事的点心。'),
('family', '家庭客', 85, 70, 1.0, 1.0, 1.2, '["sweet","comfort","variety"]', '["spicy"]', 'chapter>=2', 'large_order', '点单多，适合圆桌和甜点。'),
('business', '商务茶客', 130, 60, 1.1, 1.4, 1.4, '["premium","private_room","service"]', '["dirty","slow"]', 'brand>=300', 'high_review_impact', '客单价高，差评影响也大。'),
('food_kol', '食评 KOL', 120, 60, 1.2, 1.6, 1.0, '["signature","innovation","story"]', '["bad_quality"]', 'chapter>=5', 'traffic_or_bad_review', '探店可能带来流量，也可能放大问题。'),
('student', '学生', 45, 65, 1.0, 0.8, 0.7, '["cheap","sweet","activity"]', '["expensive"]', 'district:beijing_road', 'event_participation', '价格敏感，喜欢活动和甜点。');
```

### 19.7 顾客偏好数据

```sql
INSERT INTO customer_preference (customer_id, item_id, preference_score, comment_text) VALUES
('old_neighbor', 'har_gow', 12, '皮薄馅靓，有旧时味。'),
('old_neighbor', 'phoenix_claw', 10, '凤爪够软，茶都饮多杯。'),
('old_neighbor', 'tea_puer', 8, '普洱稳阵。'),
('office_worker', 'shrimp_rice_roll', 14, '快，滑，够饱。'),
('office_worker', 'beef_rice_roll', 12, '午休食这个刚刚好。'),
('tourist', 'har_gow', 15, '这个一定要拍照。'),
('tourist', 'egg_tart', 10, '刚出炉很好吃。'),
('family', 'egg_tart', 14, '小朋友最喜欢。'),
('business', 'truffle_veggie_fun_gor', 15, '有新意，适合招待客人。'),
('food_kol', 'truffle_veggie_fun_gor', 18, '有记忆点，值得出片。'),
('student', 'char_siu_bao', 10, '便宜又顶肚。');
```

### 19.8 员工与技能数据

```sql
INSERT INTO staff_skill_def
(skill_id, skill_name, role, effect_type, effect_value, condition_json, description)
VALUES
('thin_wrapper_13', '薄皮十三褶', 'chef', 'item_quality_bonus', 12, '{"item_tags":["har_gow"]}', '虾饺品质提高。'),
('steady_fire', '火候稳阵', 'chef', 'fail_rate_reduce', 0.15, '{"station":"steamer"}', '蒸点失败率降低。'),
('watchful_tea', '眼观六路', 'tea_server', 'tea_event_auto_success', 0.20, '{}', '更容易及时续水。'),
('fast_runner', '快脚七', 'runner', 'wait_penalty_reduce', 0.08, '{"phase":"peak"}', '高峰期等待惩罚降低。'),
('familiar_price', '熟人价', 'buyer', 'ingredient_cost_reduce', 0.05, '{"rarity_lte":2}', '普通食材采购成本降低。'),
('shine_clean', '光洁如新', 'cleaner', 'hygiene_recover', 15, '{}', '每日卫生恢复提高。');

INSERT INTO staff_def
(staff_def_id, staff_name, role, rarity, base_skill, base_speed, base_stamina, base_charm, base_creativity, base_reliability, hire_cost, skill_tags, description)
VALUES
('staff_kun_uncle', '坤叔', 'chef', 4, 85, 55, 70, 50, 75, 90, 8000, '["thin_wrapper_13","steady_fire"]', '老师傅，擅长传统蒸点。'),
('staff_fang_auntie', '芳姨', 'tea_server', 3, 70, 65, 80, 85, 40, 88, 5000, '["watchful_tea"]', '熟悉街坊，续水快准。'),
('staff_ajun', '阿俊', 'runner', 2, 45, 85, 75, 70, 35, 65, 2500, '["fast_runner"]', '年轻跑堂，腿脚快。'),
('staff_ho_buyer', '何叔', 'buyer', 3, 65, 50, 70, 60, 45, 80, 4500, '["familiar_price"]', '认识不少市场档主。'),
('staff_clean_ming', '明姐', 'cleaner', 2, 55, 60, 85, 50, 30, 90, 2200, '["shine_clean"]', '做事细心，店里总是亮堂。');

INSERT INTO staff_skill_link (staff_def_id, skill_id, unlock_level) VALUES
('staff_kun_uncle', 'thin_wrapper_13', 1),
('staff_kun_uncle', 'steady_fire', 3),
('staff_fang_auntie', 'watchful_tea', 1),
('staff_ajun', 'fast_runner', 1),
('staff_ho_buyer', 'familiar_price', 1),
('staff_clean_ming', 'shine_clean', 1);
```

### 19.9 设施数据

```sql
INSERT INTO facility_def
(facility_id, facility_name, facility_type, max_level, unlock_condition, base_cost, effect_json, description)
VALUES
('old_steamer', '旧式蒸柜', 'kitchen', 5, 'default', 1000, '{"kitchen_speed":10,"steam_quality":5}', '初始蒸点设备。'),
('rice_roll_stove', '肠粉炉', 'kitchen', 5, 'chapter>=3', 2500, '{"rice_roll_speed":20}', '解锁肠粉类点心。'),
('small_oven', '小烤炉', 'kitchen', 5, 'level>=2', 2000, '{"dessert_unlock":1,"dessert_quality":5}', '解锁蛋挞等烘烤点心。'),
('tea_counter', '茶水台', 'service', 5, 'default', 1200, '{"tea_service":15,"tea_aroma":5}', '提高茶位满意度。'),
('round_table', '圆桌', 'seat', 10, 'default', 800, '{"seat_count":4,"comfort":3}', '增加座位，适合家庭客。'),
('booth_seat', '卡座', 'seat', 5, 'chapter>=4', 3000, '{"comfort":18,"office_worker_bonus":5}', '提升白领和商务客满意度。'),
('private_room', '小包间', 'seat', 5, 'brand>=300', 8000, '{"business_unlock":1,"comfort":25}', '高端商务客需要。'),
('signboard', '老字号招牌', 'brand', 5, 'chapter>=3', 5000, '{"brand":30,"tourist_flow":0.1}', '提高品牌和游客客流。'),
('cold_storage', '后厨冷柜', 'storage', 5, 'level>=2', 2500, '{"spoilage_reduce":0.2,"storage_capacity":30}', '降低食材损耗。'),
('opera_teahouse', '粤剧茶座', 'culture', 5, 'chapter>=6', 10000, '{"retiree_opera_flow":0.2,"comfort":20}', '增强文化氛围。');
```

### 19.10 章节与关卡数据

```sql
INSERT INTO chapter_def
(chapter_id, chapter_name, chapter_order, unlock_condition, intro_text, complete_reward_json)
VALUES
('chapter_01', '街口第一笼', 1, 'default', '阿公茶档重新开门，第一笼虾饺要稳。', '{"cash":1000,"inspiration":20}'),
('chapter_02', '西关熟客', 2, 'reputation>=100', '熟客开始回来了，茶水和礼数都要跟上。', '{"neighbor_favor":30}'),
('chapter_03', '星期美点', 3, 'reputation>=300', '茶楼要有新意，坤叔提起了当年的星期美点。', '{"inspiration":100}'),
('chapter_04', '茶楼高峰', 4, 'reputation>=600', '人多起来，真正考验翻台和后厨。', '{"cash":5000}'),
('chapter_05', '探店风波', 5, 'brand>=300', '镜头来了，好评和差评都会被放大。', '{"brand":100}');

INSERT INTO level_def
(level_id, chapter_id, level_order, level_name, target_json, base_flow, difficulty, event_pool_tags, reward_json)
VALUES
('level_01_01', 'chapter_01', 1, '重新开档', '{"serve_customers":5,"bad_reviews_max":1}', 6, 1, '["tutorial","tea"]', '{"cash":500}'),
('level_01_02', 'chapter_01', 2, '第一波街坊', '{"serve_customers":8,"satisfaction_avg":65}', 8, 1, '["neighbor","supply"]', '{"inspiration":20}'),
('level_02_01', 'chapter_02', 1, '开盖续水', '{"tea_events_success":2}', 10, 2, '["tea","neighbor"]', '{"neighbor_favor":20}'),
('level_03_01', 'chapter_03', 1, '研发新品', '{"research_success":1}', 12, 3, '["research","supply"]', '{"inspiration":50}'),
('level_04_01', 'chapter_04', 1, '早高峰爆场', '{"serve_customers":18,"bad_reviews_max":2}', 18, 4, '["peak","ad_opportunity"]', '{"cash":3000}'),
('level_05_01', 'chapter_05', 1, '第一次探店', '{"kol_satisfaction_min":75}', 16, 5, '["kol","brand"]', '{"brand":80}');
```

### 19.11 事件数据

```sql
INSERT INTO random_event_def
(event_id, event_name, event_type, trigger_phase, weight, min_day, condition_json, event_text, choice_json, cooldown_days)
VALUES
('event_open_lid_refill', '茶壶开盖', 'service', 'business', 120, 1, '{"tea_service_gte":0}', '一桌老街坊把茶壶盖掀开半边，继续聊着街口新开的糖水铺。芳姨向你递了个眼神：这是要续水。', '[{"id":"refill_now","text":"立刻续水","effect":{"satisfaction":8,"tea_aroma":-2}},{"id":"after_food","text":"先出餐再续","effect":{"wait_sec":10,"satisfaction":2}},{"id":"trainee_try","text":"让新人练手","effect":{"staff_exp":10,"fail_rate":0.3}}]', 1),
('event_shrimp_price_up', '鲜虾涨价', 'supply', 'prepare', 100, 2, '{"ingredient":"shrimp"}', '采购阿叔皱着眉头说：“今日靓虾少，价钱硬咗少少。”', '[{"id":"buy_good","text":"照买靓虾","effect":{"shrimp_cost_multiplier":1.2,"shrimp_quality":8}},{"id":"push_bao","text":"改推叉烧包","effect":{"shrimp_supply_multiplier":0.5,"bun_sales":0.15}},{"id":"watch_ad_supply","text":"联系熟人补一筐","ad_placement":"rv_urgent_supply","effect":{"ingredient":"shrimp","quantity":10}}]', 2),
('event_kol_visit', 'KOL 探店', 'customer', 'business', 60, 5, '{"brand_gte":100}', '一个举着手机稳定器的年轻人走进店里，镜头扫过蒸笼和招牌。他问：“老板，第一次来应该点什么？”', '[{"id":"recommend_signature","text":"推荐招牌虾饺","effect":{"check_item_quality":"har_gow"}},{"id":"recommend_set","text":"推荐套餐","effect":{"income_multiplier":1.2,"stock_pressure":1.2}},{"id":"tell_story","text":"讲阿公故事","effect":{"brand":10,"wait_sec":15}},{"id":"watch_ad_master","text":"请老师傅现场指导一笼","ad_placement":"rv_master_hint","effect":{"signature_quality_temp":15}}]', 3),
('event_peak_queue', '门口排长龙', 'peak', 'peak', 100, 3, '{"queue_gte":5}', '门口排起长龙，阿俊一边擦汗一边问：“老板，要不要加桌？”', '[{"id":"normal_queue","text":"按顺序来","effect":{"stable":1}},{"id":"rush_service","text":"加快出餐","effect":{"kitchen_speed":15,"quality_penalty":8}},{"id":"watch_ad_table","text":"临时加两张桌","ad_placement":"rv_temp_table","effect":{"temp_table":2}}]', 1),
('event_rainy_morning', '小雨早晨', 'weather', 'prepare', 80, 1, '{"weather":"rain"}', '小雨打在骑楼檐边，街坊来得慢些，但愿意坐久一点。', '[{"id":"warm_congee","text":"主推艇仔粥","effect":{"congee_sales":0.2}},{"id":"hot_tea","text":"茶水备足","effect":{"tea_service":5,"tea_cost":2}}]', 1);
```

### 19.12 广告位数据

```sql
INSERT INTO ad_placement_def
(placement_id, placement_name, ad_type, trigger_scene, reward_type, reward_rule_json, cooldown_sec, daily_cap, unlock_day, priority, is_active, description)
VALUES
('rv_double_daily', '收市收益翻倍', 'rewarded_video', 'day_end', 'cash_multiplier', '{"multiplier":2,"cap_formula":"level_cap"}', 0, 3, 3, 100, 1, '收市结算页的主力激励视频。'),
('rv_urgent_supply', '急速补货', 'rewarded_video', 'ingredient_shortage', 'ingredient', '{"quantity_formula":"daily_need_25_percent"}', 180, 8, 2, 90, 1, '缺货时提供指定或相关食材补充。'),
('rv_patience_boost', '安抚排队', 'rewarded_video', 'queue_pressure', 'buff', '{"patience_add":20,"duration_phase":"current"}', 300, 5, 3, 85, 1, '排队过长时增加耐心。'),
('rv_master_hint', '老师傅指点', 'rewarded_video', 'research_or_kol', 'buff', '{"quality_add":15,"research_rate_add":0.25}', 600, 3, 4, 80, 1, '研发或重要出餐前提高成功率。'),
('rv_bad_review_fix', '差评补救', 'rewarded_video', 'bad_review', 'repair', '{"reputation_loss_reduce_max":0.5}', 900, 2, 4, 90, 1, '差评后获得补救选择。'),
('rv_offline_income', '离线收益翻倍', 'rewarded_video', 'offline_income', 'cash_multiplier', '{"multiplier":2,"cap_hours":8}', 0, 2, 3, 70, 1, '离线收益页激励视频。'),
('rv_temp_table', '临时加桌', 'rewarded_video', 'peak_queue', 'buff', '{"temp_table":2,"duration":"day"}', 600, 2, 3, 75, 1, '爆场时增加临时桌位。'),
('int_day_end', '收市后插屏', 'interstitial', 'after_day_end_continue', NULL, '{}', 240, 6, 3, 40, 1, '自然断点低频插屏。'),
('int_chapter_transition', '章节切换插屏', 'interstitial', 'chapter_transition', NULL, '{}', 600, 3, 4, 30, 1, '章节切换时低频插屏。'),
('banner_lobby', '主页 Banner', 'banner', 'lobby', NULL, '{}', 0, 0, 3, 10, 1, '只在低操作页面显示。'),
('native_notice_board', '公告栏原生广告', 'native', 'notice_board', NULL, '{}', 300, 8, 4, 20, 1, '公告栏广告，需明确标识。');
```

### 19.13 任务与成就数据

```sql
INSERT INTO quest_def
(quest_id, quest_name, quest_type, target_json, reward_json, unlock_condition, reset_type, description)
VALUES
('daily_first_steam', '今日第一笼', 'daily', '{"serve_orders":5}', '{"cash":300,"inspiration":5}', 'default', 'daily', '完成 5 桌订单。'),
('daily_refill_tea', '茶水不断', 'daily', '{"tea_refill_success":3}', '{"reputation":10}', 'chapter>=2', 'daily', '成功处理 3 次续水。'),
('daily_no_waste', '不浪费食材', 'daily', '{"spoilage_rate_lte":0.05}', '{"cash":500}', 'level>=2', 'daily', '过期损耗低于 5%。'),
('weekly_special_dim_sum', '星期美点', 'weekly', '{"research_or_sell_weekly_item":1}', '{"inspiration":80}', 'chapter>=3', 'weekly', '研发或售卖本周限定点心。'),
('weekly_regular_story', '茶楼人情', 'weekly', '{"regular_event_complete":5}', '{"neighbor_favor":50}', 'chapter>=2', 'weekly', '完成 5 个熟客事件。');

INSERT INTO achievement_def
(achievement_id, achievement_name, target_json, reward_json, description)
VALUES
('ach_one_pot_two_pieces', '一盅两件', '{"complete_order_with_tea_and_two_items":1}', '{"cash":500}', '完成第一桌茶位加两件点心订单。'),
('ach_refill_master', '开盖识做', '{"tea_refill_success_total":1}', '{"tea_service":2}', '第一次成功续水。'),
('ach_hargow_star3', '虾饺出笼', '{"item_star":{"har_gow":3}}', '{"inspiration":30}', '虾饺升到 3 星。'),
('ach_yum_cha_30', '得闲饮茶', '{"days_played":30}', '{"brand":30}', '累计营业 30 日。'),
('ach_old_friend', '老友记', '{"regular_customer_level":5}', '{"neighbor_favor":100}', '任意熟客达到 5 级。'),
('ach_peak_clean', '爆场都稳', '{"peak_orders_no_bad_review":20}', '{"facility_material":5}', '高峰 20 桌无差评。');
```

---

## 20. 埋点与数据分析

### 20.1 核心指标

| 指标 | 说明 | 用途 |
|---|---|---|
| D1 / D3 / D7 留存 | 次日、三日、七日回访 | 判断题材和新手引导是否成立 |
| 平均单局时长 | 一个营业日耗时 | 控制节奏 |
| 每日局数 | 单用户每日营业日次数 | 判断循环吸引力 |
| RV 展示率 | 看到激励入口的用户比例 | 判断点位触达 |
| RV 完成率 | 开始后看完比例 | 判断奖励吸引力 |
| 插屏触发率 | 插屏出现频次 | 控制广告干扰 |
| 广告后流失率 | 看广告后短期退出 | 判断广告疲劳 |
| 菜品售卖分布 | 各菜品销量 | 平衡菜单价值 |
| 差评原因分布 | 等待、缺货、品质、卫生 | 指导数值调整 |

### 20.2 埋点事件表

| event_name | 触发 | 关键参数 |
|---|---|---|
| game_start | 打开游戏 | player_day, chapter_id |
| day_start | 开始营业日 | branch_id, level_id, menu_count |
| order_created | 新订单 | customer_id, item_count, phase |
| order_completed | 订单完成 | satisfaction, income, wait_time |
| event_triggered | 随机事件出现 | event_id, phase |
| event_choice | 选择事件选项 | event_id, choice_id, has_ad |
| ad_offer_show | 广告入口显示 | placement_id, scene |
| ad_start | 广告开始 | placement_id, ad_type |
| ad_complete | 广告完成 | placement_id, reward_json |
| ad_fail | 广告失败 | placement_id, reason |
| day_end | 收市结算 | cash, reputation_delta, bad_reviews |
| research_start | 研发开始 | item_pool, success_rate |
| research_complete | 研发完成 | success, item_id |
| facility_upgrade | 设施升级 | facility_id, level |
| staff_hired | 招募员工 | staff_def_id, role |

### 20.3 A/B 测试建议

| 实验 | A 组 | B 组 | 观察指标 |
|---|---|---|---|
| 收市双倍奖励 | 现金 x2 | 现金 x2 + 灵感少量 | RV 完成率、次日留存 |
| 插屏频率 | 240 秒冷却 | 360 秒冷却 | ARPDAU、广告后流失 |
| 新手广告开启日 | 第 2 日 | 第 3 日 | D1 留存、首日 RV 观看 |
| 补货广告奖励 | 固定 10 份 | 按需求 25% | 高峰失败率、经济膨胀 |
| KOL 事件广告 | 品质 +15 | 差评保护 | 点击率、事件满意度 |

---

## 21. MVP 范围与开发拆分

### 21.1 MVP 必须有

| 模块 | 内容 |
|---|---|
| 基础经营 | 备货、接单、出餐、结算 |
| 菜品 | 8 到 12 个点心，3 到 5 种茶 |
| 顾客 | 5 类顾客，2 名熟客 |
| 员工 | 3 个岗位：点心师傅、茶水、跑堂 |
| 设施 | 蒸柜、茶水台、圆桌、冷柜、烤炉 |
| 事件 | 15 个随机事件，5 个广告机会事件 |
| 章节 | 3 章，每章 3 到 5 关 |
| IAA | 激励视频 4 个点位，插屏 1 个点位，Banner 1 个点位 |
| 数据 | SQLite 静态表 + 玩家存档 + 广告日志 |
| 图鉴 | 点心图鉴与熟客图鉴基础版 |

### 21.2 MVP 可暂缓

| 模块 | 暂缓原因 |
|---|---|
| 多分店同时经营 | 系统复杂度高，可在版本 2 做 |
| 云端活动 | 先用本地周常模拟 |
| IAP | IAA 模型验证后再决定 |
| 复杂装修改造 | 低美术版本先验证核心乐趣 |
| 多语言 | 先中文，文本风格稳定后再扩展 |
| 复杂实时动画 | 文字经营不依赖动画 |

### 21.3 开发任务拆分

#### 策划

- 菜品表、食材表、配方表。
- 顾客表、偏好表、熟客剧情。
- 事件表、选项与数值影响。
- 广告点位与奖励规则。
- 新手引导流程。

#### 程序

- SQLite 初始化与版本迁移。
- 存档系统。
- 营业日状态机。
- 订单生成与满意度计算。
- 库存消耗与采购。
- 广告 SDK 接入与回调奖励。
- 埋点系统。

#### 美术

- 点心图标 12 个。
- 顾客头像 8 个。
- 店铺背景 3 张。
- UI 图标：现金、口碑、灵感、茶香、库存、广告。
- 章节封面 3 张。

#### 文案

- 主线剧情 3 章。
- 随机事件 15 个。
- 顾客反馈 80 条。
- 菜品图鉴文本 12 条。
- 广告奖励包装文案 10 条。

---

## 22. 风险与解决方案

### 22.1 题材地域性过强

风险：非广州玩家看不懂部分文化梗。  
解决：

- 方言少量使用，并通过上下文解释。
- 图鉴中提供文化小卡片。
- 核心经营不依赖文化知识。

### 22.2 广告影响留存

风险：插屏过多会导致流失。  
解决：

- 前 2 个营业日不强制插屏。
- 插屏只放自然断点。
- 激励视频收益明确且自愿。
- 所有广告位有冷却和日上限。

### 22.3 经济膨胀

风险：双倍收益和补货广告使升级过快。  
解决：

- 双倍收益设置等级上限。
- 补货只给食材，不直接给现金。
- 研发广告只提高概率，不直接解锁稀有菜。
- 高级设施消耗多种资源，不只现金。

### 22.4 文字重复导致疲劳

风险：玩家反复看到相同文本。  
解决：

- 每个顾客类型至少 10 条反馈。
- 每个菜品至少 3 条品质文本。
- 熟客等级解锁新台词。
- 节气和天气改变描述。

### 22.5 数值压力过高

风险：轻度玩家被排队、缺货、差评劝退。  
解决：

- 新手关卡差评惩罚低。
- 缺货可推荐替代菜。
- 广告补救是可选帮手。
- 每日目标分普通、优秀、完美三级。

---

## 23. 参考资料

1. 广州市文化广电旅游局：茶楼文化，广府的“一盅两件”大有来头！  
   https://wglj.gz.gov.cn/ztmb/gzhyn/whgz/content/post_8832957.html
2. Google AdMob 官方页面：移动应用变现与广告格式介绍。  
   https://admob.google.com/home/
3. Google for Developers：Rewarded interstitial ads 文档。  
   https://developers.google.com/admob/android/rewarded-interstitial
4. Sensor Tower：Best Practices For Monetizing Your Mobile Game。  
   https://sensortower.com/blog/best-mobile-game-monetization-retention-practices

---

## 附录 A：营业日状态机伪代码

```pseudo
function startDay(player, branch, level):
    run = createDayRun(player, branch, level)
    weather = rollWeather()
    applyPrepareEvents(weather)
    player.choosePurchase()
    player.assignStaff()
    player.selectMenu()
    enterPhase("open")

function enterPhase(phase):
    customerCount = calcCustomerCount(phase)
    for i in range(customerCount):
        order = generateOrder(phase, branch, player.reputation)
        pushOrderQueue(order)
    while phaseTimeRemain:
        showNextOrder()
        playerAction = waitPlayerAction()
        resolveAction(playerAction)
        maybeTriggerEvent(phase)
        updateWaitTime()
        updateSatisfactionPreview()
    enterNextPhase()

function completeOrder(order):
    quality = calcDishQuality(order.items)
    waitScore = calcWaitScore(order.waitTime, order.customer.patience)
    satisfaction = calcSatisfaction(quality, waitScore, branch.comfort, branch.teaService, preferenceMatch)
    income = calcIncome(order.items, satisfaction, districtMultiplier)
    consumeIngredients(order.items)
    grantCash(income)
    recordOrder(order, satisfaction, income)

function endDay(run):
    calcSpoilage()
    calcReputationDelta()
    grantInspiration()
    showSettlement()
    if canShowRewarded("rv_double_daily"):
        offerDoubleIncome()
    saveRun()
```

---

## 附录 B：广告奖励发放伪代码

```pseudo
function offerAdReward(placementId, context):
    placement = getAdPlacement(placementId)
    if not placement.isActive:
        return false
    if player.currentDay < placement.unlockDay:
        return false
    if isInCooldown(player, placement):
        return false
    if reachDailyCap(player, placement):
        return false
    showAdOffer(placement)

function onAdCompleted(placementId, adNetworkResult):
    if not adNetworkResult.completed:
        logAdFail(placementId)
        return
    reward = calculateReward(placementId, currentContext)
    grantReward(reward)
    logAdComplete(placementId, reward, adNetworkResult.revenue)
    savePlayer()
```

---

## 附录 C：示例新手引导文本

```text
阿公留下的蒸柜有些旧，但还能用。
第一天不用想太复杂：备一点虾仁、叉烧和茶叶，先把街坊招呼好。

目标：
- 服务 5 桌客人
- 至少卖出 3 笼虾饺
- 不要出现超过 1 个差评
```

```text
第一桌客人来了。
麦太坐在靠窗的小圆桌，熟门熟路地把报纸摊开：
“后生仔，照旧，一盅普洱，两件先。”

你还不知道“照旧”是什么，但芳姨已经小声提醒：
“普洱、虾饺、叉烧包，快啲。”
```

---

## 附录 D：后续版本方向

1. **节气茶点**：清明艾糍、端午粽、夏日凉糕、中秋酥点等。
2. **城市活动**：美食节、老字号联动、游客季。
3. **分店经营**：多店排班、中央厨房、供应链。
4. **茶楼装修**：骑楼风、园林风、现代商圈风。
5. **熟客人生线**：街坊生日、相亲茶局、退休聚会、家族团圆。
6. **点心比赛**：限时主题挑战，根据品质、创新、效率评分。
7. **UGC 文本池**：允许玩家提交顾客评论，审核后进入本地事件池。

---

# 结语

《一盅两件：广州早茶店》的核心不是把早茶做成菜单列表，而是把“叹茶”里的时间感、人情味和经营压力做成可重复体验的文字循环。玩家每一次开市，看到的不只是金币增长，也是一家小店从街口茶档变成城市记忆的过程。
