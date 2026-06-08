# Database Schema

The initial Prisma schema models the core SaaS domains:

- Tenant
- User
- Property
- Room
- Guest
- Booking
- Invoice
- HousekeepingTask

Most business records are tenant-scoped to support multi-tenant isolation. Property, room, booking, invoice, and housekeeping records are connected through explicit foreign keys and indexed for common operational queries.
