-- Add reversible soft-archive support for guests without deleting related records.
ALTER TABLE "Guest" ADD COLUMN "archivedAt" TIMESTAMP(3);
CREATE INDEX "Guest_archivedAt_idx" ON "Guest"("archivedAt");
