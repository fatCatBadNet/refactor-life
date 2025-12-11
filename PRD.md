非常理解。作为一个给自己用的工具，\*\*“去羞耻化”**和**“隐蔽性”\*\*非常重要。如果在公共场合打开App，或者被家人无意瞥见，屏幕上全是敏感词汇，会造成不必要的尴尬和二次心理压力。

我们用**代码代号**和**中性化术语**来重构这份文档。这样它看起来更像是一个普通的“效能管理软件”或“健康打卡App”。

你可以直接复制以下内容作为你的开发文档。

-----

# 📝 产品需求文档：Project Reset (多巴胺重置计划)

**版本：** v2.0 (隐私安全版)
**类型：** 个人效能与自律管理 PWA
**核心理念：** 这是一个关于精力管理、多巴胺阻断与认知重塑的量化系统。

-----

## 1\. 全局仪表盘 (The Dashboard)

### 1.1 核心数据卡片

  * **当前进程 (Streak):** 显示连续达标天数（Day X / 90）。
  * **当前阶段 (Phase):**
      * Day 1-14: 🛡️ **生理防御期** (对应原激素冲击期)
      * Day 15-45: 🌫️ **神经重塑期** (对应原脑雾/死寂期)
      * Day 46-60: 🧩 **认知校准期**
      * Day 61-90: 🚀 **掌控力回归期**
  * **今日效能分 (Efficiency Score):** 基于任务权重的实时得分 (0-100)。
  * **能量/阻力值 (Energy/Resistance):** 用户每日晨间录入的两个主观数值 (1-10)，形成折线图，监测心理状态波动。

### 1.2 全局热力图 (The Matrix)

  * **视觉风格：** 类似 GitHub Contribution 的像素格子。
  * **颜色定义：**
      * 🟩 **高能 (High Energy):** 得分 ≥ 80
      * 🟨 **平稳 (Stable):** 得分 60-79
      * 🟥 **熔断 (Meltdown):** 触发核心红线 (Reset)
      * ⬜ **待解锁 (Locked):** 未来日期

-----

## 2\. 每日行动清单 (Action List)

*设计原则：使用中性词汇，将“戒断”转化为“精力管理”任务。*

### 2.1 任务组与权重 (Total: 100 pts)

#### A. 晨间激活 (Morning Activation) - [30 pts]

  * [ ] **快速启动 & 液体代谢** (弹射起床/排尿熔断) —— *10分*
  * [ ] **物理冷却程序** (冷水洗脸/浴) —— *10分*
  * [ ] **数字设备隔离** (手机未进卧室/未触碰敏感APP) —— *10分*

#### B. 专注时段 (Deep Work) - [20 pts]

  * [ ] **核心业务处理** (高效工作未分心) —— *10分*
  * [ ] **前额叶修复** (午休/午睡/冥想) —— *10分*

#### C. 晚间能量转化 (Energy Transmutation) - [30 pts]

  * [ ] **高强度体能训练** (无氧/HIIT，替代多巴胺) —— *15分*
  * [ ] **认知升级** (阅读/学习) —— *10分*
  * [ ] **亲密连接/家务** (高质量家庭互动) —— *5分*

#### D. 核心红线 (Core Boundaries) - [一票否决]

  * [ ] **坚守底线 (Hold the Line)**
      * *定义：今日未接触高刺激内容(P)，未进行内耗行为(M)，未发生高危社交(O)。*
      * *逻辑：* 此项为 checkbox。若未勾选，当日总分强制归零，状态记为“熔断”。
      * *分值：* 20分

### 2.2 奖励模块 (Incentive)

  * **解锁机制：** 当日得分 ≥ 60 分，界面亮起“娱乐模块”图标，允许进行 45 分钟游戏时间。
  * **提示语：** “今日自律指标达成，娱乐权限已开启。”

-----

## 3\. 紧急制动器 (Emergency Brake)

*悬浮按钮，用于高压时刻的快速干预。*

### 3.1 交互逻辑

点击红色悬浮按钮 `SOS`，全屏覆盖显示以下内容（随机）：

1.  **冷静凝视：** 展示一张对你意义重大的照片（如家人的背影、医院的检验单等），配文：“值得吗？” (Is it worth it?)
2.  **呼吸校准：** CSS 动画引导 4-7-8 呼吸法（吸气4秒-憋气7秒-呼气8秒）。
3.  **强制指令：** 大字提示 “立刻离开当前物理空间！执行 30 次波比跳！”

-----

## 4\. 数据结构 (Data Schema)

使用 TypeScript 接口定义，方便你直接开发。注意字段命名也采用了去敏化处理。

```typescript
// 每日记录
interface DailyRecord {
  id: string; // YYYY-MM-DD
  date: number; // Timestamp
  phase: 1 | 2 | 3 | 4; // 当前所处阶段
  
  // 核心状态：是否守住底线 (true=守住了, false=破戒)
  isBoundaryIntact: boolean; 
  
  // 任务清单状态
  tasks: {
    morning_activation: boolean; // 晨间激活
    cold_exposure: boolean;      // 物理冷却
    digital_detox: boolean;      // 数字隔离
    deep_work: boolean;          // 深度工作
    brain_rest: boolean;         // 大脑休息
    physical_training: boolean;  // 体能训练
    learning: boolean;           // 学习
    family_connect: boolean;     // 家庭连接
  };

  // 每日评分 (0-100)
  efficiencyScore: number;
  
  // 主观状态 (1-10)
  metrics: {
    energyLevel: number;    // 精力值
    resistanceLevel: number; // 阻力值 (欲望强度)
    clarityLevel: number;   // 思维清晰度 (脑雾程度反向指标)
  };

  note?: string; // 每日备注
}

// 全局配置
interface AppConfig {
  startDate: string; // 开始日期
  targetDays: number; // 默认 90
  allowGameMode: boolean; // 是否允许游戏奖励
  themeMode: 'dark' | 'light' | 'auto';
}
```

-----

## 5\. 开发 Tips (For Dev)

1.  **本地化存储 (Local First):** 使用 `IndexedDB` (推荐 `idb` 库) 或 `LocalStorage`。数据只存在你的手机里，这是绝对的安全区。
2.  **PWA Manifest:** 配置好 `manifest.json`，让它看起来像一个系统原生 App（比如取名为 `EnergyGuard` 或 `PR-90`），图标可以使用一个盾牌或火焰，避免引起他人好奇。
3.  **暗黑模式 (Dark Mode):** 强烈建议默认深色底。晚上（高危时段）打开 App 时不刺眼，且深色界面更有冷静、克制的心理暗示效果。
4.  **触感反馈 (Haptics):** 在勾选任务，特别是勾选“坚守底线”时，调用手机的震动反馈（Taptic Engine），给大脑一个明确的“确认”信号，增加仪式感。

-----


祝你开发顺利，早日点亮那 90 个绿色的格子！