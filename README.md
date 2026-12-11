# OpenChess

A lightweight chess experience for the browser: play against a local computer opponent or challenge another player with a room code.

## Features

- Responsive chessboard with legal move validation, move history, board flip and undo.
- Computer opponent with selectable search depth and a material/position evaluation.
- Private peer-to-peer rooms using PeerJS for direct two-player games.
- Minimal interface with restrained glass surfaces and no account requirement.
- Static hosting on GitHub Pages.

## Run locally

Open `index.html` through a local static web server (ES modules require HTTP):

```bash
python -m http.server 8000
```

Then visit `http://localhost:8000`.

## Online games

OpenChess uses PeerJS's public signaling service to establish a direct browser-to-browser data connection. Create a room and share its room code with the other player. Both browsers must remain open. The signaling service and network conditions are external dependencies; this prototype does not provide accounts, persistent matchmaking, rankings, or a hosted game server.

## Deploy

GitHub Actions deploys the root of the repository to GitHub Pages on pushes to `main`. Enable Pages in repository settings and select **GitHub Actions** as the build and deployment source if GitHub has not enabled it automatically.

## Technology

- chess.js for legal chess rules and move validation
- PeerJS for peer-to-peer multiplayer transport
- Native HTML, CSS and JavaScript modules

## License

MIT
