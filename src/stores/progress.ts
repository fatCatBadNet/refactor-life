import { defineStore } from 'pinia';
import { useStorage } from '@vueuse/core';
import type { DailyRecord, AppConfig } from '../types';
import { TASK_WEIGHTS } from '../types';

export const useProgressStore = defineStore('progress', {
  state: () => ({
    config: useStorage<AppConfig>('pr-config', {
      startDate: new Date().toISOString().split('T')[0],
      targetDays: 90,
      allowGameMode: true,
      themeMode: 'dark',
    }),
    records: useStorage<Record<string, DailyRecord>>('pr-records', {}),
  }),

  getters: {
    todayRecord(): DailyRecord {
      const today = new Date().toISOString().split('T')[0];
      if (!this.records[today]) {
        // Initialize today's record if not exists
        const currentDayDiff = Math.floor((new Date().getTime() - new Date(this.config.startDate).getTime()) / (1000 * 3600 * 24)) + 1;
        let phase: 1 | 2 | 3 | 4 = 1;
        if (currentDayDiff > 14 && currentDayDiff <= 45) phase = 2;
        else if (currentDayDiff > 45 && currentDayDiff <= 60) phase = 3;
        else if (currentDayDiff > 60) phase = 4;

        this.records[today] = {
          id: today,
          date: Date.now(),
          phase,
          isBoundaryIntact: true, // Default to true, fails if unchecked
          tasks: {
            morning_activation: false,
            cold_exposure: false,
            digital_detox: false,
            deep_work: false,
            brain_rest: false,
            physical_training: false,
            learning: false,
            family_connect: false,
          },
          efficiencyScore: 0,
          metrics: {
            energyLevel: 5,
            resistanceLevel: 5,
            clarityLevel: 5,
          },
        };
      }
      return this.records[today];
    },

    currentStreak(): number {
      // Calculate streak based on boundary intact
      let streak = 0;
      const keys = Object.keys(this.records).sort().reverse();
      
      // If today's boundary is broken, streak is 0 (or handled elsewhere). 
      // Assuming we calculate streak up to yesterday + today if intact.
      // But simpler: consecutive days where isBoundaryIntact is true.
      
      // Note: This is a simplified calculation. Real streak logic might need to check consecutive dates.
      // For now, let's just count backwards.
      
      // We need to check if dates are consecutive.
      let lastDate: Date | null = null;
      
      for (const dateStr of keys) {
        const record = this.records[dateStr];
        if (!record.isBoundaryIntact) break;
        
        const currentDate = new Date(dateStr);
        if (lastDate) {
           const diff = (lastDate.getTime() - currentDate.getTime()) / (1000 * 3600 * 24);
           if (diff > 1.1) break; // Gap larger than 1 day (approx)
        }
        streak++;
        lastDate = currentDate;
      }
      
      return streak;
    },

    currentPhase(): { phase: number; name: string; description: string } {
      const r = this.todayRecord;
      switch (r.phase) {
        case 1: return { phase: 1, name: '生理防御期', description: '🛡️ 激素冲击' };
        case 2: return { phase: 2, name: '神经重塑期', description: '🌫️ 脑雾/死寂' };
        case 3: return { phase: 3, name: '认知校准期', description: '🧩 认知校准' };
        case 4: return { phase: 4, name: '掌控力回归期', description: '🚀 掌控力回归' };
        default: return { phase: 1, name: 'Unknown', description: '' };
      }
    }
  },

  actions: {
    updateTask(taskName: keyof DailyRecord['tasks'], value: boolean) {
      const record = this.todayRecord;
      record.tasks[taskName] = value;
      this.calculateScore();
    },

    updateBoundary(value: boolean) {
      const record = this.todayRecord;
      record.isBoundaryIntact = value;
      this.calculateScore();
    },

    updateMetrics(metrics: Partial<DailyRecord['metrics']>) {
      const record = this.todayRecord;
      record.metrics = { ...record.metrics, ...metrics };
    },

    calculateScore() {
      const record = this.todayRecord;
      if (!record.isBoundaryIntact) {
        record.efficiencyScore = 0;
        return;
      }

      let score = 20; // Base score for boundary intact (20 pts)
      
      if (record.tasks.morning_activation) score += TASK_WEIGHTS.morning_activation;
      if (record.tasks.cold_exposure) score += TASK_WEIGHTS.cold_exposure;
      if (record.tasks.digital_detox) score += TASK_WEIGHTS.digital_detox;
      if (record.tasks.deep_work) score += TASK_WEIGHTS.deep_work;
      if (record.tasks.brain_rest) score += TASK_WEIGHTS.brain_rest;
      if (record.tasks.physical_training) score += TASK_WEIGHTS.physical_training;
      if (record.tasks.learning) score += TASK_WEIGHTS.learning;
      if (record.tasks.family_connect) score += TASK_WEIGHTS.family_connect;

      record.efficiencyScore = Math.min(score, 100);
    },
    
    resetProgress() {
        this.config.startDate = new Date().toISOString().split('T')[0];
        // Optional: Clear past records or archive them
    }
  },
});
