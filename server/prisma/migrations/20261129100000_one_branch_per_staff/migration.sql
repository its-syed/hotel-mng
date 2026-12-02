-- Enforce one branch assignment per non-admin staff account.
DO $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM "StaffBranch"
    GROUP BY "userId"
    HAVING COUNT(*) > 1
  ) THEN
    RAISE EXCEPTION 'Cannot enforce one branch per staff member: duplicate StaffBranch assignments exist. Resolve them before applying this migration.';
  END IF;
END $$;

DROP INDEX "StaffBranch_userId_branchId_key";
CREATE UNIQUE INDEX "StaffBranch_userId_key" ON "StaffBranch"("userId");
