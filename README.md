# OpenChess

OpenChess is an open-source chess project with a responsive browser interface.

## Features

- A sculpted 3D chess pawn, a 3D chessboard illustration, cursor reveal, and a warm coffee-and-porcelain Liquid Glass design.
- Persistent light and night themes.
- English interface with Supabase email and OAuth account support.
- Google, Apple, Microsoft, GitHub, and Discord sign-in buttons.
- Chessboard, legal moves, move history, and a local computer opponent.
- Difficulty selection and grandmaster-inspired local bot profiles with reference ratings.
- Private peer-to-peer rooms so friends can play together.
- Bullet, blitz, and rapid time controls.

## Run locally

Serve the root directory over HTTP:

```bash
python -m http.server 8000
```

Open http://localhost:8000.

## Supabase accounts

The browser client is already integrated. To connect it to a real Supabase project:

1. Use the Supabase project URL and public publishable key in `auth-config.js` (already configured for the current project). Optionally set repository Actions variables `SUPABASE_URL` and `SUPABASE_ANON_KEY` to override them during deployment.
2. Run `supabase/schema.sql` in the Supabase SQL Editor.
3. In Authentication → URL Configuration, set the Site URL to `https://ftrevino739-ctrl.github.io/OpenChess/` and add that URL to the allowed redirect URLs.
4. Enable each provider in Authentication → Sign In / Providers and save its OAuth client ID and client secret in Supabase.
5. In each identity provider's developer console, add this exact Supabase callback URL: `https://beuxiqvrfgvbxxefuadr.supabase.co/auth/v1/callback`.
6. Test email sign-up, email sign-in, and each configured OAuth provider.

Do not publish a `service_role` key or an OAuth client secret. The Project URL and anon/publishable key are intended to be public when Row Level Security is enabled.

**Connection status:** the browser client is configured with the supplied Supabase project URL and publishable key. OAuth will only complete after the selected provider is enabled and its client credentials and callback URL are configured in the provider console and Supabase dashboard.

See [SUPABASE_SETUP.md](SUPABASE_SETUP.md) for the full setup checklist.

## Online play and ratings

Private rooms currently use PeerJS for peer-to-peer transport. This is not a server-authoritative matchmaking service. Rated matchmaking, persistent ratings, and Elo updates still require a dedicated game backend. Grandmaster profiles are local computer opponents with approximate reference ratings; they are not official Chess.com bots or exact replicas of those players.

## Deployment

GitHub Pages publishes the root directory from the `main` branch:

https://ftrevino739-ctrl.github.io/OpenChess/

## License

MIT
