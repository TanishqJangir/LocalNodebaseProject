-- Remove GOOGLE_SHEETS_TRIGGER from NodeType enum
-- PostgreSQL does not support DROP VALUE on an enum, so we recreate the type.

-- Step 1: Delete any nodes that use the removed type (safe for dev)
DELETE FROM "Node" WHERE "type" = 'GOOGLE_SHEETS_TRIGGER';

-- Step 2: Create a new enum without GOOGLE_SHEETS_TRIGGER
CREATE TYPE "NodeType_new" AS ENUM (
  'INITIAL',
  'MANUAL_TRIGGER',
  'HTTP_REQUEST',
  'GOOGLE_FORM_TRIGGER',
  'STRIPE_TRIGGER',
  'ANTHROPIC',
  'OPENAI',
  'GEMINI',
  'DISCORD',
  'SLACK',
  'GOOGLE_SHEETS'
);

-- Step 3: Migrate the column to the new type
ALTER TABLE "Node" ALTER COLUMN "type" TYPE "NodeType_new" USING "type"::text::"NodeType_new";

-- Step 4: Drop the old enum and rename the new one
DROP TYPE "NodeType";
ALTER TYPE "NodeType_new" RENAME TO "NodeType";
