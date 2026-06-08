# StayFlow

StayFlow is a multi-tenant Hotel & Homestay Management SaaS built as a TypeScript monorepo. The base project is structured for separate customer-facing web, admin dashboard, and backend API applications with shared packages for UI, types, and utilities.

## Tech Stack

- Monorepo: Turborepo, pnpm workspace
- Web: Next.js, TypeScript, TailwindCSS
- Admin: Next.js, TypeScript, TailwindCSS
- API: NestJS, TypeScript
- Database: PostgreSQL
- ORM: Prisma
- Cache: Redis
- Auth foundation: JWT access token and refresh token
- Validation: class-validator, class-transformer
- DevOps: Docker Compose, GitHub Actions

## Structure

```txt
stayflow/
├── apps/
│   ├── web/
│   ├── admin/
│   └── api/
├── packages/
│   ├── ui/
│   ├── shared/
│   └── types/
├── docs/
├── infrastructure/
├── docker-compose.yml
├── turbo.json
├── pnpm-workspace.yaml
└── package.json
```

## Local Development

Prerequisites:

- Node.js 20+
- pnpm 9+
- Docker Desktop, if running PostgreSQL and Redis locally with Docker

Install dependencies:

```bash
pnpm install
```

Copy environment examples:

```bash
cp apps/api/.env.example apps/api/.env
cp apps/web/.env.example apps/web/.env.local
cp apps/admin/.env.example apps/admin/.env.local
```

Start database services:

```bash
docker compose up -d postgres redis
```

Generate Prisma client and run migrations:

```bash
pnpm db:generate
pnpm db:migrate
pnpm db:studio
```

On first API startup, StayFlow creates the initial super admin from `apps/api/.env` if it does not already exist:

- `SYSTEM_TENANT_NAME`
- `SYSTEM_TENANT_SLUG`
- `SUPER_ADMIN_EMAIL`
- `SUPER_ADMIN_PASSWORD`
- `SUPER_ADMIN_FULL_NAME`

Run all applications:

```bash
pnpm dev
```
```bash run single app
pnpm --filter @stayflow/api start:dev
pnpm --filter @stayflow/web dev
pnpm --filter @stayflow/admin dev
```

Default ports:

- Web: http://localhost:3000
- API: http://localhost:3001/api/v1
- API Docs: http://localhost:3001/api/v1/docs
- Admin: http://localhost:3002

## Main Modules

- Auth: login, refresh token, JWT guard foundation
- Users: SaaS users scoped by tenant
- Tenants: tenant ownership and isolation root
- Properties: hotels, homestays, villas, apartments
- Rooms: inventory and room status
- Bookings: reservations and stay lifecycle
- Guests: guest profiles and contact data
- Housekeeping: operational room tasks
- Invoices: billing records
- Analytics: dashboard metrics foundation

## Docker Usage

Run the full stack:

```bash
docker compose up --build
```

Stop services:

```bash
docker compose down
```

Remove local service data:

```bash
docker compose down -v
```

## Scripts

- `pnpm dev`: run all apps in development mode
- `pnpm build`: build all workspaces through Turborepo
- `pnpm lint`: run workspace checks
- `pnpm typecheck`: run TypeScript checks
- `pnpm db:generate`: generate Prisma client
- `pnpm db:migrate`: run Prisma development migrations
- `pnpm db:studio`: open Prisma Studio
