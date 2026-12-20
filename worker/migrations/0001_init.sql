CREATE TABLE IF NOT EXISTS push_subscriptions (
 id TEXT PRIMARY KEY, user_id TEXT NOT NULL, endpoint TEXT NOT NULL UNIQUE,
 subscription_json TEXT NOT NULL, created_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_push_subscriptions_user ON push_subscriptions(user_id);
CREATE TABLE IF NOT EXISTS reminders (
 id TEXT NOT NULL, user_id TEXT NOT NULL, title TEXT NOT NULL,
 due_at INTEGER NOT NULL, sent_at INTEGER, created_at INTEGER NOT NULL,
 PRIMARY KEY (id, user_id)
);
CREATE INDEX IF NOT EXISTS idx_reminders_due ON reminders(sent_at, due_at);
