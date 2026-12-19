-- Runs on every startup before the question files (see DataSeeder).
-- Small fixes that Hibernate's ddl-auto=update can't make on an existing
-- database. Every statement here must be safe to run again and again.

-- Sign-in without an email (Discord phone-only accounts, private GitHub
-- emails, etc.). Hibernate never drops a NOT NULL on its own.
-- Already-nullable columns are left as they are.
ALTER TABLE users ALTER COLUMN email DROP NOT NULL;

-- Hibernate created the question text columns as varchar(255), which is too
-- short for longer explanations and code. varchar -> text is instant in
-- Postgres (no table rewrite) and a no-op once they're already text.
ALTER TABLE questions
    ALTER COLUMN prompt_md TYPE text,
    ALTER COLUMN code_snippet TYPE text,
    ALTER COLUMN explanation_md TYPE text;
ALTER TABLE question_options ALTER COLUMN label TYPE text;

-- The question files upsert with ON CONFLICT (slug) and
-- ON CONFLICT (question_id, option_key), which need matching unique indexes.
-- Older Hibernate-created tables may be missing them (README used to say to
-- add these by hand). Only create them if no such unique index exists yet.
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_index i
        JOIN pg_class t ON t.oid = i.indrelid
        WHERE t.relname = 'questions'
          AND i.indisunique
          AND i.indnatts = 1
          AND (SELECT array_agg(a.attname::text ORDER BY a.attname)
               FROM pg_attribute a
               WHERE a.attrelid = t.oid AND a.attnum = ANY (i.indkey)) = ARRAY['slug']
    ) THEN
        CREATE UNIQUE INDEX uq_questions_slug ON questions (slug);
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM pg_index i
        JOIN pg_class t ON t.oid = i.indrelid
        WHERE t.relname = 'question_options'
          AND i.indisunique
          AND i.indnatts = 2
          AND (SELECT array_agg(a.attname::text ORDER BY a.attname)
               FROM pg_attribute a
               WHERE a.attrelid = t.oid AND a.attnum = ANY (i.indkey)) = ARRAY['option_key', 'question_id']
    ) THEN
        CREATE UNIQUE INDEX uq_question_options_key ON question_options (question_id, option_key);
    END IF;
END $$;
