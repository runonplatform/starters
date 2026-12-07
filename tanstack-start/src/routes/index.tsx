import { createFileRoute } from '@tanstack/react-router'

export const Route = createFileRoute('/')({ component: Home })

function Home() {
  return (
    <main>
      <p className="eyebrow">Run on Platform</p>
      <h1>Your TanStack Start app is running.</h1>
      <p>
        This is a starter. Connect your own Git repository to replace it with
        your app.
      </p>
    </main>
  )
}
