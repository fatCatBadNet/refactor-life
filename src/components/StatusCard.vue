<script setup lang="ts">
defineProps<{
  title: string;
  value: string | number;
  subtitle?: string;
  color?: string;
  icon?: any;
}>();
</script>

<template>
  <div class="bg-gray-900 rounded-xl p-4 border border-gray-800 shadow-lg flex flex-col justify-between">
    <div class="flex items-center justify-between mb-2">
      <h3 class="text-gray-400 text-sm font-medium">{{ title }}</h3>
      <component :is="icon" v-if="icon" class="w-4 h-4 text-gray-500" />
    </div>
    <div>
      <div :class="['text-2xl font-bold', color || 'text-white']">{{ value }}</div>
      <div v-if="subtitle" class="text-xs text-gray-500 mt-1">{{ subtitle }}</div>
    </div>
  </div>
</template>
