export type ID = string;

export type ISODateString = string;

export type DecimalValue = number;

export type Role = "SUPER_ADMIN" | "OWNER" | "MANAGER" | "RECEPTIONIST" | "HOUSEKEEPING";

export type Plan = "FREE" | "BASIC" | "PRO" | "ENTERPRISE";

export type TenantStatus = "ACTIVE" | "SUSPENDED" | "CANCELLED";

export type UserStatus = "ACTIVE" | "INACTIVE" | "BANNED";

export type HotelType = "HOTEL" | "HOMESTAY" | "APARTMENT" | "VILLA" | "RESORT";

export type HotelStatus = "ACTIVE" | "INACTIVE" | "MAINTENANCE";

export type RoomStatus = "AVAILABLE" | "OCCUPIED" | "DIRTY" | "CLEANING" | "MAINTENANCE" | "OUT_OF_SERVICE";

export type BookingStatus = "PENDING" | "CONFIRMED" | "CHECKED_IN" | "CHECKED_OUT" | "CANCELLED" | "NO_SHOW";

export type BookingSource = "DIRECT" | "PHONE" | "FACEBOOK" | "BOOKING_COM" | "AIRBNB" | "AGODA" | "WALK_IN";

export type InvoiceStatus = "UNPAID" | "PARTIAL" | "PAID" | "REFUNDED" | "CANCELLED";

export type PaymentMethod = "CASH" | "BANK_TRANSFER" | "CREDIT_CARD" | "VNPAY" | "MOMO" | "STRIPE";

export type PaymentStatus = "PENDING" | "SUCCESS" | "FAILED" | "REFUNDED";

export type ServiceStatus = "ACTIVE" | "INACTIVE";

export type HousekeepingStatus = "DIRTY" | "ASSIGNED" | "CLEANING" | "READY" | "MAINTENANCE";

export type Priority = "LOW" | "MEDIUM" | "HIGH" | "URGENT";

export type ExpenseCategory =
  | "ROOM_REVENUE"
  | "SERVICE_REVENUE"
  | "SALARY"
  | "ELECTRICITY"
  | "WATER"
  | "MAINTENANCE"
  | "MARKETING"
  | "OTHER";

export type TransactionType = "INCOME" | "EXPENSE";

export interface Tenant {
  id: ID;
  name: string;
  slug: string;
  plan: Plan;
  status: TenantStatus;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface User {
  id: ID;
  tenantId?: ID | null;
  fullName: string;
  email: string;
  phone?: string | null;
  avatar?: string | null;
  role: Role;
  status: UserStatus;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Hotel {
  id: ID;
  tenantId: ID;
  name: string;
  type: HotelType;
  address?: string | null;
  city?: string | null;
  phone?: string | null;
  email?: string | null;
  checkInTime?: string | null;
  checkOutTime?: string | null;
  status: HotelStatus;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface RoomType {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  name: string;
  description?: string | null;
  basePrice: DecimalValue;
  capacity: number;
  bedType?: string | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Room {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  roomTypeId: ID;
  roomNumber: string;
  floor?: string | null;
  status: RoomStatus;
  priceOverride?: DecimalValue | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Guest {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  fullName: string;
  phone?: string | null;
  email?: string | null;
  identityNumber?: string | null;
  nationality?: string | null;
  address?: string | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Booking {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  guestId: ID;
  roomId: ID;
  createdById?: ID | null;
  bookingCode: string;
  checkInDate: ISODateString;
  checkOutDate: ISODateString;
  adults: number;
  children: number;
  status: BookingStatus;
  source: BookingSource;
  note?: string | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Invoice {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  bookingId: ID;
  invoiceCode: string;
  roomCharge: DecimalValue;
  serviceCharge: DecimalValue;
  discount: DecimalValue;
  tax: DecimalValue;
  totalAmount: DecimalValue;
  paidAmount: DecimalValue;
  status: InvoiceStatus;
  issuedAt?: ISODateString | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Payment {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  invoiceId: ID;
  amount: DecimalValue;
  method: PaymentMethod;
  status: PaymentStatus;
  paidAt?: ISODateString | null;
  createdAt: ISODateString;
}

export interface Service {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  name: string;
  price: DecimalValue;
  unit?: string | null;
  status: ServiceStatus;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface BookingService {
  id: ID;
  tenantId: ID;
  bookingId: ID;
  serviceId: ID;
  quantity: number;
  price: DecimalValue;
  total: DecimalValue;
}

export interface HousekeepingTask {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  roomId: ID;
  assignedToId?: ID | null;
  status: HousekeepingStatus;
  priority: Priority;
  note?: string | null;
  startedAt?: ISODateString | null;
  completedAt?: ISODateString | null;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface Expense {
  id: ID;
  tenantId: ID;
  hotelId: ID;
  createdById?: ID | null;
  title: string;
  amount: DecimalValue;
  category: ExpenseCategory;
  type: TransactionType;
  note?: string | null;
  expenseDate: ISODateString;
  createdAt: ISODateString;
  updatedAt: ISODateString;
}

export interface ActivityLog {
  id: ID;
  tenantId?: ID | null;
  userId?: ID | null;
  action: string;
  entityType: string;
  entityId?: ID | null;
  metadata?: Record<string, unknown> | null;
  createdAt: ISODateString;
}
