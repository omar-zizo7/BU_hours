/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        navy: {
          DEFAULT: '#0B2545',
          dark: '#081A2E',
          light: '#1A3A5C',
        },
        gold: {
          DEFAULT: '#D4AF37',
          light: '#E8C547',
          dark: '#B8941F',
        },
        amber: {
          DEFAULT: '#F59E0B',
          light: '#FBBF24',
          dark: '#D97706',
        },
        gray: {
          light: '#F5F7FA',
          DEFAULT: '#6B7280',
          dark: '#374151',
        },
        teal: {
          DEFAULT: '#0EA5A4',
          light: '#14B8A6',
          dark: '#0D9488',
        },
      },
      fontFamily: {
        sans: ['Inter', 'Noto Sans Arabic', 'system-ui', 'sans-serif'],
        heading: ['Poppins', 'Noto Kufi Arabic', 'Cairo', 'system-ui', 'sans-serif'],
      },
      borderRadius: {
        'custom': '8px',
        'custom-lg': '12px',
      },
      boxShadow: {
        'soft': '0 2px 8px rgba(0, 0, 0, 0.08)',
        'medium': '0 4px 12px rgba(0, 0, 0, 0.12)',
        'strong': '0 8px 24px rgba(0, 0, 0, 0.16)',
      },
    },
  },
  plugins: [],
}


