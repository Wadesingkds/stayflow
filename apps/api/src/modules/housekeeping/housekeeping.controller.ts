import { Controller, Get } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";

import { HousekeepingService } from "./housekeeping.service";

@ApiTags("Housekeeping")
@Controller("housekeeping")
export class HousekeepingController {
  constructor(private readonly housekeepingService: HousekeepingService) {}

  @Get()
  findAll() {
    return this.housekeepingService.findAll();
  }
}
