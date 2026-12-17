FROM node:24-trixie-slim AS base

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci

COPY . .

RUN npm run build
RUN npm prune --omit=dev

FROM gcr.io/distroless/nodejs24-debian13:nonroot

COPY --from=base /app/package.json /app/package-lock.json ./
COPY --from=base /app/dist ./dist
COPY --from=base /app/node_modules ./node_modules

ENV NODE_PATH=/app/dist

CMD ["dist/app.js"]
