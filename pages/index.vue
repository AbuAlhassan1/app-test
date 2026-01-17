<template>
  <div class="min-h-screen bg-charcoal-950 overflow-hidden">
    <MinimalNav />

    <main class="h-screen flex flex-col md:flex-row">
      <section
        class="relative w-full md:w-1/2 h-[50vh] md:h-full overflow-hidden"
      >
        <OilPaintingCanvas />

        <div
          class="absolute inset-0 pointer-events-none"
          style="background: linear-gradient(to right, transparent 80%, rgba(13, 13, 13, 0.8) 100%);"
        />

        <div
          class="absolute bottom-8 left-8 md:bottom-12 md:left-12"
        >
          <div
            class="gold-foil-border px-4 py-2 inline-block"
            style="background: rgba(13, 13, 13, 0.6); backdrop-filter: blur(10px);"
          >
            <span class="text-elegant text-xs text-gold-300 tracking-widest">
              Expressive Art
            </span>
          </div>
        </div>
      </section>

      <section
        class="relative w-full md:w-1/2 h-[50vh] md:h-full flex items-center justify-center px-8 md:px-16 lg:px-24"
      >
        <div
          class="relative z-10 text-center md:text-left"
        >
          <div
            class="overflow-hidden mb-6"
          >
            <p
              class="text-elegant text-xs md:text-sm tracking-[0.3em] text-gold-400 opacity-0"
              :style="{ animation: 'fadeInUp 1s ease 0.5s forwards' }"
            >
              Artist Portfolio
            </p>
          </div>

          <div
            class="overflow-hidden"
          >
            <h1
              class="text-editorial text-5xl md:text-6xl lg:text-7xl xl:text-8xl font-medium text-cream-50 leading-none opacity-0"
              :style="{ animation: 'fadeInUp 1s ease 0.7s forwards' }"
            >
              Work in
              <br />
              <span
                class="italic gold-text-shimmer"
                :style="{ animation: 'goldTextShimmer 3s linear infinite, fadeInUp 1s ease 0.9s forwards', opacity: 0 }"
              >
                Progress
              </span>
            </h1>
          </div>

          <div
            class="mt-8 md:mt-12 overflow-hidden"
          >
            <p
              class="text-cream-300 text-sm md:text-base leading-relaxed max-w-md mx-auto md:mx-0 opacity-0"
              :style="{ animation: 'fadeInUp 1s ease 1.1s forwards' }"
            >
              Creating something extraordinary. Check back soon for the complete showcase of artistic expression.
            </p>
          </div>

          <div
            class="mt-12 md:mt-16 overflow-hidden"
          >
            <div
              class="inline-block gold-hover-effect cursor-pointer opacity-0"
              :style="{ animation: 'fadeInUp 1s ease 1.3s forwards' }"
            >
              <div
                class="gold-foil-border px-8 py-4 transition-all duration-500 hover:gold-glow"
                style="background: rgba(13, 13, 13, 0.4); backdrop-filter: blur(10px);"
              >
                <span class="text-elegant text-xs text-gold-300 tracking-[0.2em]">
                  Notify Me
                </span>
              </div>
            </div>
          </div>
        </div>

        <div
          class="absolute bottom-8 left-1/2 md:left-8 transform -translate-x-1/2 md:translate-x-0"
        >
          <div
            class="flex items-center space-x-2 opacity-0"
            :style="{ animation: 'fadeIn 1s ease 1.5s forwards' }"
          >
            <div class="w-2 h-2 rounded-full bg-gold-400 animate-pulse" />
            <span class="text-elegant text-xs text-cream-400 tracking-widest">
              Coming Soon
            </span>
          </div>
        </div>
      </section>
    </main>

    <div
      class="fixed bottom-0 left-0 right-0 h-px"
      :class="[
        'gold-gradient',
        'opacity-30'
      ]"
    />
  </div>
</template>

<script setup>
useHead({
  title: 'Artist Portfolio - Work in Progress',
  meta: [
    { name: 'description', content: 'Artist portfolio showcasing expressive art. Coming soon.' }
  ]
})
</script>

<style scoped>
@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

.gold-gradient {
  background: linear-gradient(90deg, transparent, #F0D7A3, #E6BA59, #D4A847, #E6BA59, #F0D7A3, transparent);
  background-size: 200% auto;
  animation: goldShift 4s linear infinite;
}

@keyframes goldShift {
  0% { background-position: 200% center; }
  100% { background-position: -200% center; }
}
</style>
