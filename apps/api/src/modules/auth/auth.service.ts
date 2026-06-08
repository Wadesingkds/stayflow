import { Injectable } from "@nestjs/common";
import { ConfigService } from "@nestjs/config";
import { JwtService } from "@nestjs/jwt";

import { LoginDto } from "./dto/login.dto";
import { RefreshTokenDto } from "./dto/refresh-token.dto";

@Injectable()
export class AuthService {
  constructor(
    private readonly jwtService: JwtService,
    private readonly configService: ConfigService
  ) {}

  async login(dto: LoginDto) {
    const payload = {
      sub: "replace-with-user-id",
      email: dto.email,
      tenantId: "replace-with-tenant-id"
    };

    return this.createTokenPair(payload);
  }

  async refresh(_dto: RefreshTokenDto) {
    const payload = {
      sub: "replace-with-user-id",
      tenantId: "replace-with-tenant-id"
    };

    return this.createTokenPair(payload);
  }

  private async createTokenPair(payload: Record<string, string>) {
    const [accessToken, refreshToken] = await Promise.all([
      this.jwtService.signAsync(payload, {
        secret: this.configService.get<string>("app.jwt.accessSecret"),
        expiresIn: this.configService.get<string>("app.jwt.accessExpiresIn")
      }),
      this.jwtService.signAsync(payload, {
        secret: this.configService.get<string>("app.jwt.refreshSecret"),
        expiresIn: this.configService.get<string>("app.jwt.refreshExpiresIn")
      })
    ]);

    return {
      accessToken,
      refreshToken
    };
  }
}
