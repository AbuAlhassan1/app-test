<template>
  <nav
    class="fixed top-0 left-0 right-0 z-50 px-6 md:px-12 py-6 md:py-8"
    :class="[
      'flex justify-between items-center',
      'transition-all duration-500 ease-out'
    ]"
  >
    <div
      class="gold-hover-effect px-1 py-1 cursor-pointer group"
    >
      <span
        class="text-editorial text-lg md:text-xl font-medium tracking-wide transition-all duration-300"
        :class="[
          'text-cream-50',
          'group-hover:gold-text-shimmer'
        ]"
      >
        Portfolio
      </span>
    </div>

    <div class="flex items-center space-x-8 md:space-x-12">
      <a
        v-for="item in navItems"
        :key="item"
        class="gold-hover-effect px-1 py-1"
      >
        <span
          class="text-elegant text-xs md:text-sm tracking-widest transition-all duration-300"
          :class="[
            'text-cream-200 hover:text-gold-300',
            'border-b border-transparent hover:border-gold-400'
          ]"
        >
          {{ item }}
        </span>
      </a>
    </div>
  </nav>
</template>

<script setup>
const navItems = ['Work', 'About', 'Contact']
</script>
