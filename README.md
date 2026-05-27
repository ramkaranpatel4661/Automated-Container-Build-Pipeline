# 🐳 Automated Container Build Pipeline

[![Build & Publish Docker Image](https://github.com/ramkaranpatel4661/Automated-Container-Build-Pipeline/actions/workflows/docker-publish.yml/badge.svg)](https://github.com/ramkaranpatel4661/Automated-Container-Build-Pipeline/actions/workflows/docker-publish.yml)
![Node.js](https://img.shields.io/badge/Node.js-18--alpine-339933?logo=node.js&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containerized-2496ED?logo=docker&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)

> A minimal Node.js/Express REST API fully containerized with Docker and automatically built & published to Docker Hub via GitHub Actions — every single time code is pushed to `main`.

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [Running with Docker](#-running-with-docker)
- [CI/CD Pipeline](#-cicd-pipeline)
- [API Endpoints](#-api-endpoints)
- [Environment Variables](#-environment-variables)
- [GitHub Secrets Setup](#-github-secrets-setup)

---

## 🔍 Overview

This project demonstrates a complete DevOps workflow:

1. **App** — A lightweight Express API that returns a JSON status response
2. **Containerize** — Packaged into a production-ready Docker image using `node:18-alpine`
3. **Automate** — GitHub Actions automatically builds and pushes the image to Docker Hub on every push to `main`

---

## 🛠 Tech Stack

| Layer | Technology |
|---|---|
| Runtime | Node.js 18 (Alpine) |
| Framework | Express.js |
| Containerization | Docker |
| CI/CD | GitHub Actions |
| Registry | Docker Hub |

---

## 📁 Project Structure

```
Automated-Container-Build-Pipeline/
│
├── server.js                        # Express API entry point
├── package.json                     # Dependencies & scripts
├── package-lock.json                # Locked dependency tree (for npm ci)
├── Dockerfile                       # Production Docker image definition
├── .dockerignore                    # Files excluded from Docker build context
├── .env.example                     # Environment variable template
├── .gitignore                       # Files excluded from Git
│
└── .github/
    └── workflows/
        └── docker-publish.yml       # GitHub Actions CI/CD pipeline
```

---

## 🚀 Getting Started

### Prerequisites

- [Node.js 18+](https://nodejs.org/)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [Git](https://git-scm.com/)

### 1. Clone the repository

```bash
git clone https://github.com/ramkaranpatel4661/Automated-Container-Build-Pipeline.git
cd Automated-Container-Build-Pipeline
```

### 2. Set up environment variables

```bash
cp .env.example .env
# Edit .env with your values if needed
```

### 3. Install dependencies and run locally

```bash
npm install
npm run dev
```

The server will start at `http://localhost:3000`

---

## 🐳 Running with Docker

### Build the image locally

```bash
docker build -t container-pipeline-api .
```

### Run the container

```bash
docker run -p 3000:3000 container-pipeline-api
```

### Or pull directly from Docker Hub

```bash
docker pull ramkaran8839/container-pipeline-api:latest
docker run -p 3000:3000 ramkaran8839/container-pipeline-api:latest
```

---

## ⚙️ CI/CD Pipeline

Every push to `main` automatically triggers the following pipeline:

```
Push to main
     │
     ▼
┌─────────────────────────────┐
│   GitHub Actions Runner      │
│                              │
│  1. Checkout code            │
│  2. Login to Docker Hub      │
│  3. Setup Docker Buildx      │
│  4. Build Docker image       │
│  5. Push to Docker Hub       │
│     ├── :latest              │
│     └── :<commit-sha>        │
└─────────────────────────────┘
```

**Docker Hub Repository:** [ramkaran8839/container-pipeline-api](https://hub.docker.com/r/ramkaran8839/container-pipeline-api)

---

## 🌐 API Endpoints

| Method | Endpoint | Description | Response |
|---|---|---|---|
| `GET` | `/` | Main status check | `{ status, message, timestamp }` |
| `GET` | `/ping` | Lightweight health check | `{ pong: true }` |

### Example Response — `GET /`

```json
{
  "status": "success",
  "message": "API is running optimally",
  "timestamp": "2026-05-27T11:30:00.000Z"
}
```

---

## 🔐 Environment Variables

Copy `.env.example` to `.env` before running locally:

```bash
cp .env.example .env
```

| Variable | Default | Description |
|---|---|---|
| `PORT` | `3000` | Port the server listens on |
| `NODE_ENV` | `development` | Runtime environment |

> **Note:** Never commit your `.env` file. It is already listed in `.gitignore`.

---

## 🔑 GitHub Secrets Setup

To enable the CI/CD pipeline, add these two secrets to your GitHub repository:

**Settings → Secrets and variables → Actions → New repository secret**

| Secret Name | Value |
|---|---|
| `DOCKER_USERNAME` | Your Docker Hub username |
| `DOCKER_PASSWORD` | A Docker Hub **Access Token** (not your password) |

> Generate an Access Token at: **hub.docker.com → Account Settings → Security → New Access Token**

---

## 📄 License

This project is licensed under the **MIT License**.

---

<div align="center">
  Built with ❤️ by <a href="https://github.com/ramkaranpatel4661">Ramkaran Patel</a>
</div>
