-- CreateEnum
CREATE TYPE "public"."JobType" AS ENUM ('INTERNSHIP', 'FULLTIME', 'PARTTIME', 'CONTRACT');

-- CreateTable
CREATE TABLE "public"."JobOpening" (
    "id" TEXT NOT NULL,
    "job_title" TEXT NOT NULL,
    "company_name" TEXT NOT NULL,
    "type" "public"."JobType" NOT NULL,
    "location" TEXT NOT NULL,
    "salary_min" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "salary_max" DOUBLE PRECISION NOT NULL,
    "deadline" TIMESTAMP(3) NOT NULL,
    "description" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "JobOpening_pkey" PRIMARY KEY ("id")
);
