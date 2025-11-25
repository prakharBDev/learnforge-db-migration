CREATE EXTENSION IF NOT EXISTS vector;

-- CreateIndex
CREATE INDEX "training_submodules_training_module_id_parent_submodule_id_idx" ON "training_submodules"("training_module_id", "parent_submodule_id");
