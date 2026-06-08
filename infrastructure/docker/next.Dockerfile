FROM node:20-alpine AS development

ARG APP_NAME=web

WORKDIR /app

RUN corepack enable

COPY package.json pnpm-workspace.yaml turbo.json ./
COPY apps/web/package.json apps/web/package.json
COPY apps/admin/package.json apps/admin/package.json
COPY packages/ui/package.json packages/ui/package.json
COPY packages/shared/package.json packages/shared/package.json
COPY packages/types/package.json packages/types/package.json

RUN pnpm install --frozen-lockfile=false

COPY . .

EXPOSE 3000 3002

CMD ["sh", "-c", "pnpm --filter @stayflow/${APP_NAME} dev"]
