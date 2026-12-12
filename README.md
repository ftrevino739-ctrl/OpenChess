# OpenChess

OpenChess is an open-source chess project with a responsive browser interface.

## Features

- Landing page with animated 3D-inspired chess pawn, scroll reveals and subtle hover depth.
- Account entry screen, guest mode and Supabase authentication integration.
- Google, Apple, Microsoft, GitHub and Discord provider buttons with brand icons.
- Chessboard, legal moves, move history, board rotation and local computer opponent.
- Difficulty selection and a list of grandmaster-inspired bot profiles with reference ratings.
- Private peer-to-peer rooms without rating.
- Bullet, blitz and rapid time controls.

## Run locally

Serve the root directory over HTTP:

```bash
python -m http.server 8000
```

Open http://localhost:8000.

## Accounts

GitHub Pages is static hosting. Real email and OAuth authentication requires Supabase:

1. Create a project at https://supabase.com/.
2. Copy the Project URL and anon/public key from Project Settings → API.
3. Set `supabaseUrl` and `supabaseAnonKey` in `auth-config.js`.
4. Add `https://ftrevino739-ctrl.github.io/OpenChess/` to Authentication → URL Configuration.
5. Enable and configure the OAuth providers in Supabase. Each provider requires its own developer-console credentials and callback URL.

Never publish a Supabase service-role key or OAuth client secret. Guest profiles are stored in the current browser.

## Online play and ratings

Private rooms currently use PeerJS for peer-to-peer transport. This is not a server-authoritative matchmaking service. Rated matchmaking, persistent ratings and Elo updates require a backend and are not yet active. Grandmaster profiles are local computer opponents with reference ratings, not official Chess.com bots or exact replicas of those players.

## Deployment

GitHub Pages publishes the root directory from the `main` branch.

https://ftrevino739-ctrl.github.io/OpenChess/

## License

MIT
