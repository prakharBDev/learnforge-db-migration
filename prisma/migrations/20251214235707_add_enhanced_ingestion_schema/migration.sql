-- AlterTable: Add version field to TrainingMaterial
ALTER TABLE "public"."training_materials" ADD COLUMN "version" INTEGER NOT NULL DEFAULT 1;

-- AlterTable: Add status field to TrainingSubmodule
ALTER TABLE "public"."training_submodules" ADD COLUMN "status" VARCHAR(50) NOT NULL DEFAULT 'draft';

-- CreateTable: ContentFeedbackLog
CREATE TABLE "public"."content_feedback_logs" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "chapter_id" UUID NOT NULL,
    "original_content" TEXT,
    "user_prompt" TEXT NOT NULL,
    "user_tags" JSONB NOT NULL DEFAULT '[]',
    "text_selections" JSONB NOT NULL DEFAULT '[]',
    "final_content" TEXT,
    "was_accepted" BOOLEAN NOT NULL DEFAULT false,
    "feedback_type" VARCHAR(50) NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "content_feedback_logs_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "content_feedback_logs_organization_id_idx" ON "public"."content_feedback_logs"("organization_id");

-- CreateIndex
CREATE INDEX "content_feedback_logs_chapter_id_idx" ON "public"."content_feedback_logs"("chapter_id");

-- CreateIndex
CREATE INDEX "content_feedback_logs_feedback_type_idx" ON "public"."content_feedback_logs"("feedback_type");
