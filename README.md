# Run on Platform starters

Six small starter apps, one per folder (`nextjs`, `tanstack-start`, `astro`,
`nuxt`, `sveltekit`, `react-router`), each a current TypeScript release of its
framework that serves one page from a Node server. The platform runs three
commands in a starter's folder, on Node 22 or 24: `npm ci`, then
`npm run build`, then `npm start`. The server is started with `PORT=3000`,
`HOST=127.0.0.1` and `NODE_ENV=production` and must listen on that port (on
`HOST`, or on all interfaces); no other environment variables, database or
account are needed. Each starter is a placeholder: connect your own Git
repository to replace it.
