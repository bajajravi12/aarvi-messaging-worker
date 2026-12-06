-- One-time indexes for chat-list, unread, idempotency, typing and sync lookups.
-- Existing indexes from migration 0002 remain unchanged.
CREATE INDEX IF NOT EXISTS idx_messages_chat_updated
  ON messages(chat_id, updated_at);

CREATE INDEX IF NOT EXISTS idx_messages_chat_sender_status
  ON messages(chat_id, sender_id, status);

CREATE INDEX IF NOT EXISTS idx_messages_chat_status_sender
  ON messages(chat_id, status, sender_id);

CREATE INDEX IF NOT EXISTS idx_messages_client_sender
  ON messages(client_msg_id, sender_id);

CREATE INDEX IF NOT EXISTS idx_chat_members_user_id_chat_id
  ON chat_members(user_id, chat_id);

CREATE INDEX IF NOT EXISTS idx_typing_chat_expires
  ON typing_status(chat_id, expires_at);

CREATE INDEX IF NOT EXISTS idx_push_subscriptions_user
  ON push_subscriptions(user_id);
