import { Injectable } from "@nestjs/common";

@Injectable()
export class AnalyticsService {
  getOverview() {
    return {
      occupancyRate: 0,
      bookingsToday: 0,
      revenueMonthToDate: 0,
      openHousekeepingTasks: 0
    };
  }
}
