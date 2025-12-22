-- ============================================
-- SEED INITIAL DATA MIGRATION
-- ============================================
-- This migration contains initial seed data for tag types, organization, and user
-- Uses INSERT ... ON CONFLICT DO UPDATE for idempotent seeding

-- ============================================
-- TAG TYPES
-- ============================================

-- Structural Tags
INSERT INTO "tag_types" (
  "id", "code", "name", "description", "category", "color", "icon",
  "requires_title", "requires_text", "creates_record", "is_async", "order_index", "is_active"
) VALUES
  (
    gen_random_uuid(),
    'submodule',
    'Create Sub-Module',
    'Create a new sub-module from the selected text. The sub-module will contain its own lesson content.',
    'structural',
    '#fff3e0',
    'folder-plus',
    true,
    true,
    true,
    false,
    1,
    true
  ),
  (
    gen_random_uuid(),
    'new_submodule',
    'Extract to New Submodule',
    'Extract the selected text into a completely new sibling submodule. Use when content belongs to a different topic.',
    'structural',
    '#e8f5e9',
    'file-export',
    true,
    true,
    true,
    true,
    2,
    true
  ),
  (
    gen_random_uuid(),
    'subchapter',
    'Create Subchapter',
    'Create a child submodule (subchapter) from the selected text. Creates a nested structure under the current chapter.',
    'structural',
    '#e1f5fe',
    'folder-tree',
    true,
    true,
    true,
    true,
    3,
    true
  ),
  (
    gen_random_uuid(),
    'submodule_content',
    'Define Submodule Content',
    'Specify what to do with remaining text: keep as overview, title only, or create sub-module.',
    'structural',
    '#f3e5f5',
    'layout',
    false,
    false,
    false,
    false,
    4,
    true
  )
ON CONFLICT ("code") DO UPDATE SET
  "name" = EXCLUDED."name",
  "description" = EXCLUDED."description",
  "category" = EXCLUDED."category",
  "color" = EXCLUDED."color",
  "icon" = EXCLUDED."icon",
  "requires_title" = EXCLUDED."requires_title",
  "requires_text" = EXCLUDED."requires_text",
  "creates_record" = EXCLUDED."creates_record",
  "is_async" = EXCLUDED."is_async",
  "order_index" = EXCLUDED."order_index",
  "is_active" = EXCLUDED."is_active";

-- Content Tags
INSERT INTO "tag_types" (
  "id", "code", "name", "description", "category", "color", "icon",
  "requires_title", "requires_text", "creates_record", "is_async", "order_index", "is_active"
) VALUES
  (
    gen_random_uuid(),
    'definition',
    'Definition',
    'Mark text as a definition. Will appear in a dedicated "Definitions" section and be explained in narration.',
    'content',
    '#e3f2fd',
    'book-open',
    false,
    true,
    false,
    false,
    10,
    true
  ),
  (
    gen_random_uuid(),
    'formula',
    'Formula',
    'Mark text as a formula or equation. Will be preserved exactly as written in both screen and audio.',
    'content',
    '#fff8e1',
    'calculator',
    false,
    true,
    false,
    false,
    11,
    true
  ),
  (
    gen_random_uuid(),
    'process_step',
    'Process Step',
    'Mark text as a step in a process. Will be presented as numbered steps and walked through in narration.',
    'content',
    '#f3e5f5',
    'list-ordered',
    false,
    true,
    false,
    false,
    12,
    true
  ),
  (
    gen_random_uuid(),
    'key_point',
    'Key Point',
    'Mark text as an important point. Will be highlighted on screen and emphasized in narration.',
    'content',
    '#fce4ec',
    'star',
    false,
    true,
    false,
    false,
    13,
    true
  ),
  (
    gen_random_uuid(),
    'code_block',
    'Code Block',
    'Mark text as code or technical syntax. Will be displayed in monospace font.',
    'content',
    '#eceff1',
    'code',
    false,
    true,
    false,
    false,
    14,
    true
  ),
  (
    gen_random_uuid(),
    'exclude',
    'Exclude',
    'Exclude this text from the final output. Use for irrelevant content like page numbers or headers.',
    'content',
    '#ffebee',
    'x-circle',
    false,
    true,
    false,
    false,
    15,
    true
  ),
  (
    gen_random_uuid(),
    'narration_only',
    'Narration Only',
    'Include in audio narration but not on screen. Use for context, legal notes, or background info.',
    'content',
    '#e0f7fa',
    'volume-2',
    false,
    true,
    false,
    false,
    16,
    true
  )
