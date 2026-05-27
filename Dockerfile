# ── Base image ────────────────────────────────────────────────────────────────
# alpine keeps the final image lean (~50 MB vs ~900 MB for the full image).
# Pinning to a minor version avoids surprise breakage on automatic rebuilds.
FROM node:18-alpine

# ── Environment ───────────────────────────────────────────────────────────────
# Telling npm we're in production skips devDependencies and enables a bunch of
# small runtime optimisations inside Node itself (no stack traces in errors, etc.)
ENV NODE_ENV=production

# ── Working directory ─────────────────────────────────────────────────────────
WORKDIR /app

# ── Dependencies ──────────────────────────────────────────────────────────────
# Copy the manifests FIRST, before copying source code.
# Docker caches each layer; as long as package*.json doesn't change, this
# expensive install step will be pulled straight from cache on the next build.
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# ── Application source ────────────────────────────────────────────────────────
# Now copy everything else. This layer will rebuild on every code change,
# but that's fine – the dependency layer above will still be cached.
COPY . .

# ── Security: don't run as root ───────────────────────────────────────────────
# The 'node' user already exists in the official image; we just switch to it.
# Running as non-root means a compromised process can't write to /etc, install
# packages, or do other things a normal app has no business doing.
USER node

# ── Network ───────────────────────────────────────────────────────────────────
EXPOSE 3000

# ── Start ─────────────────────────────────────────────────────────────────────
CMD ["node", "server.js"]
