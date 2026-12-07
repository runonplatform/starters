<script setup lang="ts">
useHead({
  title: 'Nuxt on Run on Platform',
  htmlAttrs: { lang: 'en' }
})
</script>

<template>
  <main>
    <NuxtRouteAnnouncer />
    <p class="eyebrow">Run on Platform</p>
    <h1>Your Nuxt app is running.</h1>
    <p>This is a starter. Connect your own Git repository to replace it with your app.</p>
  </main>
</template>

<style>
:root {
  color-scheme: light dark;
  --background: #ffffff;
  --foreground: #171717;
  --muted: #666666;
}

@media (prefers-color-scheme: dark) {
  :root {
    --background: #0a0a0a;
    --foreground: #ededed;
    --muted: #999999;
  }
}

* {
  box-sizing: border-box;
  margin: 0;
}

body {
  min-height: 100vh;
  display: grid;
  place-items: center;
  padding: 24px;
  color: var(--foreground);
  background: var(--background);
  font-family: system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
  line-height: 1.5;
}

main {
  max-width: 560px;
}

.eyebrow {
  font-size: 14px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: var(--muted);
}

h1 {
  margin: 8px 0 16px;
  font-size: 32px;
  line-height: 1.2;
}

p {
  color: var(--muted);
}
</style>
