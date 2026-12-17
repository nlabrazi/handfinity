# syntax=docker/dockerfile:1
ARG NODE_IMAGE=node:26-bookworm-slim

# Base : dépendances du monorepo
FROM ${NODE_IMAGE} AS base
WORKDIR /app
RUN chown node:node /app

USER node

RUN mkdir -p apps/playground apps/hub apps/desktop packages/engine packages/vision

COPY --chown=node:node package*.json .npmrc ./
COPY --chown=node:node apps/playground/package.json ./apps/playground/
COPY --chown=node:node apps/hub/package.json ./apps/hub/
COPY --chown=node:node apps/desktop/package.json ./apps/desktop/
COPY --chown=node:node packages/engine/package.json ./packages/engine/
COPY --chown=node:node packages/vision/package.json ./packages/vision/

RUN --mount=type=secret,id=npmrc,target=/home/node/.npmrc,uid=1000,gid=1000,mode=0400,required=true npm ci

COPY --chown=node:node . .

# Développement : Vite + hot-reload
FROM base AS dev
ENV NODE_ENV=development
RUN mkdir -p /app/node_modules/.vite /app/node_modules/.cache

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
