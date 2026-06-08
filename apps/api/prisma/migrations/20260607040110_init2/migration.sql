/*
  Warnings:

  - The values [OPEN,IN_PROGRESS,DONE,CANCELLED] on the enum `HousekeepingStatus` will be removed. If these variants are still used in the database, this will fail.
  - The values [DRAFT,ISSUED,VOID] on the enum `InvoiceStatus` will be removed. If these variants are still used in the database, this will fail.
  - The values [ADMIN,STAFF] on the enum `UserRole` will be removed. If these variants are still used in the database, this will fail.
  - You are about to drop the column `checkIn` on the `bookings` table. All the data in the column will be lost.
  - You are about to drop the column `checkOut` on the `bookings` table. All the data in the column will be lost.
  - You are about to drop the column `notes` on the `bookings` table. All the data in the column will be lost.
  - You are about to drop the column `propertyId` on the `bookings` table. All the data in the column will be lost.
  - You are about to drop the column `totalAmount` on the `bookings` table. All the data in the column will be lost.
  - You are about to drop the column `documentNumber` on the `guests` table. All the data in the column will be lost.
  - You are about to drop the column `description` on the `housekeeping_tasks` table. All the data in the column will be lost.
  - You are about to drop the column `dueAt` on the `housekeeping_tasks` table. All the data in the column will be lost.
  - You are about to drop the column `propertyId` on the `housekeeping_tasks` table. All the data in the column will be lost.
  - You are about to drop the column `title` on the `housekeeping_tasks` table. All the data in the column will be lost.
  - You are about to drop the column `amount` on the `invoices` table. All the data in the column will be lost.
  - You are about to drop the column `guestId` on the `invoices` table. All the data in the column will be lost.
  - You are about to drop the column `invoiceNumber` on the `invoices` table. All the data in the column will be lost.
  - You are about to drop the column `paidAt` on the `invoices` table. All the data in the column will be lost.
  - You are about to drop the column `basePrice` on the `rooms` table. All the data in the column will be lost.
  - You are about to drop the column `capacity` on the `rooms` table. All the data in the column will be lost.
  - You are about to drop the column `name` on the `rooms` table. All the data in the column will be lost.
  - You are about to drop the column `propertyId` on the `rooms` table. All the data in the column will be lost.
  - You are about to drop the column `isActive` on the `users` table. All the data in the column will be lost.
  - You are about to drop the column `refreshTokenHash` on the `users` table. All the data in the column will be lost.
  - You are about to drop the `properties` table. If the table is not empty, all the data it contains will be lost.
  - A unique constraint covering the columns `[tenantId,bookingCode]` on the table `bookings` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[bookingId]` on the table `invoices` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[tenantId,invoiceCode]` on the table `invoices` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[hotelId,roomNumber]` on the table `rooms` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[email]` on the table `users` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `bookingCode` to the `bookings` table without a default value. This is not possible if the table is not empty.
  - Added the required column `checkInDate` to the `bookings` table without a default value. This is not possible if the table is not empty.
  - Added the required column `checkOutDate` to the `bookings` table without a default value. This is not possible if the table is not empty.
  - Added the required column `hotelId` to the `bookings` table without a default value. This is not possible if the table is not empty.
  - Added the required column `hotelId` to the `guests` table without a default value. This is not possible if the table is not empty.
  - Added the required column `hotelId` to the `housekeeping_tasks` table without a default value. This is not possible if the table is not empty.
  - Added the required column `tenantId` to the `housekeeping_tasks` table without a default value. This is not possible if the table is not empty.
  - Added the required column `hotelId` to the `invoices` table without a default value. This is not possible if the table is not empty.
  - Added the required column `invoiceCode` to the `invoices` table without a default value. This is not possible if the table is not empty.
  - Added the required column `roomCharge` to the `invoices` table without a default value. This is not possible if the table is not empty.
  - Added the required column `totalAmount` to the `invoices` table without a default value. This is not possible if the table is not empty.
  - Made the column `bookingId` on table `invoices` required. This step will fail if there are existing NULL values in that column.
  - Added the required column `hotelId` to the `rooms` table without a default value. This is not possible if the table is not empty.
  - Added the required column `roomTypeId` to the `rooms` table without a default value. This is not possible if the table is not empty.
  - Added the required column `tenantId` to the `rooms` table without a default value. This is not possible if the table is not empty.

*/
-- CreateEnum
CREATE TYPE "Plan" AS ENUM ('FREE', 'BASIC', 'PRO', 'ENTERPRISE');

