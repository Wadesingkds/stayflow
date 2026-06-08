import { ValidationPipe } from "@nestjs/common";
import { ConfigService } from "@nestjs/config";
import { NestFactory } from "@nestjs/core";
import { DocumentBuilder, SwaggerModule } from "@nestjs/swagger";

import { AppModule } from "./app.module";
import { AllExceptionsFilter } from "./common/filters/all-exceptions.filter";
import { TransformInterceptor } from "./common/interceptors/transform.interceptor";

function setupSwagger(app: Awaited<ReturnType<typeof NestFactory.create>>, configService: ConfigService) {
  const enabled = configService.get<boolean>("app.swagger.enabled", true);

  if (!enabled) {
    return;
  }

  const swaggerPath = configService.get<string>("app.swagger.path", "docs");
  const documentConfig = new DocumentBuilder()
    .setTitle("StayFlow API")
    .setDescription("API documentation for StayFlow Multi-Tenant Hotel & Homestay Management SaaS.")
    .setVersion("0.1.0")
    .addBearerAuth(
      {
        type: "http",
        scheme: "bearer",
        bearerFormat: "JWT",
        name: "Authorization",
        in: "header"
      },
      "access-token"
    )
    .build();

  const document = SwaggerModule.createDocument(app, documentConfig);

  SwaggerModule.setup(swaggerPath, app, document, {
    useGlobalPrefix: true,
    swaggerOptions: {
      persistAuthorization: true
    }
  });
}

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  const configService = app.get(ConfigService);

  app.enableCors({
    origin: true,
    credentials: true
  });

  app.setGlobalPrefix(configService.get<string>("app.apiPrefix", "api/v1"));
  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true,
      forbidNonWhitelisted: true,
      transform: true
    })
  );
  app.useGlobalFilters(new AllExceptionsFilter());
  app.useGlobalInterceptors(new TransformInterceptor());
  setupSwagger(app, configService);

  const port = configService.get<number>("app.port", 3001);
  await app.listen(port);
}

void bootstrap();
