#!/usr/bin/env bash
set -e

echo "==> Enabling pnpm via corepack..."
corepack enable
corepack prepare pnpm@latest --activate

echo "==> Installing dependencies..."
pnpm install --frozen-lockfile

echo "==> Building shared libraries..."
pnpm run typecheck:libs

echo "==> Building frontend..."
BASE_PATH=/ pnpm --filter @workspace/game-auth run build

echo "==> Copying frontend build to API server public dir..."
mkdir -p artifacts/api-server/public
cp -r artifacts/game-auth/dist/public/. artifacts/api-server/public/

echo "==> Building API server..."
pnpm --filter @workspace/api-server run build

echo "==> Build complete!"