-- CreateEnum
CREATE TYPE "TenantStatus" AS ENUM ('ACTIVE', 'SUSPENDED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "UserStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'BANNED');

-- CreateEnum
CREATE TYPE "HotelType" AS ENUM ('HOTEL', 'HOMESTAY', 'APARTMENT', 'VILLA', 'RESORT');

-- CreateEnum
CREATE TYPE "HotelStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'MAINTENANCE');

-- CreateEnum
CREATE TYPE "BookingSource" AS ENUM ('DIRECT', 'PHONE', 'FACEBOOK', 'BOOKING_COM', 'AIRBNB', 'AGODA', 'WALK_IN');

-- CreateEnum
CREATE TYPE "PaymentMethod" AS ENUM ('CASH', 'BANK_TRANSFER', 'CREDIT_CARD', 'VNPAY', 'MOMO', 'STRIPE');

-- CreateEnum
CREATE TYPE "PaymentStatus" AS ENUM ('PENDING', 'SUCCESS', 'FAILED', 'REFUNDED');

-- CreateEnum
CREATE TYPE "ServiceStatus" AS ENUM ('ACTIVE', 'INACTIVE');

-- CreateEnum
CREATE TYPE "Priority" AS ENUM ('LOW', 'MEDIUM', 'HIGH', 'URGENT');

-- CreateEnum
CREATE TYPE "ExpenseCategory" AS ENUM ('ROOM_REVENUE', 'SERVICE_REVENUE', 'SALARY', 'ELECTRICITY', 'WATER', 'MAINTENANCE', 'MARKETING', 'OTHER');

-- CreateEnum
CREATE TYPE "TransactionType" AS ENUM ('INCOME', 'EXPENSE');

-- AlterEnum
ALTER TYPE "BookingStatus" ADD VALUE 'NO_SHOW';

-- AlterEnum
BEGIN;
CREATE TYPE "HousekeepingStatus_new" AS ENUM ('DIRTY', 'ASSIGNED', 'CLEANING', 'READY', 'MAINTENANCE');
ALTER TABLE "public"."housekeeping_tasks" ALTER COLUMN "status" DROP DEFAULT;
ALTER TABLE "housekeeping_tasks" ALTER COLUMN "status" TYPE "HousekeepingStatus_new" USING ("status"::text::"HousekeepingStatus_new");
ALTER TYPE "HousekeepingStatus" RENAME TO "HousekeepingStatus_old";
ALTER TYPE "HousekeepingStatus_new" RENAME TO "HousekeepingStatus";
DROP TYPE "public"."HousekeepingStatus_old";
ALTER TABLE "housekeeping_tasks" ALTER COLUMN "status" SET DEFAULT 'DIRTY';
COMMIT;

-- AlterEnum
BEGIN;
CREATE TYPE "InvoiceStatus_new" AS ENUM ('UNPAID', 'PARTIAL', 'PAID', 'REFUNDED', 'CANCELLED');
ALTER TABLE "public"."invoices" ALTER COLUMN "status" DROP DEFAULT;
ALTER TABLE "invoices" ALTER COLUMN "status" TYPE "InvoiceStatus_new" USING ("status"::text::"InvoiceStatus_new");
ALTER TYPE "InvoiceStatus" RENAME TO "InvoiceStatus_old";
ALTER TYPE "InvoiceStatus_new" RENAME TO "InvoiceStatus";
DROP TYPE "public"."InvoiceStatus_old";
ALTER TABLE "invoices" ALTER COLUMN "status" SET DEFAULT 'UNPAID';
COMMIT;

-- AlterEnum
-- This migration adds more than one value to an enum.
-- With PostgreSQL versions 11 and earlier, this is not possible
-- in a single migration. This can be worked around by creating
-- multiple migrations, each migration adding only one value to
-- the enum.


ALTER TYPE "RoomStatus" ADD VALUE 'DIRTY';
ALTER TYPE "RoomStatus" ADD VALUE 'OUT_OF_SERVICE';

-- AlterEnum
BEGIN;
CREATE TYPE "UserRole_new" AS ENUM ('SUPER_ADMIN', 'OWNER', 'MANAGER', 'RECEPTIONIST', 'HOUSEKEEPING');
ALTER TABLE "public"."users" ALTER COLUMN "role" DROP DEFAULT;
ALTER TABLE "users" ALTER COLUMN "role" TYPE "UserRole_new" USING ("role"::text::"UserRole_new");
ALTER TYPE "UserRole" RENAME TO "UserRole_old";
ALTER TYPE "UserRole_new" RENAME TO "UserRole";
DROP TYPE "public"."UserRole_old";
COMMIT;

-- DropForeignKey
ALTER TABLE "bookings" DROP CONSTRAINT "bookings_propertyId_fkey";

-- DropForeignKey
ALTER TABLE "housekeeping_tasks" DROP CONSTRAINT "housekeeping_tasks_propertyId_fkey";

-- DropForeignKey
ALTER TABLE "invoices" DROP CONSTRAINT "invoices_bookingId_fkey";

-- DropForeignKey
ALTER TABLE "invoices" DROP CONSTRAINT "invoices_guestId_fkey";

-- DropForeignKey
ALTER TABLE "properties" DROP CONSTRAINT "properties_tenantId_fkey";

-- DropForeignKey
ALTER TABLE "rooms" DROP CONSTRAINT "rooms_propertyId_fkey";

-- DropForeignKey
ALTER TABLE "users" DROP CONSTRAINT "users_tenantId_fkey";

-- DropIndex
DROP INDEX "bookings_propertyId_idx";

-- DropIndex
DROP INDEX "bookings_roomId_checkIn_checkOut_idx";

-- DropIndex
DROP INDEX "housekeeping_tasks_propertyId_idx";

-- DropIndex
DROP INDEX "invoices_tenantId_invoiceNumber_key";

-- DropIndex
DROP INDEX "rooms_propertyId_idx";

-- DropIndex
DROP INDEX "rooms_propertyId_roomNumber_key";

-- DropIndex
DROP INDEX "users_tenantId_email_key";

-- AlterTable
ALTER TABLE "bookings" DROP COLUMN "checkIn",
DROP COLUMN "checkOut",
DROP COLUMN "notes",
DROP COLUMN "propertyId",
DROP COLUMN "totalAmount",
ADD COLUMN     "adults" INTEGER NOT NULL DEFAULT 1,
ADD COLUMN     "bookingCode" TEXT NOT NULL,
ADD COLUMN     "checkInDate" TIMESTAMP(3) NOT NULL,
ADD COLUMN     "checkOutDate" TIMESTAMP(3) NOT NULL,
ADD COLUMN     "children" INTEGER NOT NULL DEFAULT 0,
ADD COLUMN     "createdById" TEXT,
ADD COLUMN     "hotelId" TEXT NOT NULL,
ADD COLUMN     "note" TEXT,
ADD COLUMN     "source" "BookingSource" NOT NULL DEFAULT 'DIRECT';

-- AlterTable
ALTER TABLE "guests" DROP COLUMN "documentNumber",
ADD COLUMN     "address" TEXT,
ADD COLUMN     "hotelId" TEXT NOT NULL,
ADD COLUMN     "identityNumber" TEXT,
ADD COLUMN     "nationality" TEXT;

-- AlterTable
ALTER TABLE "housekeeping_tasks" DROP COLUMN "description",
DROP COLUMN "dueAt",
DROP COLUMN "propertyId",
DROP COLUMN "title",
ADD COLUMN     "hotelId" TEXT NOT NULL,
ADD COLUMN     "note" TEXT,
ADD COLUMN     "priority" "Priority" NOT NULL DEFAULT 'MEDIUM',
ADD COLUMN     "startedAt" TIMESTAMP(3),
ADD COLUMN     "tenantId" TEXT NOT NULL,
ALTER COLUMN "status" SET DEFAULT 'DIRTY';

-- AlterTable
ALTER TABLE "invoices" DROP COLUMN "amount",
DROP COLUMN "guestId",
DROP COLUMN "invoiceNumber",
DROP COLUMN "paidAt",
ADD COLUMN     "discount" DECIMAL(12,2) NOT NULL DEFAULT 0,
ADD COLUMN     "hotelId" TEXT NOT NULL,
ADD COLUMN     "invoiceCode" TEXT NOT NULL,
ADD COLUMN     "paidAmount" DECIMAL(12,2) NOT NULL DEFAULT 0,
ADD COLUMN     "roomCharge" DECIMAL(12,2) NOT NULL,
ADD COLUMN     "serviceCharge" DECIMAL(12,2) NOT NULL DEFAULT 0,
ADD COLUMN     "tax" DECIMAL(12,2) NOT NULL DEFAULT 0,
ADD COLUMN     "totalAmount" DECIMAL(12,2) NOT NULL,
ALTER COLUMN "bookingId" SET NOT NULL,
ALTER COLUMN "status" SET DEFAULT 'UNPAID';

-- AlterTable
ALTER TABLE "rooms" DROP COLUMN "basePrice",
DROP COLUMN "capacity",
DROP COLUMN "name",
DROP COLUMN "propertyId",
ADD COLUMN     "floor" TEXT,
ADD COLUMN     "hotelId" TEXT NOT NULL,
ADD COLUMN     "priceOverride" DECIMAL(12,2),
ADD COLUMN     "roomTypeId" TEXT NOT NULL,
ADD COLUMN     "tenantId" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "tenants" ADD COLUMN     "plan" "Plan" NOT NULL DEFAULT 'FREE',
ADD COLUMN     "status" "TenantStatus" NOT NULL DEFAULT 'ACTIVE';

-- AlterTable
ALTER TABLE "users" DROP COLUMN "isActive",
DROP COLUMN "refreshTokenHash",
ADD COLUMN     "avatar" TEXT,
ADD COLUMN     "phone" TEXT,
ADD COLUMN     "status" "UserStatus" NOT NULL DEFAULT 'ACTIVE',
ALTER COLUMN "tenantId" DROP NOT NULL,
ALTER COLUMN "role" DROP DEFAULT;

-- DropTable
DROP TABLE "properties";

-- DropEnum
DROP TYPE "PropertyType";

-- CreateTable
CREATE TABLE "hotels" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" "HotelType" NOT NULL,
    "address" TEXT,
    "city" TEXT,
    "phone" TEXT,
    "email" TEXT,
    "checkInTime" TEXT,
    "checkOutTime" TEXT,
    "status" "HotelStatus" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "hotels_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "room_types" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "hotelId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "basePrice" DECIMAL(12,2) NOT NULL,
    "capacity" INTEGER NOT NULL,
    "bedType" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "room_types_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "payments" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "hotelId" TEXT NOT NULL,
    "invoiceId" TEXT NOT NULL,
    "amount" DECIMAL(12,2) NOT NULL,
    "method" "PaymentMethod" NOT NULL,
    "status" "PaymentStatus" NOT NULL DEFAULT 'SUCCESS',
    "paidAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "payments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "services" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "hotelId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" DECIMAL(12,2) NOT NULL,
    "unit" TEXT,
    "status" "ServiceStatus" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "services_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "booking_services" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "bookingId" TEXT NOT NULL,
    "serviceId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "price" DECIMAL(12,2) NOT NULL,
    "total" DECIMAL(12,2) NOT NULL,

    CONSTRAINT "booking_services_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "expenses" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT NOT NULL,
    "hotelId" TEXT NOT NULL,
    "createdById" TEXT,
    "title" TEXT NOT NULL,
    "amount" DECIMAL(12,2) NOT NULL,
    "category" "ExpenseCategory" NOT NULL,
    "type" "TransactionType" NOT NULL,
    "note" TEXT,
    "expenseDate" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "expenses_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "activity_logs" (
    "id" TEXT NOT NULL,
    "tenantId" TEXT,
    "userId" TEXT,
    "action" TEXT NOT NULL,
    "entityType" TEXT NOT NULL,
    "entityId" TEXT,
    "metadata" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "activity_logs_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "hotels_tenantId_idx" ON "hotels"("tenantId");

-- CreateIndex
CREATE INDEX "hotels_tenantId_status_idx" ON "hotels"("tenantId", "status");

-- CreateIndex
CREATE INDEX "room_types_tenantId_idx" ON "room_types"("tenantId");

-- CreateIndex
CREATE INDEX "room_types_tenantId_hotelId_idx" ON "room_types"("tenantId", "hotelId");

-- CreateIndex
CREATE UNIQUE INDEX "room_types_hotelId_name_key" ON "room_types"("hotelId", "name");

-- CreateIndex
CREATE INDEX "payments_tenantId_idx" ON "payments"("tenantId");

-- CreateIndex
CREATE INDEX "payments_tenantId_hotelId_idx" ON "payments"("tenantId", "hotelId");

-- CreateIndex
CREATE INDEX "payments_tenantId_hotelId_status_idx" ON "payments"("tenantId", "hotelId", "status");

-- CreateIndex
CREATE INDEX "payments_invoiceId_idx" ON "payments"("invoiceId");

-- CreateIndex
CREATE INDEX "services_tenantId_idx" ON "services"("tenantId");

-- CreateIndex
CREATE INDEX "services_tenantId_hotelId_idx" ON "services"("tenantId", "hotelId");

-- CreateIndex
CREATE INDEX "services_tenantId_hotelId_status_idx" ON "services"("tenantId", "hotelId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "services_hotelId_name_key" ON "services"("hotelId", "name");

-- CreateIndex
CREATE INDEX "booking_services_tenantId_idx" ON "booking_services"("tenantId");

-- CreateIndex
CREATE INDEX "booking_services_bookingId_idx" ON "booking_services"("bookingId");

-- CreateIndex
CREATE INDEX "booking_services_serviceId_idx" ON "booking_services"("serviceId");

-- CreateIndex
CREATE INDEX "expenses_tenantId_idx" ON "expenses"("tenantId");

-- CreateIndex
CREATE INDEX "expenses_tenantId_hotelId_idx" ON "expenses"("tenantId", "hotelId");

-- CreateIndex
CREATE INDEX "expenses_tenantId_hotelId_type_idx" ON "expenses"("tenantId", "hotelId", "type");

-- CreateIndex
CREATE INDEX "expenses_tenantId_hotelId_category_idx" ON "expenses"("tenantId", "hotelId", "category");

-- CreateIndex
CREATE INDEX "expenses_tenantId_hotelId_expenseDate_idx" ON "expenses"("tenantId", "hotelId", "expenseDate");

-- CreateIndex
CREATE INDEX "expenses_createdById_idx" ON "expenses"("createdById");

-- CreateIndex
CREATE INDEX "activity_logs_tenantId_idx" ON "activity_logs"("tenantId");

-- CreateIndex
CREATE INDEX "activity_logs_tenantId_entityType_idx" ON "activity_logs"("tenantId", "entityType");

-- CreateIndex
CREATE INDEX "activity_logs_tenantId_entityType_entityId_idx" ON "activity_logs"("tenantId", "entityType", "entityId");

-- CreateIndex
CREATE INDEX "activity_logs_userId_idx" ON "activity_logs"("userId");

-- CreateIndex
CREATE INDEX "bookings_tenantId_hotelId_idx" ON "bookings"("tenantId", "hotelId");

-- CreateIndex
CREATE INDEX "bookings_tenantId_hotelId_status_idx" ON "bookings"("tenantId", "hotelId", "status");

-- CreateIndex
CREATE INDEX "bookings_tenantId_hotelId_checkInDate_checkOutDate_idx" ON "bookings"("tenantId", "hotelId", "checkInDate", "checkOutDate");

-- CreateIndex
CREATE INDEX "bookings_guestId_idx" ON "bookings"("guestId");

-- CreateIndex
CREATE INDEX "bookings_roomId_idx" ON "bookings"("roomId");

-- CreateIndex
CREATE INDEX "bookings_createdById_idx" ON "bookings"("createdById");

-- CreateIndex
CREATE UNIQUE INDEX "bookings_tenantId_bookingCode_key" ON "bookings"("tenantId", "bookingCode");

-- CreateIndex
CREATE INDEX "guests_tenantId_hotelId_idx" ON "guests"("tenantId", "hotelId");

-- CreateIndex
CREATE INDEX "guests_tenantId_phone_idx" ON "guests"("tenantId", "phone");

-- CreateIndex
CREATE INDEX "guests_tenantId_email_idx" ON "guests"("tenantId", "email");

-- CreateIndex
CREATE INDEX "housekeeping_tasks_tenantId_idx" ON "housekeeping_tasks"("tenantId");

-- CreateIndex
CREATE INDEX "housekeeping_tasks_tenantId_hotelId_idx" ON "housekeeping_tasks"("tenantId", "hotelId");

-- CreateIndex
CREATE INDEX "housekeeping_tasks_tenantId_hotelId_status_idx" ON "housekeeping_tasks"("tenantId", "hotelId", "status");

-- CreateIndex
CREATE UNIQUE INDEX "invoices_bookingId_key" ON "invoices"("bookingId");

-- CreateIndex
CREATE INDEX "invoices_tenantId_hotelId_idx" ON "invoices"("tenantId", "hotelId");

-- CreateIndex
CREATE INDEX "invoices_tenantId_hotelId_status_idx" ON "invoices"("tenantId", "hotelId", "status");

-- CreateIndex
CREATE INDEX "invoices_bookingId_idx" ON "invoices"("bookingId");

-- CreateIndex
CREATE UNIQUE INDEX "invoices_tenantId_invoiceCode_key" ON "invoices"("tenantId", "invoiceCode");

-- CreateIndex
CREATE INDEX "rooms_tenantId_idx" ON "rooms"("tenantId");

-- CreateIndex
CREATE INDEX "rooms_tenantId_hotelId_idx" ON "rooms"("tenantId", "hotelId");

-- CreateIndex
CREATE INDEX "rooms_tenantId_hotelId_status_idx" ON "rooms"("tenantId", "hotelId", "status");

-- CreateIndex
CREATE INDEX "rooms_roomTypeId_idx" ON "rooms"("roomTypeId");

-- CreateIndex
CREATE UNIQUE INDEX "rooms_hotelId_roomNumber_key" ON "rooms"("hotelId", "roomNumber");

-- CreateIndex
CREATE INDEX "tenants_status_idx" ON "tenants"("status");

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

-- CreateIndex
CREATE INDEX "users_tenantId_role_idx" ON "users"("tenantId", "role");

-- CreateIndex
CREATE INDEX "users_tenantId_status_idx" ON "users"("tenantId", "status");

-- AddForeignKey
ALTER TABLE "users" ADD CONSTRAINT "users_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "hotels" ADD CONSTRAINT "hotels_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "room_types" ADD CONSTRAINT "room_types_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "room_types" ADD CONSTRAINT "room_types_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "rooms" ADD CONSTRAINT "rooms_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "rooms" ADD CONSTRAINT "rooms_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "rooms" ADD CONSTRAINT "rooms_roomTypeId_fkey" FOREIGN KEY ("roomTypeId") REFERENCES "room_types"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "guests" ADD CONSTRAINT "guests_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bookings" ADD CONSTRAINT "bookings_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bookings" ADD CONSTRAINT "bookings_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "invoices" ADD CONSTRAINT "invoices_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "invoices" ADD CONSTRAINT "invoices_bookingId_fkey" FOREIGN KEY ("bookingId") REFERENCES "bookings"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "payments" ADD CONSTRAINT "payments_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "payments" ADD CONSTRAINT "payments_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "payments" ADD CONSTRAINT "payments_invoiceId_fkey" FOREIGN KEY ("invoiceId") REFERENCES "invoices"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "services" ADD CONSTRAINT "services_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "services" ADD CONSTRAINT "services_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "booking_services" ADD CONSTRAINT "booking_services_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "booking_services" ADD CONSTRAINT "booking_services_bookingId_fkey" FOREIGN KEY ("bookingId") REFERENCES "bookings"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "booking_services" ADD CONSTRAINT "booking_services_serviceId_fkey" FOREIGN KEY ("serviceId") REFERENCES "services"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "housekeeping_tasks" ADD CONSTRAINT "housekeeping_tasks_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "housekeeping_tasks" ADD CONSTRAINT "housekeeping_tasks_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "expenses" ADD CONSTRAINT "expenses_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "expenses" ADD CONSTRAINT "expenses_hotelId_fkey" FOREIGN KEY ("hotelId") REFERENCES "hotels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "expenses" ADD CONSTRAINT "expenses_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "activity_logs" ADD CONSTRAINT "activity_logs_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "tenants"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "activity_logs" ADD CONSTRAINT "activity_logs_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;
