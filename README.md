# Redis Railway Template

[![Railway](https://img.shields.io/badge/Deploy%20on-Railway-0B0D0E?logo=railway&logoColor=white)](https://railway.app)

A minimal Redis template for Railway using Docker.

## What You Get
- Redis 7.4 (Alpine)
- AOF persistence enabled (`appendonly yes`)
- Password authentication required (set `REDIS_PASSWORD`)
- Default Redis port exposed (6379)

## Deploy on Railway
1. Create a new Railway project.
2. Choose **Deploy from GitHub repo** and select this repo.
3. Railway will detect the `Dockerfile` and build automatically.

## Usage
- Connect to Redis using Railway-provided host/port credentials.
- Default port: `6379`.
- Set a strong password in Railway variables: `REDIS_PASSWORD`.

## Enable TCP Proxy (Public Access)
Railway does not auto-enable public TCP endpoints for templates. To get a public Redis endpoint:

1. Go to your Redis service in Railway.
2. Open **Settings** → **Networking**.
3. Under **TCP Proxy**, add port `6379`.
4. Railway will generate a public endpoint like `*.proxy.rlwy.net:<port>`.

Use that host and port in your Redis client (enable TLS if required).

## Notes
- Data persistence depends on Railway volume settings. If you want durable storage, attach a volume in Railway and set a Redis `--dir` path accordingly.

