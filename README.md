# OpenChess

OpenChess is a browser chess app with a clean, chess-first interface.

## Current features

- Legal chess moves, check/checkmate/draw detection, move history and board rotation.
- Play against the local computer opponent at four search levels.
- Bullet, blitz and rapid-style clocks, with increment support for 5+3.
- A chess clock counts down continuously; the side to move is highlighted and turns red when that side is in check.
- Guest profiles with a locally saved username.
- Google, Apple, Microsoft, GitHub and Discord OAuth buttons, plus email/password account flows through Supabase Auth.
- Private browser-to-browser game rooms through PeerJS.

## Run locally

Serve the project through HTTP because the app uses JavaScript modules:

```bash
python -m http.server 8000
```

Open http://localhost:8000.

## Enable real accounts and social login

GitHub Pages is static hosting, so OAuth needs an external identity service. OpenChess uses Supabase Auth.

1. Create a Supabase project at https://supabase.com/.
2. In Project Settings → API, copy the Project URL and the anon/public key.
3. Put those two values in `auth-config.js` as `supabaseUrl` and `supabaseAnonKey`. The anon key is intended for browser use; never put a service-role key in this file.
4. In Supabase Authentication → URL Configuration, add these redirect URLs:
   - `https://ftrevino739-ctrl.github.io/OpenChess/`
   - Your local development URL, such as `http://localhost:8000/`
5. In Authentication → Providers, enable and configure Google, Apple, Azure (Microsoft), GitHub or Discord as needed. Each provider also needs its own OAuth app credentials and callback URL configured in that provider's developer console.
6. Commit the configured `auth-config.js` to your public repository only if you are comfortable publishing the Supabase project URL and anon/public key. Never publish private OAuth client secrets or a service-role key.

Until Supabase is configured, users can continue as guests and save a display name in their browser. Guest names are local to that browser and are not globally unique.

## Online games

Room-code games use PeerJS for peer-to-peer connections. Both players must keep the page open. This is a prototype, not a hosted matchmaking service; it does not yet include persistent accounts, friends, public matchmaking, rated games or a server-authoritative clock.

## Deploy

GitHub Actions publishes the root directory to GitHub Pages when changes are pushed to `main`. The published app is:

https://ftrevino739-ctrl.github.io/OpenChess/

## Technology

- chess.js for chess rules and legal move validation
- PeerJS for peer-to-peer game transport
- Supabase Auth for optional external account authentication
- Native HTML, CSS and JavaScript modules

## License

MIT