ON CONFLICT ("code") DO UPDATE SET
  "name" = EXCLUDED."name",
  "description" = EXCLUDED."description",
  "category" = EXCLUDED."category",
  "color" = EXCLUDED."color",
  "icon" = EXCLUDED."icon",
  "requires_title" = EXCLUDED."requires_title",
  "requires_text" = EXCLUDED."requires_text",
  "creates_record" = EXCLUDED."creates_record",
  "is_async" = EXCLUDED."is_async",
  "order_index" = EXCLUDED."order_index",
  "is_active" = EXCLUDED."is_active";

-- Workflow Tags
INSERT INTO "tag_types" (
  "id", "code", "name", "description", "category", "color", "icon",
  "requires_title", "requires_text", "creates_record", "is_async", "order_index", "is_active"
) VALUES
  (
    gen_random_uuid(),
    'accept',
    'Accept',
    'Accept the AI-proposed structure for this submodule.',
    'workflow',
    '#e8f5e9',
    'check-circle',
    false,
    false,
    false,
    false,
    20,
    true
  ),
  (
    gen_random_uuid(),
    'skip',
    'Skip for Later',
    'Skip this submodule for now and review later.',
    'workflow',
    '#fff3e0',
    'clock',
    false,
    false,
    false,
    false,
    21,
    true
  ),
  (
    gen_random_uuid(),
    'regenerate',
    'Regenerate',
    'Request AI to regenerate content for this submodule with optional feedback.',
    'workflow',
    '#e3f2fd',
    'refresh-cw',
    false,
    false,
    false,
    true,
    22,
    true
  ),
  (
    gen_random_uuid(),
    'reject',
    'Reject',
    'Reject this submodule entirely. Content will not be generated.',
    'workflow',
    '#ffebee',
    'x-circle',
    false,
    false,
    false,
    false,
    23,
    true
  )
ON CONFLICT ("code") DO UPDATE SET
  "name" = EXCLUDED."name",
  "description" = EXCLUDED."description",
  "category" = EXCLUDED."category",
  "color" = EXCLUDED."color",
  "icon" = EXCLUDED."icon",
  "requires_title" = EXCLUDED."requires_title",
  "requires_text" = EXCLUDED."requires_text",
  "creates_record" = EXCLUDED."creates_record",
  "is_async" = EXCLUDED."is_async",
  "order_index" = EXCLUDED."order_index",
  "is_active" = EXCLUDED."is_active";

-- ============================================
-- TEST ORGANIZATION
-- ============================================

INSERT INTO "organizations" (
  "id",
  "name",
  "tier",
  "storage_limit",
  "storage_used",
  "settings",
  "status"
) VALUES (
  '123e4567-e89b-12d3-a456-426614174000'::uuid,
  'Test Organization',
  'mid',
  10737418240, -- 10GB in bytes
  0,
  '{}'::jsonb,
  'active'
)
ON CONFLICT ("id") DO UPDATE SET
  "name" = EXCLUDED."name",
  "tier" = EXCLUDED."tier",
  "storage_limit" = EXCLUDED."storage_limit",
  "status" = EXCLUDED."status";

-- ============================================
-- TEST USER
-- ============================================

INSERT INTO "users" (
  "id",
  "organization_id",
  "email",
  "password_hash",
  "first_name",
  "last_name",
  "role",
  "status"
) VALUES (
  '123e4567-e89b-12d3-a456-426614174001'::uuid,
  '123e4567-e89b-12d3-a456-426614174000'::uuid,
  'test@example.com',
  'dummy-hash-for-testing',
  'Test',
  'User',
  'admin',
  'active'
)
ON CONFLICT ("id") DO UPDATE SET
  "organization_id" = EXCLUDED."organization_id",
  "email" = EXCLUDED."email",
  "first_name" = EXCLUDED."first_name",
  "last_name" = EXCLUDED."last_name",
  "role" = EXCLUDED."role",
  "status" = EXCLUDED."status";
