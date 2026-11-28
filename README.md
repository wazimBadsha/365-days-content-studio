# 365 Days Content Studio — Meridian 365

A 365-day AI engineering curriculum and content-production studio. The project includes a command-center web app, lesson catalog and assets, copy-ready YouTube/social content packages, and a Python production pipeline.

## Product status

- Curriculum: 365 lessons and copy-ready packages.
- Publishing: **manual only**; no automatic social publishing.
- Video readiness is tracked honestly: a still title card without audio is not considered a cinematic explainer.
- Existing cinematic/audio explainers are included where available.

## Run the web app

Requirements: Node.js 22+ and npm.

```bash
npm ci
npm run dev
```

The development server is configured for `0.0.0.0:8080`.

## Build and verify

```bash
npm run typecheck
npm test
npm run build
```

## Content production pipeline

Requirements: Python 3.10+ and the package in `requirements.txt`.

```bash
python3 -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt
python3 scripts/meridian-produce.py --catalog-only
python3 scripts/meridian-produce.py
```

Or use the wrapper:

```bash
./run.sh --catalog-only
```

## Project layout

- `src/` — TanStack Start application source.
- `public/data/` — lesson catalog and audit data served to the app.
- `public/media/` and `public/thumbs/` — media and lesson thumbnails.
- `scripts/meridian-produce.py` — production pipeline.
- `grok_content_os/` — Python package entry points.
- `prompts/` — orchestration prompt and daily command.
- `config/curriculum.json` — curriculum progress metadata.
- `migrations/` — database migration files.

## Deployment

The Vite/TanStack configuration includes the Vercel Nitro preset. Connect this repository to Vercel and configure required environment variables in the Vercel project settings. Never commit secrets or `.env` files.

## Sync the complete workspace to GitHub

After authenticating GitHub on your machine (`gh auth login` when using GitHub CLI), run:

```bash
./scripts/push-to-github.sh
```

The script clones `wazimBadsha/365-days-content-studio`, mirrors this workspace to `main`, excludes local caches and environment files, creates one import commit, and pushes it. Review the staged summary before running if you have modified the workspace.
