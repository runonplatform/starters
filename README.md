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

## Kept up to date automatically

Once a week (`.github/workflows/refresh.yml`) each starter is moved to the
newest releases of its framework and dependencies, then installed, built and
run exactly as the platform runs it. It is committed only if it still serves
its page. If the newest releases do not work together yet, the newest within
the versions it is already on are used; if nothing works, the starter is left
as it was and the run fails, so a new site always gets a version that was
seen to work.
