/** @type {import('tailwindcss').Config} */
export default {
  darkMode: 'class',
  content: [
    "./index.html",
    "./src/**/*.{vue,js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        // Custom colors based on PRD
        'phase-1': '#ef4444', // Red for Shield/Defense
        'phase-2': '#eab308', // Yellow for Remodeling
        'phase-3': '#3b82f6', // Blue for Calibration
        'phase-4': '#10b981', // Green for Mastery
        'energy-high': '#10b981', // >= 80
        'energy-stable': '#eab308', // 60-79
        'energy-melt': '#ef4444', // Meltdown
        'energy-locked': '#374151', // Locked
      }
    },
  },
  plugins: [],
}
