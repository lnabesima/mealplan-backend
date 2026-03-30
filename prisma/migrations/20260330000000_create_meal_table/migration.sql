-- CreateEnum
CREATE TYPE "MealType" AS ENUM ('BREAKFAST', 'LUNCH', 'DINNER');

-- CreateTable
CREATE TABLE "Meal" (
    "id"        TEXT NOT NULL,
    "userId"    TEXT NOT NULL,
    "date"      DATE NOT NULL,
    "type"      "MealType" NOT NULL,
    "notes"     TEXT,
    "dishes"    JSONB NOT NULL DEFAULT '[]',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Meal_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Meal_userId_date_type_key" ON "Meal"("userId", "date", "type");

-- CreateIndex
CREATE INDEX "Meal_userId_idx" ON "Meal"("userId");

-- CreateIndex: GIN index on dishes JSONB column for performant querying
CREATE INDEX "Meal_dishes_gin_idx" ON "Meal" USING GIN ("dishes");
