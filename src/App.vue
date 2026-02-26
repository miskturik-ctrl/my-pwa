<template>
  <div id="app">
   <hero/> 
  </div>

 
</template>

<script setup>
import { ref } from 'vue';
import hero from '@/components/hero.vue'
import { RouterLink, RouterView } from 'vue-router'

</script>
<style>
html, body {
  margin: 0;
  padding: 0;
  height: 100%;
}
</style>
<style scoped>
#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  text-align: center;
  color: #2c3e50;
}
</style>
