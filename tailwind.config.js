/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./components/**/*.{js,vue,ts}",
    "./layouts/**/*.vue",
    "./pages/**/*.vue",
    "./plugins/**/*.{js,ts}",
    "./app.vue",
    "./error.vue"
  ],
  theme: {
    extend: {
      fontFamily: {
        serif: ['Playfair Display', 'Georgia', 'Times New Roman', 'serif'],
        sans: ['Inter', 'system-ui', 'sans-serif'],
      },
      colors: {
        gold: {
          100: '#F9F4E8',
          200: '#F5E6C8',
          300: '#F0D7A3',
          400: '#EBC97E',
          500: '#E6BA59',
          600: '#D4A847',
          700: '#C29635',
          800: '#B08423',
          900: '#9E7211',
        },
        cream: {
          50: '#FAF9F6',
          100: '#F5F3EE',
          200: '#E8E6DF',
          300: '#D9D7CE',
          400: '#CAC7BC',
          500: '#BBB7AA',
          600: '#A39E90',
          700: '#8C8575',
          800: '#746C5A',
          900: '#5C5340',
        },
        charcoal: {
          950: '#0D0D0D',
          900: '#1A1A1A',
          850: '#262626',
        }
      },
      backgroundImage: {
        'gold-gradient': 'linear-gradient(135deg, #F0D7A3 0%, #E6BA59 25%, #D4A847 50%, #E6BA59 75%, #F0D7A3 100%)',
        'gold-shimmer': 'linear-gradient(90deg, transparent, rgba(240, 215, 163, 0.6), transparent)',
      },
      animation: {
        'shimmer': 'shimmer 3s ease-in-out infinite',
        'float': 'float 6s ease-in-out infinite',
      },
      keyframes: {
        shimmer: {
          '0%, 100%': { transform: 'translateX(-100%)' },
          '50%': { transform: 'translateX(100%)' },
        },
        float: {
          '0%, 100%': { transform: 'translateY(0)' },
          '50%': { transform: 'translateY(-10px)' },
        },
      },
    },
  },
  plugins: [],
}
