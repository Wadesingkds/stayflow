import { registerAs } from "@nestjs/config";

export default registerAs("app", () => ({
  env: process.env.NODE_ENV ?? "development",
  port: Number(process.env.PORT ?? 3001),
  apiPrefix: process.env.API_PREFIX ?? "api/v1",
  swagger: {
    enabled: process.env.SWAGGER_ENABLED !== "false",
    path: process.env.SWAGGER_PATH ?? "docs"
  },
  jwt: {
    accessSecret: process.env.JWT_ACCESS_SECRET ?? "change-me-access",
    accessExpiresIn: process.env.JWT_ACCESS_EXPIRES_IN ?? "15m",
    refreshSecret: process.env.JWT_REFRESH_SECRET ?? "change-me-refresh",
    refreshExpiresIn: process.env.JWT_REFRESH_EXPIRES_IN ?? "7d"
  }
}));
