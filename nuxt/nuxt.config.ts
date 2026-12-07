// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  // No usage data is sent to the Nuxt project.
  telemetry: false,
  // Always build a plain Node server, whatever the build machine looks like.
  nitro: { preset: 'node-server' }
})
