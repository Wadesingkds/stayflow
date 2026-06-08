import { Controller, Get } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";

import { GuestsService } from "./guests.service";

@ApiTags("Guests")
@Controller("guests")
export class GuestsController {
  constructor(private readonly guestsService: GuestsService) {}

  @Get()
  findAll() {
    return this.guestsService.findAll();
  }
}
