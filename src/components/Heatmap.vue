<script setup lang="ts">
import { useProgressStore } from '../stores/progress';
import { computed } from 'vue';

const store = useProgressStore();

const days = computed(() => {
  const startDate = new Date(store.config.startDate);
  const totalDays = store.config.targetDays;
  const list = [];
  const todayStr = new Date().toISOString().split('T')[0];

  for (let i = 0; i < totalDays; i++) {
    const d = new Date(startDate);
    d.setDate(d.getDate() + i);
    const dateStr = d.toISOString().split('T')[0];
    const record = store.records[dateStr];
    
    let status = 'locked'; // locked, high, stable, melt, empty
    
    if (dateStr > todayStr) {
      status = 'locked';
    } else if (record) {
      if (!record.isBoundaryIntact) {
        status = 'melt';
      } else if (record.efficiencyScore >= 80) {
        status = 'high';
      } else if (record.efficiencyScore >= 60) {
        status = 'stable';
      } else {
        // Less than 60 but boundary intact, or just initialized
        status = 'empty'; 
      }
    } else if (dateStr < todayStr) {
       // Past day with no record? Treat as empty/melt?
       // Let's assume empty means forgot to track, or just low score.
       status = 'empty';
    } else {
        // Today, no record yet (shouldn't happen due to getter, but just in case)
        status = 'empty';
    }

    list.push({
      date: dateStr,
      status,
      index: i + 1
    });
  }
  return list;
});

const getColor = (status: string) => {
  switch (status) {
    case 'high': return 'bg-energy-high shadow-[0_0_10px_rgba(16,185,129,0.5)]';
    case 'stable': return 'bg-energy-stable';
    case 'melt': return 'bg-energy-melt';
    case 'locked': return 'bg-gray-800/50 border border-gray-800';
    case 'empty': return 'bg-gray-700/50';
    default: return 'bg-gray-800';
  }
};
</script>

<template>
  <div class="bg-gray-900 rounded-xl p-4 border border-gray-800">
    <h3 class="text-gray-400 text-sm font-medium mb-4">全局热力图 (The Matrix)</h3>
    <div class="grid grid-cols-[repeat(auto-fit,minmax(20px,1fr))] gap-1.5 sm:gap-2">
      <div 
        v-for="day in days" 
        :key="day.date"
        :class="['w-full aspect-square rounded-sm transition-all duration-300', getColor(day.status)]"
        :title="`${day.date} (Day ${day.index})`"
      ></div>
    </div>
    
    <div class="flex gap-4 mt-4 text-xs text-gray-500 justify-center">
      <div class="flex items-center gap-1"><div class="w-3 h-3 bg-energy-high rounded-sm"></div> High</div>
      <div class="flex items-center gap-1"><div class="w-3 h-3 bg-energy-stable rounded-sm"></div> Stable</div>
      <div class="flex items-center gap-1"><div class="w-3 h-3 bg-energy-melt rounded-sm"></div> Melt</div>
      <div class="flex items-center gap-1"><div class="w-3 h-3 bg-gray-800 border border-gray-800 rounded-sm"></div> Locked</div>
    </div>
  </div>
</template>
