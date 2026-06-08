import { Controller, Get } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";

import { RoomsService } from "./rooms.service";

@ApiTags("Rooms")
@Controller("rooms")
export class RoomsController {
  constructor(private readonly roomsService: RoomsService) {}

  @Get()
  findAll() {
    return this.roomsService.findAll();
  }
}
