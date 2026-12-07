import type { Route } from "./+types/home";

export function meta({}: Route.MetaArgs) {
  return [
    { title: "React Router on Run on Platform" },
    {
      name: "description",
      content: "A React Router starter running on Run on Platform.",
    },
  ];
}

export default function Home() {
  return (
    <main>
      <p className="eyebrow">Run on Platform</p>
      <h1>Your React Router app is running.</h1>
      <p>
        This is a starter. Connect your own Git repository to replace it with
        your app.
      </p>
    </main>
  );
}
