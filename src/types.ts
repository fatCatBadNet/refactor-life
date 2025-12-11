// 每日记录
export interface DailyRecord {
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
export interface AppConfig {
  startDate: string; // 开始日期 YYYY-MM-DD
  targetDays: number; // 默认 90
  allowGameMode: boolean; // 是否允许游戏奖励
  themeMode: 'dark' | 'light' | 'auto';
}

export const TASK_WEIGHTS = {
  morning_activation: 10,
  cold_exposure: 10,
  digital_detox: 10,
  deep_work: 10,
  brain_rest: 10,
  physical_training: 15,
  learning: 10,
  family_connect: 5,
  boundary_intact: 20
};

export const TOTAL_POINTS = 100;
