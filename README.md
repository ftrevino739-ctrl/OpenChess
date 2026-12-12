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

1. Create a project at https://supabase.com/.
2. In Project Settings → API, copy the **Project URL** and the **anon/public (publishable) key**.
3. Add repository Actions variables `SUPABASE_URL` and `SUPABASE_ANON_KEY`; the Pages workflow injects them into `auth-config.js` at build time. For local testing, set the values in `auth-config.js`.
4. Run `supabase/schema.sql` in the Supabase SQL Editor.
5. In Authentication → URL Configuration, set the Site URL to `https://ftrevino739-ctrl.github.io/OpenChess/` and add that URL plus `http://localhost:8000/` to the allowed redirect URLs.
6. Enable the providers you want in Authentication → Sign In / Providers. Each provider also needs its own OAuth client credentials in its provider console. Use the callback URL shown by Supabase in that provider's console.
7. Save the changes and test email sign-up, email sign-in, and each enabled OAuth provider.

Do not publish a `service_role` key or an OAuth client secret. The Project URL and anon/publishable key are intended to be public when Row Level Security is enabled.

**Connection status:** the application code and database schema are prepared, but this repository does not yet contain a project URL or anon/public key. OAuth provider credentials must also be supplied in the Supabase dashboard before those providers can sign in.

See [SUPABASE_SETUP.md](SUPABASE_SETUP.md) for the full setup checklist.

## Online play and ratings

Private rooms currently use PeerJS for peer-to-peer transport. This is not a server-authoritative matchmaking service. Rated matchmaking, persistent ratings, and Elo updates still require a dedicated game backend. Grandmaster profiles are local computer opponents with approximate reference ratings; they are not official Chess.com bots or exact replicas of those players.

## Deployment

GitHub Pages publishes the root directory from the `main` branch:

https://ftrevino739-ctrl.github.io/OpenChess/

## License

MIT
