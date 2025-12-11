<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue';
import { X } from 'lucide-vue-next';

const emit = defineEmits(['close']);

// 1: Photo, 2: Breathing, 3: Command
// For simplicity, we can show one random or cycle through. 
// PRD says "Randomly show content". Let's pick one mode randomly.
// "全屏覆盖显示以下内容（随机）" -> Display one of them.

const mode = ref(Math.floor(Math.random() * 3) + 1);

// Breathing animation state
const breathingText = ref('Inhale (4s)');
const breathingScale = ref(1);

const startBreathing = () => {
  let phase = 0; // 0: Inhale, 1: Hold, 2: Exhale
  
  const cycle = () => {
    if (phase === 0) {
      breathingText.value = 'Inhale...';
      breathingScale.value = 1.5;
      setTimeout(() => { phase = 1; cycle(); }, 4000);
    } else if (phase === 1) {
      breathingText.value = 'Hold...';
      breathingScale.value = 1.5;
      setTimeout(() => { phase = 2; cycle(); }, 7000);
    } else {
      breathingText.value = 'Exhale...';
      breathingScale.value = 1;
      setTimeout(() => { phase = 0; cycle(); }, 8000);
    }
  };
  cycle();
};

onMounted(() => {
  if (mode.value === 2) {
    startBreathing();
  }
});

onUnmounted(() => {
  // clear timeouts if any (simplified)
});

</script>

<template>
  <div class="fixed inset-0 z-50 bg-black flex flex-col items-center justify-center p-6 text-center">
    <button @click="emit('close')" class="absolute top-6 right-6 text-gray-500 hover:text-white">
      <X class="w-8 h-8" />
    </button>

    <!-- Mode 1: Calm Stare -->
    <div v-if="mode === 1" class="space-y-8 animate-fade-in">
      <div class="w-full max-w-md aspect-[3/4] bg-gray-800 rounded-lg overflow-hidden relative mx-auto">
        <!-- Placeholder for meaningful photo -->
        <div class="absolute inset-0 bg-gradient-to-b from-gray-700 to-gray-900 flex items-center justify-center">
          <span class="text-6xl">👨‍👩‍👧</span>
        </div>
      </div>
      <h2 class="text-3xl font-bold text-white tracking-widest uppercase">Is it worth it?</h2>
      <p class="text-gray-400">Think about why you started.</p>
    </div>

    <!-- Mode 2: Breathing -->
    <div v-if="mode === 2" class="space-y-12">
      <h2 class="text-2xl text-blue-400 font-medium">4-7-8 Breathing</h2>
      
      <div 
        class="w-64 h-64 rounded-full border-4 border-blue-500/30 flex items-center justify-center transition-all duration-[4000ms] ease-in-out bg-blue-500/10 mx-auto"
        :style="{ transform: `scale(${breathingScale})`, transitionDuration: breathingText === 'Exhale...' ? '8000ms' : (breathingText === 'Inhale...' ? '4000ms' : '0ms') }"
      >
        <span class="text-2xl font-bold text-white">{{ breathingText }}</span>
      </div>
      
      <p class="text-gray-500">Focus on your breath. Reset your physiology.</p>
    </div>

    <!-- Mode 3: Command -->
    <div v-if="mode === 3" class="space-y-8 animate-pulse-slow">
      <div class="text-8xl">⚠️</div>
      <h1 class="text-4xl md:text-6xl font-black text-red-500 uppercase leading-tight">
        LEAVE NOW!
      </h1>
      <div class="text-2xl text-white font-bold border-2 border-white px-6 py-4 inline-block rounded-lg">
        DO 30 BURPEES
      </div>
      <p class="text-gray-400">Change your physical state immediately.</p>
    </div>
  </div>
</template>

<style scoped>
.animate-fade-in {
  animation: fadeIn 1s ease-out;
}
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(20px); }
  to { opacity: 1; transform: translateY(0); }
}
</style>
