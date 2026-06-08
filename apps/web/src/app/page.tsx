import { APP_NAME } from "@stayflow/shared";
import { Button } from "@stayflow/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@stayflow/ui/card";
import { Building2, CalendarDays, LineChart, UsersRound } from "lucide-react";

const modules = [
  {
    title: "Properties",
    description: "Manage hotels, homestays, villas, and room inventory.",
    icon: Building2
  },
  {
    title: "Bookings",
    description: "Track reservations, check-ins, check-outs, and cancellations.",
    icon: CalendarDays
  },
  {
    title: "Guests",
    description: "Keep guest profiles, contacts, and stay history organized.",
    icon: UsersRound
  },
  {
    title: "Analytics",
    description: "Monitor occupancy, revenue, and operational performance.",
    icon: LineChart
  }
];

export default function HomePage() {
  return (
    <main className="min-h-screen bg-slate-50">
      <section className="border-b border-slate-200 bg-white">
        <div className="mx-auto flex max-w-7xl flex-col gap-8 px-6 py-10 md:flex-row md:items-center md:justify-between">
          <div className="max-w-3xl">
            <p className="text-sm font-semibold uppercase tracking-normal text-cyan-700">Hotel & Homestay SaaS</p>
            <h1 className="mt-3 text-4xl font-semibold tracking-normal text-slate-950 md:text-5xl">{APP_NAME}</h1>
            <p className="mt-4 text-lg leading-8 text-slate-600">
              A clean multi-tenant foundation for property operations, reservations, guests, housekeeping,
              invoicing, and analytics.
            </p>
          </div>
          <Button size="lg">Open workspace</Button>
        </div>
      </section>

      <section className="mx-auto grid max-w-7xl gap-4 px-6 py-8 md:grid-cols-2 xl:grid-cols-4">
        {modules.map((module) => {
          const Icon = module.icon;

          return (
            <Card key={module.title}>
              <CardHeader>
                <div className="mb-3 flex size-10 items-center justify-center rounded-md bg-cyan-50 text-cyan-700">
                  <Icon className="size-5" aria-hidden="true" />
                </div>
                <CardTitle className="text-lg">{module.title}</CardTitle>
                <CardDescription>{module.description}</CardDescription>
              </CardHeader>
              <CardContent>
                <div className="h-2 rounded-full bg-slate-100">
                  <div className="h-2 w-2/3 rounded-full bg-cyan-600" />
                </div>
              </CardContent>
            </Card>
          );
        })}
      </section>
    </main>
  );
}
