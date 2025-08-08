/*
  Warnings:

  - Changed the type of `location` on the `JobOpening` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- CreateEnum
CREATE TYPE "public"."Location" AS ENUM ('CHENNAI', 'BANGALORE', 'HYDRABAD', 'PUNE');

-- AlterTable
ALTER TABLE "public"."JobOpening" DROP COLUMN "location",
ADD COLUMN     "location" "public"."Location" NOT NULL;
