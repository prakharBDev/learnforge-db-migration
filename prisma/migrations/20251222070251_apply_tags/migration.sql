-- AlterTable
ALTER TABLE "training_materials" ADD COLUMN     "version" INTEGER NOT NULL DEFAULT 1;

-- AlterTable
ALTER TABLE "training_submodules" ADD COLUMN     "status" VARCHAR(50) NOT NULL DEFAULT 'draft';

-- CreateTable
CREATE TABLE "content_feedback_logs" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "training_submodule_id" UUID,
    "tag_id" UUID,
    "tag_type" VARCHAR(50),
    "tag_source" VARCHAR(20),
    "tag_status" VARCHAR(20),
    "tag_text" TEXT,
    "text_selection" JSONB,
    "confidence" DOUBLE PRECISION,
    "chapter_id" UUID,
    "original_content" TEXT,
    "user_prompt" TEXT,
    "user_tags" JSONB NOT NULL DEFAULT '[]',
    "text_selections" JSONB NOT NULL DEFAULT '[]',
    "final_content" TEXT,
    "was_accepted" BOOLEAN NOT NULL DEFAULT false,
    "feedback_type" VARCHAR(50) NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "content_feedback_logs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_types" (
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
CREATE INDEX "content_feedback_logs_organization_id_idx" ON "content_feedback_logs"("organization_id");

-- CreateIndex
CREATE INDEX "content_feedback_logs_chapter_id_idx" ON "content_feedback_logs"("chapter_id");

-- CreateIndex
CREATE INDEX "content_feedback_logs_training_submodule_id_idx" ON "content_feedback_logs"("training_submodule_id");

-- CreateIndex
CREATE INDEX "content_feedback_logs_tag_id_idx" ON "content_feedback_logs"("tag_id");

-- CreateIndex
CREATE INDEX "content_feedback_logs_tag_status_idx" ON "content_feedback_logs"("tag_status");

-- CreateIndex
CREATE INDEX "content_feedback_logs_feedback_type_idx" ON "content_feedback_logs"("feedback_type");

-- CreateIndex
CREATE UNIQUE INDEX "tag_types_code_key" ON "tag_types"("code");

-- CreateIndex
CREATE INDEX "tag_types_category_idx" ON "tag_types"("category");

-- CreateIndex
CREATE INDEX "tag_types_is_active_idx" ON "tag_types"("is_active");
