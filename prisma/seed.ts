import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

console.log(`[Seed] DATABASE_URL: ${process.env.DATABASE_URL}`);

// ============================================
// TAG TYPE DEFINITIONS
// ============================================
const tagTypes = [
  // ---- STRUCTURAL TAGS (Create database records) ----
  {
    code: 'submodule',
    name: 'Create Sub-Module',
    description: 'Create a new sub-module from the selected text. The sub-module will contain its own lesson content.',
    category: 'structural',
    color: '#fff3e0',
    icon: 'folder-plus',
    requiresTitle: true,
    requiresText: true,
    createsRecord: true,
    isAsync: false,
    orderIndex: 1,
  },
  {
    code: 'new_submodule',
    name: 'Extract to New Submodule',
    description: 'Extract the selected text into a completely new sibling submodule. Use when content belongs to a different topic.',
    category: 'structural',
    color: '#e8f5e9',
    icon: 'file-export',
    requiresTitle: true,
    requiresText: true,
    createsRecord: true,
    isAsync: true,
    orderIndex: 2,
  },
  {
    code: 'subchapter',
    name: 'Create Subchapter',
    description: 'Create a child submodule (subchapter) from the selected text. Creates a nested structure under the current chapter.',
    category: 'structural',
    color: '#e1f5fe',
    icon: 'folder-tree',
    requiresTitle: true,
    requiresText: true,
    createsRecord: true,
    isAsync: true,
    orderIndex: 3,
  },
  {
    code: 'submodule_content',
    name: 'Define Submodule Content',
    description: 'Specify what to do with remaining text: keep as overview, title only, or create sub-module.',
    category: 'structural',
    color: '#f3e5f5',
    icon: 'layout',
    requiresTitle: false,
    requiresText: false,
    createsRecord: false,
    isAsync: false,
    orderIndex: 4,
  },

  // ---- CONTENT TAGS (Store in metadata) ----
  {
    code: 'definition',
    name: 'Definition',
    description: 'Mark text as a definition. Will appear in a dedicated "Definitions" section and be explained in narration.',
    category: 'content',
    color: '#e3f2fd',
    icon: 'book-open',
    requiresTitle: false,
    requiresText: true,
    createsRecord: false,
    isAsync: false,
    orderIndex: 10,
  },
  {
    code: 'formula',
    name: 'Formula',
    description: 'Mark text as a formula or equation. Will be preserved exactly as written in both screen and audio.',
    category: 'content',
    color: '#fff8e1',
    icon: 'calculator',
    requiresTitle: false,
    requiresText: true,
    createsRecord: false,
    isAsync: false,
    orderIndex: 11,
  },
  {
    code: 'process_step',
    name: 'Process Step',
    description: 'Mark text as a step in a process. Will be presented as numbered steps and walked through in narration.',
    category: 'content',
    color: '#f3e5f5',
    icon: 'list-ordered',
    requiresTitle: false,
    requiresText: true,
    createsRecord: false,
    isAsync: false,
    orderIndex: 12,
  },
  {
    code: 'key_point',
    name: 'Key Point',
    description: 'Mark text as an important point. Will be highlighted on screen and emphasized in narration.',
    category: 'content',
    color: '#fce4ec',
    icon: 'star',
    requiresTitle: false,
    requiresText: true,
    createsRecord: false,
    isAsync: false,
    orderIndex: 13,
  },
  {
    code: 'code_block',
    name: 'Code Block',
    description: 'Mark text as code or technical syntax. Will be displayed in monospace font.',
    category: 'content',
    color: '#eceff1',
    icon: 'code',
    requiresTitle: false,
    requiresText: true,
    createsRecord: false,
    isAsync: false,
    orderIndex: 14,
  },
  {
    code: 'exclude',
    name: 'Exclude',
    description: 'Exclude this text from the final output. Use for irrelevant content like page numbers or headers.',
    category: 'content',
    color: '#ffebee',
    icon: 'x-circle',
    requiresTitle: false,
    requiresText: true,
    createsRecord: false,
    isAsync: false,
    orderIndex: 15,
  },
  {
    code: 'narration_only',
    name: 'Narration Only',
    description: 'Include in audio narration but not on screen. Use for context, legal notes, or background info.',
    category: 'content',
    color: '#e0f7fa',
    icon: 'volume-2',
    requiresTitle: false,
    requiresText: true,
    createsRecord: false,
    isAsync: false,
    orderIndex: 16,
  },

  // ---- WORKFLOW TAGS (Control processing state) ----
  {
    code: 'accept',
    name: 'Accept',
    description: 'Accept the AI-proposed structure for this submodule.',
    category: 'workflow',
    color: '#e8f5e9',
    icon: 'check-circle',
    requiresTitle: false,
    requiresText: false,
    createsRecord: false,
    isAsync: false,
    orderIndex: 20,
  },
  {
    code: 'skip',
    name: 'Skip for Later',
    description: 'Skip this submodule for now and review later.',
    category: 'workflow',
    color: '#fff3e0',
    icon: 'clock',
    requiresTitle: false,
    requiresText: false,
    createsRecord: false,
    isAsync: false,
    orderIndex: 21,
  },
  {
    code: 'regenerate',
    name: 'Regenerate',
    description: 'Request AI to regenerate content for this submodule with optional feedback.',
    category: 'workflow',
    color: '#e3f2fd',
    icon: 'refresh-cw',
    requiresTitle: false,
    requiresText: false,
    createsRecord: false,
    isAsync: true,
    orderIndex: 22,
  },
  {
    code: 'reject',
    name: 'Reject',
    description: 'Reject this submodule entirely. Content will not be generated.',
    category: 'workflow',
    color: '#ffebee',
    icon: 'x-circle',
    requiresTitle: false,
    requiresText: false,
    createsRecord: false,
    isAsync: false,
    orderIndex: 23,
  },
];

