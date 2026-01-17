# Artist Portfolio - Coming Soon

A sophisticated, editorial-style "Coming Soon" landing page with an animated oil painting texture and elegant serif typography.

## Features

- **Split-screen layout**: 50/50 left-right split on desktop, responsive stacking on mobile/tablet
- **Animated oil painting texture**: Canvas-based procedural generation with subtle, continuous animation
- **Elegant typography**: Playfair Display serif font with gold foil accents
- **Smooth transitions**: CSS animations with shimmer effects and hover states
- **Gold foil accents**: Subtle highlights, borders, and hover states for luxury feel
- **Fully responsive**: Optimized for mobile, tablet, and desktop
- **Minimalist navigation**: Visual-only navigation with elegant hover effects
- **Vercel-ready**: Pre-configured for seamless deployment

## Tech Stack

- **Nuxt 3**: Vue framework for building the application
- **Tailwind CSS**: Utility-first CSS framework for styling
- **Canvas API**: For generating the animated oil painting texture
- **Vercel**: Deployment platform

## Project Structure

```
├── assets/
│   └── css/
│       └── tailwind.css          # Custom CSS with gold effects
├── components/
│   ├── OilPaintingCanvas.vue     # Animated oil painting component
│   └── MinimalNav.vue            # Minimalist navigation
├── pages/
│   └── index.vue                 # Main landing page
├── public/                        # Static assets
├── app.vue                       # Root component
├── nuxt.config.ts                # Nuxt configuration
├── tailwind.config.js            # Tailwind configuration
├── vercel.json                   # Vercel deployment config
└── package.json                  # Dependencies
```

## Getting Started

### Prerequisites
- Node.js 18+ installed
- npm or yarn package manager

### Installation

```bash
# Install dependencies
npm install

# Run development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

The development server will start at `http://localhost:3000`

## Deployment to Vercel

### Option 1: Vercel CLI

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel
```

### Option 2: Vercel Dashboard

1. Push your code to GitHub/GitLab/Bitbucket
2. Import the project in Vercel dashboard
3. Vercel will automatically detect the Nuxt configuration
4. Click Deploy

### Manual Deployment

The `vercel.json` file is already configured with:
- Build command: `npm run build`
- Output directory: `.output/public`
- Framework: `nuxtjs`

## Design Highlights

### Oil Painting Animation

The oil painting texture is procedurally generated using:
- Canvas API for rendering
- Multiple color layers for depth
- Subtle movement and wobble effects
- Gold accent strokes that shimmer
- Responsive sizing that adapts to screen dimensions

### Typography

- **Headings**: Playfair Display (serif) for editorial elegance
- **Navigation**: Inter (sans-serif) for modern minimalism
- **Gold text shimmer**: Animated gradient effect on "Progress" text

### Color Palette

- **Background**: Deep charcoal (#0D0D0D)
- **Gold accents**: 9-shade gradient from #F9F4E8 to #9E7211
- **Text tones**: Cream variations for readability

### Responsive Breakpoints

- **Mobile**: Stacked layout, 50vh each section
- **Tablet (md)**: 50/50 split with adjusted spacing
- **Desktop (lg/xl)**: Full split-screen with maximum typography scale

## Performance Optimizations

- Efficient canvas rendering with requestAnimationFrame
- CSS animations using transforms and opacity
- Lazy loading ready structure
- Optimized build output with gzip compression
- Tree-shaking for minimal bundle size

## Browser Support

- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- Mobile browsers (iOS Safari, Chrome Mobile)

## License

Proprietary - All rights reserved
