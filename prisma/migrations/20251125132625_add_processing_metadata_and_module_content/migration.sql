ALTER TABLE module_generation_jobs
ADD COLUMN processing_metadata JSONB DEFAULT '{}';

CREATE INDEX idx_job_processing_status
ON module_generation_jobs ((processing_metadata->>'failedAt'))
WHERE status = 'failed';

CREATE INDEX idx_job_textract_status
ON module_generation_jobs ((processing_metadata->'textract'->>'status'))
WHERE processing_metadata->'textract' IS NOT NULL;

CREATE INDEX idx_job_resumable
ON module_generation_jobs ((processing_metadata->>'lastSuccessfulStage'))
WHERE status = 'failed' AND processing_metadata->>'lastSuccessfulStage' IS NOT NULL;
