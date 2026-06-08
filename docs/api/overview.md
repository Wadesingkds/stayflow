# API Overview

The NestJS API uses the global prefix `api/v1`.

Swagger UI is available at `GET /api/v1/docs` when `SWAGGER_ENABLED=true`.

Initial route groups:

- `POST /api/v1/auth/login`
- `POST /api/v1/auth/refresh`
- `GET /api/v1/users`
- `GET /api/v1/tenants`
- `GET /api/v1/properties`
- `GET /api/v1/rooms`
- `GET /api/v1/bookings`
- `GET /api/v1/guests`
- `GET /api/v1/housekeeping`
- `GET /api/v1/invoices`
- `GET /api/v1/analytics/overview`

Business logic is intentionally stubbed so modules can be expanded without changing the base project structure.
