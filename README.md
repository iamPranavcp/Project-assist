# Project Assist

A minimalistic, feature-rich local web application for organizing project resources in one place — website links with preview thumbnails, materials, uploaded assets, notes/snippets, editable projects, and milestone progress bars.

## Features

- **Projects Dashboard**: Grid and list views with status filtering (`Active`, `Completed`, `Paused`, `Archived`), tag filtering, search, JSON backup export/import, and live milestone progress bars.
- **Project Workspace**: Click into any project to manage links, materials, assets, and milestones, or edit/delete the project metadata.
- **Website Links with Thumbnails**: Automatically fetches OpenGraph/Twitter preview images, page titles, descriptions, and favicons (with SSRF private-IP protection and domain/favicon fallback cards), plus pinning and custom thumbnail editing.
- **Materials, Assets & Notes**: Drag-and-drop local file uploads (with image lightbox preview and download), material requirement tracking (`Needed` → `Ready` → `In Use`), and copyable notes or code snippets.
- **Milestones & Progress Tracking**: Interactive checklist with completion toggles, optional due dates, and reordering that updates project progress everywhere.
- **Quick Jump & Theme**: `Ctrl+K` global search across projects, links, materials, and milestones, plus system-aware light and dark mode.

## Tech Stack

- **Frontend**: React, TypeScript, Vite, Lucide Icons
- **Backend**: Express, Multer, Cheerio
- **Database**: Built-in `node:sqlite` (`DatabaseSync` in Node.js 24+) + local disk storage under `data/`

## Prerequisites

- **Node.js `>= 24.0.0`** (uses built-in `node:sqlite` and `node:sea` for optional `.exe` packaging)

## Getting Started

```bash
# Install dependencies
npm install

# Run development servers (API on :3001 + Vite on :5173)
npm run dev
```

Open `http://localhost:5173` in development, or build and run the production server on `http://localhost:3001`:

```bash
npm run build
npm start
```

## Scripts

| Command | Description |
| --- | --- |
| `npm run dev` | Run backend API (`tsx watch`) and Vite frontend concurrently |
| `npm run build` | Build frontend (`dist/client`) and backend (`dist/server`) |
| `npm start` | Start production server (`http://localhost:3001`) |
| `npm run typecheck` | Run TypeScript type checks for client and server |
| `npm test` | Run backend & link-preview tests (`tsx --test`) |
| `npm run build:exe` | Package a standalone Windows executable at `release/ProjectAssist.exe` |

## Windows Standalone `.exe` & Desktop Launcher

To compile a self-contained Windows executable (Node.js Single Executable Application with embedded frontend assets and icon):

```powershell
npm run build:exe
```

This outputs `release/ProjectAssist.exe`. When run standalone, it stores SQLite data and uploads in `%LOCALAPPDATA%\ProjectAssist\data` (or a `data\` folder placed next to the `.exe` for portable use).

You can also use `launch-desktop.vbs` / `launch-desktop.ps1` to silently start the local server and open `http://localhost:3001` in Chrome/Edge `--app` mode.

## Project Structure

```text
├── public/               # App icons (app.ico, logo.png, favicon.png) & manifest
├── scripts/              # Windows .exe SEA build script
├── server/               # Express API, SQLite schema, link preview fetcher & tests
├── src/                  # React UI, pages, components & CSS tokens
├── launch-desktop.ps1    # Windows silent launcher script
├── launch-desktop.vbs    # Wrapper to avoid console flash
└── vite.config.ts        # Vite config with /api and /uploads proxy
```