async function seedTagTypes() {
  console.log('📋 Seeding tag types...');

  for (const tagType of tagTypes) {
    await prisma.tagType.upsert({
      where: { code: tagType.code },
      update: {
        name: tagType.name,
        description: tagType.description,
        category: tagType.category,
        color: tagType.color,
        icon: tagType.icon,
        requiresTitle: tagType.requiresTitle,
        requiresText: tagType.requiresText,
        createsRecord: tagType.createsRecord,
        isAsync: tagType.isAsync,
        orderIndex: tagType.orderIndex,
        isActive: true,
      },
      create: {
        code: tagType.code,
        name: tagType.name,
        description: tagType.description,
        category: tagType.category,
        color: tagType.color,
        icon: tagType.icon,
        requiresTitle: tagType.requiresTitle,
        requiresText: tagType.requiresText,
        createsRecord: tagType.createsRecord,
        isAsync: tagType.isAsync,
        orderIndex: tagType.orderIndex,
        isActive: true,
      },
    });
  }

  console.log(`✅ Upserted ${tagTypes.length} tag types`);
}

async function seedOrganizationAndUser() {
  // Create test organization
  const organization = await prisma.organization.upsert({
    where: { id: '123e4567-e89b-12d3-a456-426614174000' },
    update: {},
    create: {
      id: '123e4567-e89b-12d3-a456-426614174000',
      name: 'Test Organization',
      tier: 'mid',
      storageLimit: BigInt(10 * 1024 * 1024 * 1024), // 10GB
      storageUsed: BigInt(0),
      status: 'active',
    },
  });

  console.log('✅ Upserted organization:', organization.name, `(ID: ${organization.id})`);

  // Create test user
  const user = await prisma.user.upsert({
    where: { id: '123e4567-e89b-12d3-a456-426614174001' },
    update: {},
    create: {
      id: '123e4567-e89b-12d3-a456-426614174001',
      organizationId: '123e4567-e89b-12d3-a456-426614174000',
      email: 'test@example.com',
      passwordHash: 'dummy-hash-for-testing', // Not used in this service
      firstName: 'Test',
      lastName: 'User',
      role: 'admin',
      status: 'active',
    },
  });

  console.log('✅ Upserted user:', user.firstName, user.lastName, `(ID: ${user.id})`);
}

async function main() {
  console.log('🌱 Seeding database...');

  await seedTagTypes();
  await seedOrganizationAndUser();

  console.log('🎉 Seeding completed!');
}

main()
  .catch((e) => {
    console.error('❌ Seeding failed:', e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
