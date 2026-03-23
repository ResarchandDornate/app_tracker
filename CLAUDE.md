# Ornate App Deployment Tracker

## What This Is

A static single-page deployment tracker for **Ornate / UnityESS** team. It tracks all apps (web, mobile, API) across environments (Production, Development, Staging, Planning) with their deployment details, ownership, and change history.

## Architecture

Frontend (Vercel) + API (Vercel Serverless Functions) + Database (Neon PostgreSQL).

```
Browser → Vercel Serverless Functions (/api/*) → Neon PostgreSQL
```

### Files

- `index.html` — Frontend: HTML + CSS + vanilla JS (no framework)
- `api/db.js` — Neon database connection helper
- `api/apps.js` — CRUD API for app registry (GET/POST/PUT/DELETE)
- `api/changelog.js` — CRUD API for change log (GET/POST/DELETE)
- `schema.sql` — Database schema + seed data (run once in Neon SQL Editor)
- `data.json` — Data backup export
- `vercel.json` — Vercel routing config
- `package.json` — Dependencies (@neondatabase/serverless)

### Data Flow

```
User action → fetch(/api/...) → Vercel serverless function → Neon PostgreSQL → JSON response → re-render UI
```

All data is stored in Neon PostgreSQL. Everyone who opens the app sees the same shared data. The DB uses snake_case columns; the frontend maps them to camelCase via `mapApp()` and `mapChangeLog()`.

## Data Schema

### App Registry

Each app has these fields. **New fields can be added** — just add the property to the object and the UI column:

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| `id` | number | auto | Auto-incremented |
| `appName` | string | yes | Display name |
| `appType` | string | no | Web App, Mobile App, API Service, Desktop App, Other |
| `techStack` | string | no | Free text, e.g. "React + Node.js" |
| `environment` | string | no | Production, Development, Staging, Planning |
| `deploymentUrl` | string | no | Full URL or "apk file" etc. |
| `serverCloud` | string | no | e.g. Vercel, AWS EC2, GDrive |
| `database` | string | no | e.g. PostgreSQL, No DB |
| `appOwner` | string | no | Person or team name |
| `status` | string | no | Live, Testing, In Progress, Planning, Degraded |
| `notes` | string | no | Free text |
| `lastUpdated` | string | auto | ISO date, set on save |
| `version` | string | no | e.g. v1.2.0 |
| `repo` | string | no | Git repository URL |
| `ciCd` | string | no | e.g. GitHub Actions, Vercel CI |

### Change Log

Tracks deployments, hotfixes, rollbacks:

| Field | Type | Notes |
|-------|------|-------|
| `id` | number | Auto-incremented |
| `date` | string | ISO date |
| `appName` | string | Which app changed |
| `changeType` | string | Deployment, Hotfix, Rollback, Initial Deploy, Config Change |
| `fromVersion` | string | Previous version |
| `toVersion` | string | New version |
| `environment` | string | Where deployed |
| `changedBy` | string | Who made the change |
| `approvedBy` | string | Who approved |
| `description` | string | What changed and why |
| `rollback` | boolean | Was this a rollback? |

## How to Add New Data Fields

When new data needs to be tracked (e.g. `uptime`, `costPerMonth`, `slackChannel`):

1. **Add column to DB**: `ALTER TABLE apps ADD COLUMN new_field VARCHAR(255) DEFAULT '';`
2. **Update `api/apps.js`**: Add the field to INSERT and UPDATE SQL queries
3. **Update `mapApp()`** in `index.html`: Map the snake_case DB column to camelCase
4. **Add a form input** in the `#appModal` form grid
5. **Add a table column** header in `<thead>` and cell in `renderRegistry()`
6. **Add to the save handler** in the `appForm` submit listener
7. **Add to the edit handler** in `editApp()` function

## How to Deploy

### Prerequisites
1. **Neon account**: Sign up at neon.tech (free tier)
2. **Vercel account**: Sign up at vercel.com (free tier)
3. **Vercel CLI**: `npm i -g vercel`

### Step 1: Set up Neon Database
1. Go to neon.tech → Create a project
2. Copy your connection string (looks like `postgresql://user:pass@ep-xxx.region.aws.neon.tech/neondb?sslmode=require`)
3. Go to SQL Editor in Neon Console
4. Paste the entire contents of `schema.sql` and run it — this creates tables + seeds your data

### Step 2: Deploy to Vercel
```bash
cd /Users/priyankrajput/Ornate/app_tracker
npm install
vercel          # follow prompts, link to your Vercel account
```
When prompted, add the environment variable:
- Name: `DATABASE_URL`
- Value: your Neon connection string from Step 1

Or add it via Vercel dashboard: Project Settings → Environment Variables.

Then deploy:
```bash
vercel --prod
```

### Step 3: Share the URL
Vercel gives you a URL like `https://your-project.vercel.app`. Share this with your team — everyone can add/edit/delete data and it's shared in real-time.

## Storage

- All data lives in **Neon PostgreSQL** — shared across all users
- Export JSON/CSV buttons create downloadable backups
- To reset data: re-run `schema.sql` in Neon SQL Editor

## Team Members

Current app owners in the system:
- **Priyank Rajput** — Bess App, Marketing Data Store, Inverter App, Compliance Portal
- **Tarun** — Marketing Unityess Website, Inverter App
- **Anushtha** — BESS Sizing, Procurement Portal, Kusum Sales Intel, Strategy Portal
- **Kedar** — Proposal Portal, Document Fetcher, PriceList

## Conventions

- Status values: `Live`, `Testing`, `In Progress`, `Planning`, `Degraded`
- Environment values: `Production`, `Development`, `Staging`, `Planning`
- Dates: ISO format `YYYY-MM-DD`
- URLs: full https:// URLs for web apps, "apk file" for mobile apps without web URLs
