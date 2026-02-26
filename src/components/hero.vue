<!--codehtml
<Hero />
-->
<template>
  <div class="hero" @mousemove="handleParallax">

    <!-- VIEWER -->
    <div class="viewer">
      <transition name="viewer" mode="out-in">
        <div
          v-if="activeIndex !== null"
          :key="activeIndex"
          class="viewer-inner"
        >
          <div class="image-wrapper">
            <img :src="slices[activeIndex].image" />
          </div>

          <div class="viewer-text">
            <h1>{{ slices[activeIndex].title }}</h1>
            <p>{{ slices[activeIndex].description }}</p>
          </div>
        </div>

        <div v-else key="default" class="viewer-placeholder">
          <h1>Creative Direction</h1>
        </div>
      </transition>
    </div>

    <!-- SLICES -->
    <div class="slices">
      <div
        v-for="(slice, index) in slices"
        :key="index"
        class="slice"
        :class="{ active: activeIndex === index }"
        :style="sliceStyle(index)"
        @click="setActive(index)"
      >
        <div class="slice-overlay">
          <h2>{{ slice.title }}</h2>
        </div>
      </div>
    </div>

  </div>
</template>

<script setup>
import { ref } from "vue";

const activeIndex = ref(null);

const slices = ref([
  {
    title: "Design",
    description: "Immersive visual systems and cinematic brand identity.",
    image: "https://images.unsplash.com/photo-1492724441997-5dc865305da7"
  },
  {
    title: "Branding",
    description: "Bold, strategic and timeless brand experiences.",
    image: "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee"
  },
  {
    title: "Digital",
    description: "Interactive platforms engineered for emotion.",
    image: "https://images.unsplash.com/photo-1522202176988-66273c2fd55f"
  },
  {
    title: "Strategy",
    description: "Creative intelligence backed by data.",
    image: "https://images.unsplash.com/photo-1519389950473-47ba0277781c"
  }
]);

const setActive = (i) => {
  activeIndex.value = i;
};

const sliceStyle = (index) => {
  return {
    backgroundImage: `url(${slices.value[index].image})`,
    backgroundSize: 'cover',
    backgroundPosition: 'center',
    width: '25%', // ciascuna barra 1/4 della larghezza
    height: '100vh', // tutta altezza
  };
};

/* Parallax cinematic */
const handleParallax = (e) => {
  if (activeIndex.value === null) return;

  const viewer = document.querySelector(".image-wrapper img");
  if (!viewer) return;

  const x = (e.clientX / window.innerWidth - 0.5) * 20;
  const y = (e.clientY / window.innerHeight - 0.5) * 20;

  viewer.style.transform = `scale(1.05) translate(${x}px, ${y}px)`;
};
</script>

<style scoped>
.hero {
  display: flex;
  height: 100vh;
  width: 100vw;
  overflow: hidden;
  background: #0e0e0e;
  font-family: sans-serif;
}

/* ================= VIEWER ================= */
.viewer {
  width: 75%;
  position: relative;
  overflow: hidden;
}

.viewer-inner {
  position: relative;
  width: 100%;
  height: 100%;
}

.image-wrapper {
  width: 100%;
  height: 100%;
  overflow: hidden;
  clip-path: inset(0 100% 0 0);
  animation: revealImage 1.2s cubic-bezier(.77,0,.18,1) forwards;
}

.image-wrapper img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transform: scale(1.05);
  transition: transform 0.4s ease;
}

@keyframes revealImage {
  to { clip-path: inset(0 0 0 0); }
}

.viewer-text {
  position: absolute;
  bottom: 80px;
  left: 80px;
  color: white;
  max-width: 420px;
  opacity: 0;
  transform: translateY(40px);
  animation: textReveal 1s 0.6s forwards;
}

@keyframes textReveal {
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.viewer-text h1 {
  font-size: 3.2rem;
  font-weight: 600;
  margin-bottom: 20px;
  letter-spacing: -1px;
}

.viewer-text p {
  font-size: 1.1rem;
  line-height: 1.7;
  opacity: 0.85;
}

.viewer-placeholder {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: white;
  font-size: 2.5rem;
}

/* ================= SLICES ================= */
.slices {
  width: 25%;
  display: flex;
}

.slice {
  flex: 1;
  height: 100vh; /* tutta altezza */
  position: relative;
  cursor: pointer;
  transition: flex 0.8s cubic-bezier(.77,0,.18,1), filter 0.5s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  writing-mode: vertical-rl; /* testo verticale */
  text-orientation: mixed;
}

.slice.active {
  flex: 2; /* barra attiva più larga */
}

.slice:not(.active):hover {
  filter: brightness(1.2);
}

.slice-overlay h2 {
  transform: rotate(180deg); /* testo leggibile */
  font-size: 1.2rem;
  letter-spacing: 3px;
  text-transform: uppercase;
  color: white;
  opacity: 0.9;
}

/* ================= TRANSITION ================= */
.viewer-enter-active,
.viewer-leave-active {
  transition: opacity 0.6s ease;
}

.viewer-enter-from,
.viewer-leave-to {
  opacity: 0;
}
</style>
