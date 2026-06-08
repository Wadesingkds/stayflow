import { Controller, Get } from "@nestjs/common";
import { ApiTags } from "@nestjs/swagger";

import { InvoicesService } from "./invoices.service";

@ApiTags("Invoices")
@Controller("invoices")
export class InvoicesController {
  constructor(private readonly invoicesService: InvoicesService) {}

  @Get()
  findAll() {
    return this.invoicesService.findAll();
  }
}
