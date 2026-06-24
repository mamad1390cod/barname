/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  darkMode: 'class',
  theme: {
    extend: {
      colors: {
        background: {
          light: '#F4F6F9',
          dark: '#0E1525',
        },
        card: {
          light: '#FFFFFF',
          dark: '#172136',
        },
        primary: {
          light: '#E2EAF6',
          dark: '#25344E',
          active: '#CAD8ED',
          text: '#1C3D6E'
        },
        accent: {
          light: '#EDF2F9',
          dark: '#1B2A42',
        },
        txt: {
          light: '#182230',
          dark: '#E6EDF5',
          muted: '#64748B'
        },
        brd: {
          light: '#E4E9F0',
          dark: '#26354E',
        }
      },
      fontFamily: {
        sans: ['Estedad', 'Anjoman', 'Vazirmatn', 'Inter', 'system-ui', '-apple-system', 'sans-serif'],
        mono: ['JetBrains Mono', 'Inter', 'monospace'],
        num: ['JetBrains Mono', 'Inter', 'sans-serif'],
      },
      boxShadow: {
        'premium': '0 10px 30px -4px rgba(20, 26, 38, 0.04), 0 4px 10px -2px rgba(20, 26, 38, 0.02), 0 0 0 1px rgba(228, 233, 240, 0.6)',
        'premium-dark': '0 10px 30px -4px rgba(0, 0, 0, 0.4), 0 0 0 1px rgba(38, 53, 78, 0.5)',
        'glass': '0 8px 32px 0 rgba(28, 38, 54, 0.04)',
        'soft': '0 2px 12px -2px rgba(20, 26, 38, 0.03)',
      }
    },
  },
  plugins: [],
}
