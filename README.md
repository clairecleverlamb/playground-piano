# Playground Piano

**Learn to play piano — for everyone.**  
A friendly, easy-to-use app for beginners and advanced learners.

- **Repo:** [github.com/clairecleverlamb/playground-piano](https://github.com/clairecleverlamb/playground-piano)

---

## Tech stack

| Layer        | Technology | Why |
|-------------|------------|-----|
| **Frontend** | React 18 + TypeScript | UI, type safety, great ecosystem for interactive apps |
| **Build**   | Vite 5 | Fast dev server, instant HMR, optimized production bundles |
| **Styling** | Plain CSS (CSS variables) | No extra deps; easy to add Tailwind or a design system later |
| **Runtime** | Node 20+ | LTS, required for tooling only (app is static in browser) |
| **Containers** | Docker + Docker Compose | Same environment for all devs; optional production image with nginx |

**Planned (not yet added):**  
Web Audio API for sound, responsive piano keyboard component, lessons/songs, and optional backend (e.g. Node/Express) for progress and accounts.

---

## Prerequisites

- **Node.js** 18+ (20 LTS recommended)
- **npm** (comes with Node)
- **Docker & Docker Compose** (optional, for containerized run)

---

## Quick start (local)

```bash
# Clone (if you haven’t)
git clone https://github.com/clairecleverlamb/playground-piano.git
cd playground-piano

# Install dependencies
npm install

# Start dev server
npm run dev
```

Open **http://localhost:5173**.

---

## Scripts

| Command | Description |
|--------|-------------|
| `npm run dev` | Start Vite dev server (hot reload) |
| `npm run build` | TypeScript check + production build to `dist/` |
| `npm run preview` | Serve the production build locally |
| `npm run lint` | Run ESLint |

---

## Docker

### Development (with hot reload)

```bash
docker compose up --build
```

App runs at **http://localhost:5173**. Code changes are reflected in the container.

### Production-style build (nginx)

```bash
docker compose -f docker-compose.yml -f docker-compose.prod.yml up --build
```

Serves the built app at **http://localhost:8080**.

### Build images only

```bash
# Dev image (default target)
docker build -t playground-piano:dev --target development .

# Production image (nginx + static files)
docker build -t playground-piano:latest --target production .
```

---

## Project structure

```
playground-piano/
├── public/           # Static assets (favicon, etc.)
├── src/
│   ├── App.tsx       # Root component
│   ├── main.tsx      # Entry point
│   ├── index.css     # Global styles
│   └── vite-env.d.ts
├── index.html
├── package.json
├── tsconfig.json
├── vite.config.ts
├── Dockerfile        # Multi-stage: development + production
├── docker-compose.yml
├── docker-compose.prod.yml
└── nginx.conf        # Used by production Docker image
```

---

## Contributing

1. Fork the repo and clone it.
2. Create a branch, make changes, run `npm run lint` and `npm run build`.
3. Open a pull request against `main`.

---

## License

MIT (or your chosen license).
