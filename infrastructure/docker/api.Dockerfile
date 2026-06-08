FROM node:20-alpine AS development

WORKDIR /app

RUN corepack enable

COPY package.json pnpm-workspace.yaml turbo.json ./
COPY apps/api/package.json apps/api/package.json
COPY packages/shared/package.json packages/shared/package.json
COPY packages/types/package.json packages/types/package.json

RUN pnpm install --frozen-lockfile=false

COPY . .

EXPOSE 3001

CMD ["pnpm", "--filter", "@stayflow/api", "start:dev"]
