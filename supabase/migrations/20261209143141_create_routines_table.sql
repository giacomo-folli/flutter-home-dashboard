/*
# Create routines table (single-tenant, no auth)

1. Purpose
- Stores simple time-based automations ("routines") for the smart home app,
  e.g. turning off all lights at midnight.

2. New Tables
- `routines`
  - `id` (uuid, primary key, auto-generated)
  - `name` (text, not null) - display name, e.g. "Nightly lights off"
  - `time_of_day` (text, not null) - 24h "HH:mm" local time when the routine runs
  - `action` (text, not null) - either "turn_on" or "turn_off"
  - `target` (text, not null, default "lights") - either "lights" (light devices only) or "everything" (all devices)
  - `enabled` (boolean, not null, default true) - routines can be paused without deleting
  - `created_at` (timestamp with time zone, default now())

3. Security
- Enable RLS on `routines`.
- Grant SELECT/INSERT/UPDATE/DELETE to `anon` and `authenticated` because this is a
  single-tenant app with no sign-in: the data is intentionally shared across all
  visitors of this one instance, so policies use `USING (true)` / `WITH CHECK (true)`.
- Four separate policies (select/insert/update/delete) rather than FOR ALL.
*/

CREATE TABLE IF NOT EXISTS routines (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  time_of_day text NOT NULL,
  action text NOT NULL CHECK (action IN ('turn_on', 'turn_off')),
  target text NOT NULL DEFAULT 'lights' CHECK (target IN ('lights', 'everything')),
  enabled boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE routines ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE, DELETE ON routines TO anon, authenticated;

DROP POLICY IF EXISTS "anon_select_routines" ON routines;
CREATE POLICY "anon_select_routines" ON routines
FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "anon_insert_routines" ON routines;
CREATE POLICY "anon_insert_routines" ON routines
FOR INSERT TO anon, authenticated WITH CHECK (true);

DROP POLICY IF EXISTS "anon_update_routines" ON routines;
CREATE POLICY "anon_update_routines" ON routines
FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "anon_delete_routines" ON routines;
CREATE POLICY "anon_delete_routines" ON routines
FOR DELETE TO anon, authenticated USING (true);
