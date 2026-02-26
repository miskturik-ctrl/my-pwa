<template>
  <div class="hello">
    <h1>{{ msg }}</h1>
    <p>
      Per iniziare a sviluppare, modifica i file in <code>src/</code>.
    </p>
    <p>
      Visita la <a href="https://vuejs.org" target="_blank">documentazione Vue</a>
      per saperne di più.
    </p>
  </div>
</template>

<script setup>
defineProps({
  msg: {
    type: String,
    required: true
  }
})
</script>

<style scoped>
.hello {
  padding: 20px;
}

h1 {
  font-weight: 500;
  font-size: 2.6rem;
  position: relative;
  top: -10px;
}

h3 {
  font-size: 1.2rem;
}

a {
  color: #42b983;
}

code {
  background-color: #eee;
  padding: 2px 4px;
  border-radius: 4px;
  color: #304455;
}
</style>
