import { Module } from "@nestjs/common";
import { ConfigModule } from "@nestjs/config";

import appConfig from "./config/app.config";
import databaseConfig from "./config/database.config";
import redisConfig from "./config/redis.config";
import { PrismaModule } from "./database/prisma.module";
import { AnalyticsModule } from "./modules/analytics/analytics.module";
import { AuthModule } from "./modules/auth/auth.module";
import { BookingsModule } from "./modules/bookings/bookings.module";
import { GuestsModule } from "./modules/guests/guests.module";
import { HousekeepingModule } from "./modules/housekeeping/housekeeping.module";
import { InvoicesModule } from "./modules/invoices/invoices.module";
import { PropertiesModule } from "./modules/properties/properties.module";
import { RoomsModule } from "./modules/rooms/rooms.module";
import { TenantsModule } from "./modules/tenants/tenants.module";
import { UsersModule } from "./modules/users/users.module";

function validateEnvironment(config: Record<string, unknown>) {
  const requiredKeys = ["DATABASE_URL", "SUPER_ADMIN_EMAIL", "SUPER_ADMIN_PASSWORD"];
  const missingKeys = requiredKeys.filter((key) => !config[key]);

  if (missingKeys.length > 0) {
    throw new Error(
      `Missing required environment variable(s): ${missingKeys.join(
        ", "
      )}. Create apps/api/.env from apps/api/.env.example before starting the API.`
    );
  }

  if (String(config.SUPER_ADMIN_PASSWORD).length < 8) {
    throw new Error("SUPER_ADMIN_PASSWORD must be at least 8 characters long.");
  }

  return config;
}

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
      envFilePath: ["apps/api/.env.local", "apps/api/.env", ".env.local", ".env"],
      load: [appConfig, databaseConfig, redisConfig],
      validate: validateEnvironment
    }),
    PrismaModule,
    AuthModule,
    UsersModule,
    TenantsModule,
    PropertiesModule,
    RoomsModule,
    BookingsModule,
    GuestsModule,
    HousekeepingModule,
    InvoicesModule,
    AnalyticsModule
  ]
})
export class AppModule {}
