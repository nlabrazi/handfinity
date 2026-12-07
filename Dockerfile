# syntax=docker/dockerfile:1
ARG NODE_IMAGE=node:26-bookworm-slim

# Base : dépendances du monorepo
FROM ${NODE_IMAGE} AS base
WORKDIR /app

COPY package*.json .npmrc ./
COPY apps/playground/package.json ./apps/playground/
COPY apps/hub/package.json ./apps/hub/
COPY apps/desktop/package.json ./apps/desktop/
COPY packages/engine/package.json ./packages/engine/
COPY packages/vision/package.json ./packages/vision/

RUN --mount=type=secret,id=npmrc,target=/root/.npmrc,required=true npm ci

COPY . .

# Développement : Vite + hot-reload
FROM base AS dev
ENV NODE_ENV=development

RUN mkdir -p /app/node_modules/.vite /app/node_modules/.cache \
    && chown node:node /app /app/node_modules /app/node_modules/.vite /app/node_modules/.cache
USER node

EXPOSE 3000 3002

# Build : sélection du sous-projet
FROM base AS build
ARG APP=hub

RUN npm run build -w "$APP"

# Production : fichiers statiques
FROM nginx:stable-alpine AS prod
ARG APP=hub

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/apps/${APP}/dist /usr/share/nginx/html

EXPOSE 80
