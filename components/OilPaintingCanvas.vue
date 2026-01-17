<template>
  <canvas
    ref="canvas"
    class="w-full h-full"
    :style="{ opacity: mounted ? 1 : 0, transition: 'opacity 1s ease' }"
  />
</template>

<script setup>
const canvas = ref(null)
const mounted = ref(false)
let ctx = null
let animationId = null
let time = 0
let strokeSeeds = []

const resizeCanvas = () => {
  if (canvas.value && canvas.value.parentElement) {
    const width = canvas.value.parentElement.clientWidth
    const height = canvas.value.parentElement.clientHeight

    canvas.value.width = width * window.devicePixelRatio
    canvas.value.height = height * window.devicePixelRatio
    canvas.value.style.width = width + 'px'
    canvas.value.style.height = height + 'px'

    if (ctx) {
      ctx.scale(window.devicePixelRatio, window.devicePixelRatio)
    }

    generateStrokeSeeds(width, height)
  }
}

const generateStrokeSeeds = (width, height) => {
  const baseColors = [
    '#8B4513', '#A0522D', '#CD853F', '#DEB887',
    '#D2691E', '#BC8F8F', '#F4A460', '#DAA520',
    '#B8860B', '#556B2F', '#6B8E23', '#808000',
    '#2F4F4F', '#4A4A4A', '#5C4033', '#8B7355'
  ]

  const numStrokes = Math.floor((width * height) / 8000)
  strokeSeeds = []

  for (let i = 0; i < numStrokes; i++) {
    strokeSeeds.push({
      x: (i * 137.5) % width,
      y: (i * 73.3) % height,
      baseSize: 15 + Math.random() * 40,
      angle: Math.random() * Math.PI * 2,
      colorIndex: Math.floor(Math.random() * baseColors.length),
      isGold: Math.random() < 0.08,
      timeOffset: Math.random() * Math.PI * 2,
      speed: 0.3 + Math.random() * 0.7,
      phase: Math.random() * Math.PI * 2
    })
  }
}

const createOilStroke = (x, y, size, angle, color, timeOffset) => {
  ctx.save()
  ctx.translate(x, y)
  ctx.rotate(angle)

  const gradient = ctx.createRadialGradient(0, 0, 0, 0, 0, size)
  gradient.addColorStop(0, color)
  gradient.addColorStop(0.5, `${color}99`)
  gradient.addColorStop(1, `${color}00`)

  ctx.fillStyle = gradient
  ctx.beginPath()

  const wobble = Math.sin(time * 0.5 + timeOffset) * 0.3
  ctx.ellipse(0, 0, size * (1 + wobble), size * (0.6 + wobble * 0.5), 0, 0, Math.PI * 2)
  ctx.fill()

  ctx.restore()
}

const drawOilPainting = () => {
  if (!ctx || !canvas.value) return

  const width = canvas.value.width / window.devicePixelRatio
  const height = canvas.value.height / window.devicePixelRatio

  ctx.fillStyle = '#0D0D0D'
  ctx.fillRect(0, 0, width, height)

  const baseColors = [
    '#8B4513', '#A0522D', '#CD853F', '#DEB887',
    '#D2691E', '#BC8F8F', '#F4A460', '#DAA520',
    '#B8860B', '#556B2F', '#6B8E23', '#808000',
    '#2F4F4F', '#4A4A4A', '#5C4033', '#8B7355'
  ]

  const goldAccents = ['#F0D7A3', '#E6BA59', '#D4A847', '#C29635']

  strokeSeeds.forEach((seed, index) => {
    const color = seed.isGold
      ? goldAccents[Math.floor(Math.random() * goldAccents.length)]
      : baseColors[seed.colorIndex]

    const movementX = Math.sin(time * seed.speed + seed.phase) * 3
    const movementY = Math.cos(time * seed.speed * 0.7 + seed.phase) * 2
    const sizeVariation = Math.sin(time * 0.3 + seed.timeOffset) * 0.4

    const x = seed.x + movementX
    const y = seed.y + movementY
    const size = seed.baseSize * (1 + sizeVariation)
    const angle = seed.angle + Math.sin(time * 0.2 + seed.phase) * 0.3

    createOilStroke(x, y, size, angle, color, seed.timeOffset)

    if (seed.isGold) {
      const glowSize = size * 1.5
      const glowGradient = ctx.createRadialGradient(x, y, 0, x, y, glowSize)
      glowGradient.addColorStop(0, `${color}33`)
      glowGradient.addColorStop(0.5, `${color}11`)
      glowGradient.addColorStop(1, `${color}00`)

      ctx.fillStyle = glowGradient
      ctx.beginPath()
      ctx.arc(x, y, glowSize, 0, Math.PI * 2)
      ctx.fill()
    }
  })

  time += 0.01
  animationId = requestAnimationFrame(drawOilPainting)
}

onMounted(() => {
  ctx = canvas.value.getContext('2d')
  resizeCanvas()
  mounted.value = true
  drawOilPainting()
})

onUnmounted(() => {
  if (animationId) {
    cancelAnimationFrame(animationId)
  }
  window.removeEventListener('resize', resizeCanvas)
})

watch(() => canvas.value?.parentElement?.clientWidth, () => {
  resizeCanvas()
})

onBeforeMount(() => {
  window.addEventListener('resize', resizeCanvas)
})
</script>
