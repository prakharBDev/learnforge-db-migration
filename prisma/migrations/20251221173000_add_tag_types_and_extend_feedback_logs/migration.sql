-- AlterTable
ALTER TABLE "public"."content_feedback_logs" ADD COLUMN     "confidence" DOUBLE PRECISION,
ADD COLUMN     "tag_id" UUID,
ADD COLUMN     "tag_source" VARCHAR(20),
ADD COLUMN     "tag_status" VARCHAR(20),
ADD COLUMN     "tag_text" TEXT,
ADD COLUMN     "tag_type" VARCHAR(50),
ADD COLUMN     "text_selection" JSONB,
ADD COLUMN     "training_submodule_id" UUID,
ADD COLUMN     "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
ALTER COLUMN "chapter_id" DROP NOT NULL,
ALTER COLUMN "user_prompt" DROP NOT NULL;

-- AlterTable
ALTER TABLE "public"."module_generation_jobs" ALTER COLUMN "processing_metadata" SET NOT NULL;

-- CreateTable
CREATE TABLE "public"."tag_types" (
    "id" UUID NOT NULL,
    "code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "category" VARCHAR(50) NOT NULL,
    "color" VARCHAR(20) NOT NULL,
    "icon" VARCHAR(50),
    "requires_title" BOOLEAN NOT NULL DEFAULT false,
    "requires_text" BOOLEAN NOT NULL DEFAULT true,
    "creates_record" BOOLEAN NOT NULL DEFAULT false,
    "is_async" BOOLEAN NOT NULL DEFAULT false,
    "order_index" INTEGER NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "tag_types_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "tag_types_code_key" ON "public"."tag_types"("code");

-- CreateIndex
CREATE INDEX "tag_types_category_idx" ON "public"."tag_types"("category");

-- CreateIndex
CREATE INDEX "tag_types_is_active_idx" ON "public"."tag_types"("is_active");

-- CreateIndex
CREATE INDEX "content_feedback_logs_training_submodule_id_idx" ON "public"."content_feedback_logs"("training_submodule_id");

-- CreateIndex
CREATE INDEX "content_feedback_logs_tag_id_idx" ON "public"."content_feedback_logs"("tag_id");

-- CreateIndex
CREATE INDEX "content_feedback_logs_tag_status_idx" ON "public"."content_feedback_logs"("tag_status");
