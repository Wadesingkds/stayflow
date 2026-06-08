import { Injectable, Logger, OnApplicationBootstrap } from "@nestjs/common";
import { ConfigService } from "@nestjs/config";

import { Role } from "../generated/prisma/enums";
import { hashPassword } from "../shared/utils/password.util";
import { PrismaService } from "./prisma.service";

@Injectable()
export class DatabaseSeedService implements OnApplicationBootstrap {
  private readonly logger = new Logger(DatabaseSeedService.name);

  constructor(
    private readonly prisma: PrismaService,
    private readonly configService: ConfigService
  ) {}

  async onApplicationBootstrap() {
    await this.ensureSuperAdmin();
  }

  private async ensureSuperAdmin() {
    const email = this.configService.getOrThrow<string>("SUPER_ADMIN_EMAIL").toLowerCase();
    const password = this.configService.getOrThrow<string>("SUPER_ADMIN_PASSWORD");
    const fullName = this.configService.get<string>("SUPER_ADMIN_FULL_NAME", "StayFlow Super Admin");
    const tenantName = this.configService.get<string>("SYSTEM_TENANT_NAME", "StayFlow");
    const tenantSlug = this.configService.get<string>("SYSTEM_TENANT_SLUG", "stayflow");

    const tenant = await this.prisma.tenant.upsert({
      where: {
        slug: tenantSlug
      },
      update: {},
      create: {
        name: tenantName,
        slug: tenantSlug
      }
    });

    const existingSuperAdmin = await this.prisma.user.findFirst({
      where: {
        tenantId: tenant.id,
        email
      }
    });

    if (existingSuperAdmin) {
      this.logger.log(`Super admin already exists: ${email}`);
      return;
    }

    await this.prisma.user.create({
      data: {
        tenantId: tenant.id,
        email,
        fullName,
        password: await hashPassword(password),
        role: Role.SUPER_ADMIN
      }
    });

    this.logger.log(`Created initial super admin: ${email}`);
  }
}
