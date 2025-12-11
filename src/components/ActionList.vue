<script setup lang="ts">
import { useProgressStore } from '../stores/progress';
import { computed } from 'vue';
import { CheckCircle, AlertTriangle } from 'lucide-vue-next';

const store = useProgressStore();
const record = computed(() => store.todayRecord);

const toggleTask = (task: keyof typeof record.value.tasks) => {
  store.updateTask(task, !record.value.tasks[task]);
};

const toggleBoundary = () => {
  store.updateBoundary(!record.value.isBoundaryIntact);
};

const handleTaskToggle = (key: string) => {
  toggleTask(key as keyof typeof record.value.tasks);
};

const isTaskDone = (key: string) => {
  return record.value.tasks[key as keyof typeof record.value.tasks];
};

const sections = [
  {
    title: 'A. 晨间激活 (Morning Activation)',
    points: 30,
    items: [
      { key: 'morning_activation', label: '快速启动 & 液体代谢', sub: '弹射起床 / 排尿熔断 (10pts)' },
      { key: 'cold_exposure', label: '物理冷却程序', sub: '冷水洗脸 / 浴 (10pts)' },
      { key: 'digital_detox', label: '数字设备隔离', sub: '手机未进卧室 (10pts)' },
    ]
  },
  {
    title: 'B. 专注时段 (Deep Work)',
    points: 20,
    items: [
      { key: 'deep_work', label: '核心业务处理', sub: '高效工作未分心 (10pts)' },
      { key: 'brain_rest', label: '前额叶修复', sub: '午休 / 冥想 (10pts)' },
    ]
  },
  {
    title: 'C. 晚间能量转化 (Energy Transmutation)',
    points: 30,
    items: [
      { key: 'physical_training', label: '高强度体能训练', sub: '无氧 / HIIT (15pts)' },
      { key: 'learning', label: '认知升级', sub: '阅读 / 学习 (10pts)' },
      { key: 'family_connect', label: '亲密连接 / 家务', sub: '高质量互动 (5pts)' },
    ]
  }
];
</script>

<template>
  <div class="space-y-6">
    <!-- Core Boundary -->
    <div class="bg-gray-900 rounded-xl p-4 border border-red-900/30 bg-red-900/5">
      <div class="flex items-start justify-between cursor-pointer" @click="toggleBoundary">
        <div class="flex-1">
          <h3 class="text-red-400 font-bold flex items-center gap-2">
            <AlertTriangle class="w-5 h-5" />
            D. 核心红线 (Core Boundaries)
          </h3>
          <p class="text-gray-400 text-sm mt-1">坚守底线 (Hold the Line)</p>
          <p class="text-xs text-gray-500 mt-1">未接触高刺激内容(P)，未内耗(M)，未高危社交(O)</p>
        </div>
        <div class="pt-1">
          <div :class="[
            'w-6 h-6 rounded border flex items-center justify-center transition-colors',
            record.isBoundaryIntact 
              ? 'bg-red-500 border-red-500 text-white' 
              : 'border-red-500/50 hover:bg-red-500/10'
          ]">
            <CheckCircle v-if="record.isBoundaryIntact" class="w-4 h-4" />
          </div>
        </div>
      </div>
    </div>

    <!-- Task Sections -->
    <div v-if="record.isBoundaryIntact" class="space-y-6 transition-all duration-300">
      <div v-for="section in sections" :key="section.title" class="space-y-3">
        <div class="flex justify-between items-baseline border-b border-gray-800 pb-2">
          <h3 class="text-gray-300 font-medium">{{ section.title }}</h3>
          <span class="text-xs text-gray-600">[{{ section.points }} pts]</span>
        </div>
        
        <div v-for="item in section.items" :key="item.key" 
          class="flex items-center justify-between p-2 rounded-lg hover:bg-gray-800/50 cursor-pointer group"
          @click="handleTaskToggle(item.key)"
        >
          <div>
            <div class="text-gray-200 text-sm font-medium group-hover:text-white transition-colors">
              {{ item.label }}
            </div>
            <div class="text-xs text-gray-500">{{ item.sub }}</div>
          </div>
          
          <div :class="[
            'w-5 h-5 rounded-full border flex items-center justify-center transition-all',
            isTaskDone(item.key)
              ? 'bg-emerald-500 border-emerald-500 text-white'
              : 'border-gray-600 group-hover:border-gray-400'
          ]">
            <CheckCircle v-if="isTaskDone(item.key)" class="w-3.5 h-3.5" />
          </div>
        </div>
      </div>
    </div>
    
    <div v-else class="text-center py-8 text-gray-500 bg-gray-900/50 rounded-xl border border-dashed border-gray-800">
      <p>核心红线已熔断，当日计分停止。</p>
      <p class="text-xs mt-2">点击红线复选框以撤销（如果误触）。</p>
    </div>
  </div>
</template>
