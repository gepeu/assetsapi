# One image, four commands: the API (default), update-universe, update-data and migrate.
# The base image is pinned by digest so a rebuild can't pick up a different Node silently.
FROM node:26-slim@sha256:0266f6c9d930c7e62881a56f737231ea23fc02b0e96703da0784a09032f71389
ENV NODE_ENV=production
WORKDIR /app/backend
COPY backend/package.json backend/package-lock.json backend/.npmrc ./
RUN npm ci --omit=dev --ignore-scripts
COPY backend/src ./src
COPY backend/scripts ./scripts
COPY backend/db ./db
USER node
CMD ["node", "src/api/server.ts"]
