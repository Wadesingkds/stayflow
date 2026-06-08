# Architecture Overview

StayFlow is organized as a pnpm workspace powered by Turborepo.

- `apps/web`: customer-facing Next.js application
- `apps/admin`: internal/admin Next.js dashboard
- `apps/api`: NestJS REST API
- `packages/ui`: shared Shadcn-style UI components
- `packages/types`: shared TypeScript domain contracts
- `packages/shared`: shared constants and helpers

The API follows module-based architecture. Each domain module owns its controller, service, DTOs, and future persistence logic.
