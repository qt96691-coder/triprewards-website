CREATE TABLE IF NOT EXISTS rewards_members (
  identity_user_id TEXT PRIMARY KEY,
  email TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS rewards_points_accounts (
  identity_user_id TEXT PRIMARY KEY REFERENCES rewards_members(identity_user_id) ON DELETE CASCADE,
  balance BIGINT NOT NULL DEFAULT 0 CHECK (balance >= 0),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS rewards_points_ledger (
  id BIGSERIAL PRIMARY KEY,
  identity_user_id TEXT NOT NULL REFERENCES rewards_members(identity_user_id) ON DELETE CASCADE,
  delta BIGINT NOT NULL CHECK (delta <> 0),
  reason TEXT NOT NULL,
  actor_identity_user_id TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS rewards_ledger_member_created_idx ON rewards_points_ledger(identity_user_id, created_at DESC);
CREATE TABLE IF NOT EXISTS rewards_catalogue (
  id BIGSERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  points_cost BIGINT NOT NULL CHECK (points_cost > 0),
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
