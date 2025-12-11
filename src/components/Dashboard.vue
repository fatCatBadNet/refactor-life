<script setup lang="ts">
import { computed, ref } from 'vue';
import { useProgressStore } from '../stores/progress';
import StatusCard from './StatusCard.vue';
import Heatmap from './Heatmap.vue';
import ActionList from './ActionList.vue';
import EmergencyOverlay from './EmergencyOverlay.vue';
import { Shield, Brain, Activity, Zap, Flame } from 'lucide-vue-next';

const store = useProgressStore();
const record = computed(() => store.todayRecord);
const phase = computed(() => store.currentPhase);
const streak = computed(() => store.currentStreak);

const showEmergency = ref(false);
</script>

<template>
  <div class="min-h-screen bg-gray-950 text-gray-100 p-4 pb-24 md:p-8 max-w-5xl mx-auto">
    <!-- Header -->
    <header class="flex justify-between items-center mb-8">
      <div>
        <h1 class="text-2xl font-bold flex items-center gap-2">
          <Shield class="w-6 h-6 text-emerald-500" />
          Project Reset
        </h1>
        <p class="text-gray-500 text-sm">Dopamine Detox & Cognitive Refactoring</p>
      </div>
      <div class="text-right">
        <div class="text-sm text-gray-400">{{ new Date().toLocaleDateString() }}</div>
      </div>
    </header>

    <!-- Dashboard Grid -->
    <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-8">
      <StatusCard 
        title="Streak" 
        :value="`${streak} / ${store.config.targetDays}`" 
        subtitle="Keep going"
        :icon="Flame"
        color="text-orange-500"
      />
      <StatusCard 
        title="Phase" 
        :value="phase.name" 
        :subtitle="phase.description"
        :icon="Activity"
        color="text-blue-400"
      />
      <StatusCard 
        title="Score" 
        :value="record.efficiencyScore" 
        subtitle="Daily Target: 60+"
        :icon="Zap"
        :color="record.efficiencyScore >= 80 ? 'text-emerald-400' : (record.efficiencyScore >= 60 ? 'text-yellow-400' : 'text-gray-400')"
      />
       <!-- Energy/Resistance Input Placeholder - could be a complex chart, simplified to card for now -->
      <StatusCard 
        title="Energy" 
        :value="`${record.metrics.energyLevel} / 10`" 
        subtitle="Resistance: "
        :icon="Brain"
      />
    </div>

    <!-- Main Content -->
    <div class="grid md:grid-cols-3 gap-8">
      <!-- Left Column: Action List -->
      <div class="md:col-span-2 space-y-8">
        <section>
          <h2 class="text-xl font-bold mb-4 flex items-center gap-2">
            📝 Daily Protocol
          </h2>
          <ActionList />
        </section>
      </div>

      <!-- Right Column: Heatmap & Extras -->
      <div class="space-y-8">
        <Heatmap />
        
        <!-- Reward Unlock -->
        <div v-if="record.efficiencyScore >= 60 && store.config.allowGameMode" 
          class="bg-gradient-to-br from-indigo-900 to-purple-900 rounded-xl p-6 border border-indigo-500/30 text-center animate-pulse-slow"
        >
          <div class="text-4xl mb-2">🎮</div>
          <h3 class="text-lg font-bold text-white">Permission Granted</h3>
          <p class="text-indigo-200 text-sm mt-1">45 mins entertainment unlocked.</p>
        </div>
      </div>
    </div>

    <!-- SOS Button -->
    <button 
      @click="showEmergency = true"
      class="fixed bottom-6 right-6 w-16 h-16 bg-red-600 rounded-full shadow-[0_0_20px_rgba(220,38,38,0.5)] flex items-center justify-center text-white font-black text-xl hover:bg-red-500 hover:scale-105 transition-all z-40"
    >
      SOS
    </button>

    <!-- Emergency Overlay -->
    <Teleport to="body">
      <EmergencyOverlay v-if="showEmergency" @close="showEmergency = false" />
    </Teleport>
  </div>
</template>
