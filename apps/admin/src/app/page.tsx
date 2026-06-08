import { Button } from "@stayflow/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@stayflow/ui/card";
import { BedDouble, ClipboardCheck, ReceiptText, ShieldCheck } from "lucide-react";

const metrics = [
  { label: "Occupancy", value: "72%", delta: "+8.4%" },
  { label: "Today arrivals", value: "18", delta: "+3" },
  { label: "Open tasks", value: "11", delta: "-5" },
  { label: "Revenue", value: "$24.8k", delta: "+12.1%" }
];

const operations = [
  { title: "Room status", description: "Availability, maintenance, and cleaning queues.", icon: BedDouble },
  { title: "Housekeeping", description: "Assign and track room preparation tasks.", icon: ClipboardCheck },
  { title: "Invoices", description: "Draft, issue, and reconcile guest invoices.", icon: ReceiptText },
  { title: "Access control", description: "Tenant-scoped staff and admin permissions.", icon: ShieldCheck }
];

export default function AdminPage() {
  return (
    <main className="min-h-screen bg-slate-50">
      <header className="border-b border-slate-200 bg-white">
        <div className="mx-auto flex max-w-7xl items-center justify-between px-6 py-5">
          <div>
            <p className="text-sm font-medium text-emerald-700">StayFlow Admin</p>
            <h1 className="mt-1 text-2xl font-semibold tracking-normal text-slate-950">Operations Dashboard</h1>
          </div>
          <Button variant="outline">New booking</Button>
        </div>
      </header>

      <section className="mx-auto grid max-w-7xl gap-4 px-6 py-6 md:grid-cols-4">
        {metrics.map((metric) => (
          <Card key={metric.label}>
            <CardHeader className="pb-2">
              <CardDescription>{metric.label}</CardDescription>
              <CardTitle className="text-3xl">{metric.value}</CardTitle>
            </CardHeader>
            <CardContent>
              <span className="text-sm font-medium text-emerald-700">{metric.delta}</span>
            </CardContent>
          </Card>
        ))}
      </section>

      <section className="mx-auto grid max-w-7xl gap-4 px-6 pb-8 md:grid-cols-2">
        {operations.map((operation) => {
          const Icon = operation.icon;

          return (
            <Card key={operation.title}>
              <CardHeader>
                <div className="mb-3 flex size-10 items-center justify-center rounded-md bg-emerald-50 text-emerald-700">
                  <Icon className="size-5" aria-hidden="true" />
                </div>
                <CardTitle className="text-lg">{operation.title}</CardTitle>
                <CardDescription>{operation.description}</CardDescription>
              </CardHeader>
            </Card>
          );
        })}
      </section>
    </main>
  );
}
