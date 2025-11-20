-- CreateTable
CREATE TABLE "public"."organizations" (
    "id" UUID NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "tier" VARCHAR(50) NOT NULL,
    "storage_limit" BIGINT NOT NULL,
    "storage_used" BIGINT NOT NULL DEFAULT 0,
    "settings" JSONB NOT NULL DEFAULT '{}',
    "status" VARCHAR(50) NOT NULL DEFAULT 'active',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "organizations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."users" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "password_hash" VARCHAR(255) NOT NULL,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "role" VARCHAR(50) NOT NULL,
    "status" VARCHAR(50) NOT NULL DEFAULT 'active',
    "last_login" TIMESTAMP(6),
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."uploaded_files" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "uploaded_by" UUID NOT NULL,
    "file_name" VARCHAR(255) NOT NULL,
    "file_type" VARCHAR(50) NOT NULL,
    "upload_status" VARCHAR(50) NOT NULL DEFAULT 'completed',
    "content_safety_status" VARCHAR(50),
    "safety_details" JSONB,
    "extracted_text" TEXT,
    "extracted_at" TIMESTAMP(6),
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "uploaded_files_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."module_generation_jobs" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "uploaded_file_id" UUID,
    "created_by" UUID NOT NULL,
    "processing_tier" VARCHAR(50) NOT NULL,
    "status" VARCHAR(50) NOT NULL DEFAULT 'queued',
    "priority" INTEGER NOT NULL DEFAULT 5,
    "progress_percentage" INTEGER NOT NULL DEFAULT 0,
    "current_stage" VARCHAR(100),
    "estimated_completion" TIMESTAMP(6),
    "started_at" TIMESTAMP(6),
    "completed_at" TIMESTAMP(6),
    "error_message" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "module_generation_jobs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."module_generation_results" (
    "id" UUID NOT NULL,
    "module_generation_job_id" UUID NOT NULL,
    "request_type" VARCHAR(50) NOT NULL,
    "response_data" JSONB NOT NULL,
    "processing_duration" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "module_generation_results_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."training_modules" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "module_generation_job_id" UUID NOT NULL,
    "created_by" UUID NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "objective" TEXT,
    "status" VARCHAR(50) NOT NULL DEFAULT 'draft',
    "total_duration" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "training_modules_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."training_submodules" (
    "id" UUID NOT NULL,
    "training_module_id" UUID NOT NULL,
    "parent_submodule_id" UUID,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "order_index" INTEGER NOT NULL,
    "duration" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "training_submodules_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."training_materials" (
    "id" UUID NOT NULL,
    "training_submodule_id" UUID NOT NULL,
    "type" VARCHAR(50) NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "content" TEXT,
    "order_index" INTEGER NOT NULL,
    "duration" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "training_materials_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."assessments" (
    "id" UUID NOT NULL,
    "training_module_id" UUID,
    "training_submodule_id" UUID,
    "title" VARCHAR(255) NOT NULL,
    "type" VARCHAR(50) NOT NULL,
    "questions" JSONB NOT NULL,
    "passing_score" INTEGER NOT NULL DEFAULT 70,
    "time_limit" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "assessments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."user_progress" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "training_module_id" UUID NOT NULL,
    "training_submodule_id" UUID,
    "assessment_id" UUID,
    "progress_type" VARCHAR(50) NOT NULL,
    "score" INTEGER,
    "completed_at" TIMESTAMP(6),
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "user_progress_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."file_content_embeddings" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "uploaded_file_id" UUID NOT NULL,
    "training_module_id" UUID,
    "content_chunk" TEXT NOT NULL,
    "embedding" TEXT NOT NULL,
    "chunk_index" INTEGER NOT NULL DEFAULT 0,
    "page_number" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "embedding_model" VARCHAR(100),
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "file_content_embeddings_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "organizations_status_idx" ON "public"."organizations"("status");

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "public"."users"("email");

-- CreateIndex
CREATE INDEX "users_organization_id_idx" ON "public"."users"("organization_id");

-- CreateIndex
CREATE INDEX "users_email_idx" ON "public"."users"("email");

-- CreateIndex
CREATE INDEX "users_role_idx" ON "public"."users"("role");

-- CreateIndex
CREATE INDEX "uploaded_files_organization_id_idx" ON "public"."uploaded_files"("organization_id");

-- CreateIndex
CREATE INDEX "uploaded_files_uploaded_by_idx" ON "public"."uploaded_files"("uploaded_by");

-- CreateIndex
CREATE INDEX "uploaded_files_file_type_idx" ON "public"."uploaded_files"("file_type");

-- CreateIndex
CREATE INDEX "uploaded_files_content_safety_status_idx" ON "public"."uploaded_files"("content_safety_status");

-- CreateIndex
CREATE INDEX "uploaded_files_created_at_idx" ON "public"."uploaded_files"("created_at" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "module_generation_jobs_uploaded_file_id_key" ON "public"."module_generation_jobs"("uploaded_file_id");

-- CreateIndex
CREATE INDEX "module_generation_jobs_organization_id_idx" ON "public"."module_generation_jobs"("organization_id");

-- CreateIndex
CREATE INDEX "module_generation_jobs_status_idx" ON "public"."module_generation_jobs"("status");

-- CreateIndex
CREATE INDEX "module_generation_jobs_uploaded_file_id_idx" ON "public"."module_generation_jobs"("uploaded_file_id");

-- CreateIndex
CREATE INDEX "module_generation_jobs_created_at_idx" ON "public"."module_generation_jobs"("created_at" DESC);

-- CreateIndex
CREATE INDEX "idx_jobs_org_status" ON "public"."module_generation_jobs"("organization_id", "status");

-- CreateIndex
CREATE INDEX "module_generation_results_module_generation_job_id_idx" ON "public"."module_generation_results"("module_generation_job_id");

-- CreateIndex
CREATE INDEX "module_generation_results_request_type_idx" ON "public"."module_generation_results"("request_type");

-- CreateIndex
CREATE UNIQUE INDEX "training_modules_module_generation_job_id_key" ON "public"."training_modules"("module_generation_job_id");

-- CreateIndex
CREATE INDEX "training_modules_organization_id_idx" ON "public"."training_modules"("organization_id");

-- CreateIndex
CREATE INDEX "training_modules_status_idx" ON "public"."training_modules"("status");

-- CreateIndex
CREATE INDEX "training_modules_module_generation_job_id_idx" ON "public"."training_modules"("module_generation_job_id");

-- CreateIndex
CREATE INDEX "training_modules_created_at_idx" ON "public"."training_modules"("created_at" DESC);

-- CreateIndex
CREATE INDEX "idx_modules_org_status" ON "public"."training_modules"("organization_id", "status");

-- CreateIndex
CREATE INDEX "training_submodules_training_module_id_idx" ON "public"."training_submodules"("training_module_id");

-- CreateIndex
CREATE INDEX "training_submodules_parent_submodule_id_idx" ON "public"."training_submodules"("parent_submodule_id");

-- CreateIndex
CREATE INDEX "training_submodules_training_module_id_parent_submodule_id_idx" ON "public"."training_submodules"("training_module_id", "parent_submodule_id");

-- CreateIndex
CREATE INDEX "idx_submodule_order" ON "public"."training_submodules"("training_module_id", "order_index");

-- CreateIndex
CREATE INDEX "training_materials_training_submodule_id_idx" ON "public"."training_materials"("training_submodule_id");

-- CreateIndex
CREATE INDEX "training_materials_type_idx" ON "public"."training_materials"("type");

-- CreateIndex
CREATE INDEX "idx_material_order" ON "public"."training_materials"("training_submodule_id", "order_index");

-- CreateIndex
CREATE INDEX "assessments_training_module_id_idx" ON "public"."assessments"("training_module_id");

-- CreateIndex
CREATE INDEX "assessments_training_submodule_id_idx" ON "public"."assessments"("training_submodule_id");

-- CreateIndex
CREATE INDEX "assessments_type_idx" ON "public"."assessments"("type");

-- CreateIndex
CREATE INDEX "user_progress_user_id_idx" ON "public"."user_progress"("user_id");

-- CreateIndex
CREATE INDEX "user_progress_training_module_id_idx" ON "public"."user_progress"("training_module_id");

-- CreateIndex
CREATE INDEX "user_progress_progress_type_idx" ON "public"."user_progress"("progress_type");

-- CreateIndex
CREATE INDEX "user_progress_created_at_idx" ON "public"."user_progress"("created_at" DESC);

-- CreateIndex
CREATE INDEX "idx_user_module_progress" ON "public"."user_progress"("user_id", "training_module_id");

-- CreateIndex
CREATE INDEX "file_content_embeddings_organization_id_idx" ON "public"."file_content_embeddings"("organization_id");

-- CreateIndex
CREATE INDEX "file_content_embeddings_uploaded_file_id_idx" ON "public"."file_content_embeddings"("uploaded_file_id");

-- CreateIndex
CREATE INDEX "file_content_embeddings_training_module_id_idx" ON "public"."file_content_embeddings"("training_module_id");

-- CreateIndex
CREATE INDEX "idx_file_chunk_order" ON "public"."file_content_embeddings"("uploaded_file_id", "chunk_index");

-- CreateIndex
CREATE INDEX "idx_module_page" ON "public"."file_content_embeddings"("training_module_id", "page_number");

-- AddForeignKey
ALTER TABLE "public"."users" ADD CONSTRAINT "users_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "public"."organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."uploaded_files" ADD CONSTRAINT "uploaded_files_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "public"."organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."module_generation_jobs" ADD CONSTRAINT "module_generation_jobs_uploaded_file_id_fkey" FOREIGN KEY ("uploaded_file_id") REFERENCES "public"."uploaded_files"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."module_generation_results" ADD CONSTRAINT "module_generation_results_module_generation_job_id_fkey" FOREIGN KEY ("module_generation_job_id") REFERENCES "public"."module_generation_jobs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."training_modules" ADD CONSTRAINT "training_modules_module_generation_job_id_fkey" FOREIGN KEY ("module_generation_job_id") REFERENCES "public"."module_generation_jobs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."training_submodules" ADD CONSTRAINT "training_submodules_training_module_id_fkey" FOREIGN KEY ("training_module_id") REFERENCES "public"."training_modules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."training_submodules" ADD CONSTRAINT "training_submodules_parent_submodule_id_fkey" FOREIGN KEY ("parent_submodule_id") REFERENCES "public"."training_submodules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."training_materials" ADD CONSTRAINT "training_materials_training_submodule_id_fkey" FOREIGN KEY ("training_submodule_id") REFERENCES "public"."training_submodules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."assessments" ADD CONSTRAINT "assessments_training_module_id_fkey" FOREIGN KEY ("training_module_id") REFERENCES "public"."training_modules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."assessments" ADD CONSTRAINT "assessments_training_submodule_id_fkey" FOREIGN KEY ("training_submodule_id") REFERENCES "public"."training_submodules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."user_progress" ADD CONSTRAINT "user_progress_training_module_id_fkey" FOREIGN KEY ("training_module_id") REFERENCES "public"."training_modules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."user_progress" ADD CONSTRAINT "user_progress_training_submodule_id_fkey" FOREIGN KEY ("training_submodule_id") REFERENCES "public"."training_submodules"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."user_progress" ADD CONSTRAINT "user_progress_assessment_id_fkey" FOREIGN KEY ("assessment_id") REFERENCES "public"."assessments"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."file_content_embeddings" ADD CONSTRAINT "file_content_embeddings_uploaded_file_id_fkey" FOREIGN KEY ("uploaded_file_id") REFERENCES "public"."uploaded_files"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."file_content_embeddings" ADD CONSTRAINT "file_content_embeddings_training_module_id_fkey" FOREIGN KEY ("training_module_id") REFERENCES "public"."training_modules"("id") ON DELETE CASCADE ON UPDATE CASCADE;
