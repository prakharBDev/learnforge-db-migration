-- AlterTable
ALTER TABLE "module_generation_jobs" ADD COLUMN     "processing_metadata" JSONB NOT NULL DEFAULT '{}';
