-- AlterTable
ALTER TABLE "training_submodules" ADD COLUMN     "parent_submodule_id" UUID;

-- CreateIndex
CREATE INDEX "training_submodules_parent_submodule_id_idx" ON "training_submodules"("parent_submodule_id");

-- AddForeignKey
ALTER TABLE "training_submodules" ADD CONSTRAINT "training_submodules_parent_submodule_id_fkey" FOREIGN KEY ("parent_submodule_id") REFERENCES "training_submodules"("id") ON DELETE CASCADE ON UPDATE CASCADE;
