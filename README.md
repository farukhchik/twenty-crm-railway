# Twenty CRM — Production (Railway Template)

Deploy **[Twenty](https://twenty.com)**, the open-source **Salesforce / HubSpot
alternative**, on Railway in one click. Full production setup: **server + background
worker + PostgreSQL + Redis**, with HTTPS and persistent storage.

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/new/template)

> Replace the button URL with your published template URL after publishing.

---

## ✨ What you get

- **Twenty server** (the CRM app + API)
- **Background worker** for async jobs, emails, and automations
- **PostgreSQL** for all CRM data
- **Redis** for the job queue and caching
- **HTTPS** via Railway's domain, health checks, auto-restart

This is a **real production architecture** — most other Twenty templates ship only
a single container with no worker or Redis. With a separate worker + Redis, async
jobs and automations actually run reliably.

## 🏗 Architecture (4 services)

```
┌────────────┐     ┌────────────┐
│   server   │     │   worker   │   ← same image, different start command
│ (CRM + API)│     │ (jobs)     │
└─────┬──────┘     └─────┬──────┘
      │                  │
   ┌──┴───────┐    ┌─────┴────┐
   │ Postgres │    │  Redis   │
   └──────────┘    └──────────┘
```

## 🚀 Setup

1. Click **Deploy**. Railway provisions Postgres + Redis + server + worker.
2. The **server** runs migrations on first boot.
3. Open the generated domain → create your first workspace/admin user.

### Worker service settings
The worker uses the **same repo/image** as the server, with:
- **Start command:** `yarn worker:prod`
- **Variables:** `DISABLE_DB_MIGRATIONS=true`, `DISABLE_CRON_JOBS_REGISTRATION=true`
- Plus all SHARED variables (`PG_DATABASE_URL`, `REDIS_URL`, `APP_SECRET`, `SERVER_URL`, `STORAGE_TYPE`).

## ⚙️ Key variables

| Variable | Purpose |
|---|---|
| `APP_SECRET` | Encrypts stored secrets. **Generate once, never change.** |
| `SERVER_URL` | Public URL of the server (`https://<domain>`) |
| `PG_DATABASE_URL` | Postgres connection |
| `REDIS_URL` | Redis connection |
| `NODE_PORT` | Server port (set to Railway `${{PORT}}`) |

Full list: [`.env.example`](./.env.example).

## 📦 File storage

`STORAGE_TYPE=local` works out of the box. For scale, set `STORAGE_TYPE=s3` and the
`STORAGE_S3_*` variables (Railway has an S3-compatible bucket plugin, or use any S3).

## 🔧 Upgrading

Pin a version in the [`Dockerfile`](./Dockerfile) (`FROM twentycrm/twenty:vX.Y.Z`),
commit, and Railway redeploys. Check tags on
[Docker Hub](https://hub.docker.com/r/twentycrm/twenty/tags).

## 📝 License

Twenty is AGPL-3.0. This template config is MIT.
