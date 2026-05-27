# Automated Container Build Pipeline

A minimal Node.js/Express API wired up to a fully automated Docker build-and-publish pipeline using GitHub Actions.

Every push to `main` triggers a CI job that builds a production Docker image and pushes it to Docker Hub — tagged with both `latest` and the exact commit SHA.

---

## Project Structure

```
.
├── server.js                        # Express API (root + /ping)
├── package.json
├── Dockerfile                       # Production-ready, non-root image
└── .github/
    └── workflows/
        └── docker-publish.yml       # CI/CD pipeline definition
```

---

## Running Locally

```bash
# Install dependencies
npm install

# Start the dev server (uses nodemon for hot-reload)
npm run dev
```

Hit `http://localhost:3000/` and you should get back:

```json
{
  "status": "success",
  "message": "API is running optimally",
  "timestamp": "2026-05-27T09:12:00.000Z"
}
```

Health check is at `http://localhost:3000/ping`.

---

## Running via Docker

```bash
# Build the image locally
docker build -t container-pipeline-api .

# Run it (maps container port 3000 → host port 3000)
docker run -p 3000:3000 container-pipeline-api
```

---

## GitHub Actions — Required Secrets

The workflow in `.github/workflows/docker-publish.yml` reads credentials from **GitHub repository secrets**, so you never have to put your Docker Hub password anywhere near the codebase.

### How to add them

1. Go to your GitHub repository → **Settings** → **Secrets and variables** → **Actions**
2. Click **New repository secret** and add the following two secrets:

| Secret name | Value |
|---|---|
| `DOCKER_USERNAME` | Your Docker Hub username (e.g. `ramkaranpatel4661`) |
| `DOCKER_PASSWORD` | A Docker Hub **Access Token** — *not* your account password. Generate one at [hub.docker.com → Account Settings → Security](https://hub.docker.com/settings/security). Using an access token means you can revoke CI access without changing your login password. |

> **Heads-up:** Once both secrets are set, push anything to `main` and watch the **Actions** tab — the pipeline should kick off within a few seconds.

---

## What the pipeline does, step by step

1. **Check out repo** — the runner clones your code.
2. **Authenticate with Docker Hub** — uses your secrets to log in securely.
3. **Set up Docker Buildx** — enables multi-platform builds and registry-based layer caching.
4. **Build & push** — builds the image from your `Dockerfile` and pushes two tags:
   - `yourusername/container-pipeline-api:latest` — always points to the newest build.
   - `yourusername/container-pipeline-api:<commit-sha>` — lets you roll back to any previous build instantly.
