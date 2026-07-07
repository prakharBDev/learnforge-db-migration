-- AlterTable: Add the new column first
ALTER TABLE "uploaded_files" ADD COLUMN "module_generation_job_id" UUID;

-- Data Migration: Preserve existing relationships
-- Map existing jobs to their uploaded files by setting the new FK on the file
UPDATE "uploaded_files" uf
SET "module_generation_job_id" = mgj.id
FROM "module_generation_jobs" mgj
WHERE mgj."uploaded_file_id" = uf.id;

-- CreateIndex
CREATE INDEX "uploaded_files_module_generation_job_id_idx" ON "uploaded_files"("module_generation_job_id");

-- AddForeignKey
ALTER TABLE "uploaded_files" ADD CONSTRAINT "uploaded_files_module_generation_job_id_fkey" FOREIGN KEY ("module_generation_job_id") REFERENCES "module_generation_jobs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AlterTable: Drop the old column and its implicit constraints (index/fk)
ALTER TABLE "module_generation_jobs" DROP COLUMN "uploaded_file_id";
