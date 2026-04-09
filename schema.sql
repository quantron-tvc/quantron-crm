-- ============================================================
-- Quantron CRM – Schema
-- Run this FIRST in the new Supabase SQL Editor,
-- then run seed.sql to populate with dummy data.
-- ============================================================

-- ── accounts ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS accounts (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title             TEXT,
  segment           TEXT,
  region            TEXT,
  status            TEXT,
  owner             TEXT,
  contact           TEXT,
  products_interest TEXT,
  fleet_size        INTEGER,
  created_at        TIMESTAMPTZ DEFAULT NOW()
);

-- ── deals ─────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS deals (
  id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title            TEXT,
  company          TEXT,
  account_id       UUID REFERENCES accounts(id) ON DELETE SET NULL,
  stage            TEXT,
  product          TEXT,
  region           TEXT,
  value            NUMERIC,
  close_date       DATE,
  owner            TEXT,
  units            INTEGER,
  next_action      TEXT,
  next_action_date DATE,
  notes            TEXT,
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- ── activity_log ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS activity_log (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title         TEXT,
  activity_type TEXT,
  related_deal  TEXT,
  deal_id       UUID REFERENCES deals(id) ON DELETE SET NULL,
  account_id    UUID REFERENCES accounts(id) ON DELETE SET NULL,
  notes         TEXT,
  created_at    TIMESTAMPTZ DEFAULT NOW()
);

-- ── Row Level Security (allow anon read/write for CRM use) ────
ALTER TABLE accounts     ENABLE ROW LEVEL SECURITY;
ALTER TABLE deals        ENABLE ROW LEVEL SECURITY;
ALTER TABLE activity_log ENABLE ROW LEVEL SECURITY;

CREATE POLICY "anon full access" ON accounts     FOR ALL TO anon USING (true) WITH CHECK (true);
CREATE POLICY "anon full access" ON deals        FOR ALL TO anon USING (true) WITH CHECK (true);
CREATE POLICY "anon full access" ON activity_log FOR ALL TO anon USING (true) WITH CHECK (true);
