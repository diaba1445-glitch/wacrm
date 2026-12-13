-- Meta App Secret stored per WhatsApp config (AES-256-GCM encrypted with
-- ENCRYPTION_KEY, same as access_token). Used for webhook HMAC
-- verification when the META_APP_SECRET env var is not set, so operators
-- who cannot set env vars can still enable signature verification.
ALTER TABLE whatsapp_config ADD COLUMN IF NOT EXISTS app_secret_encrypted TEXT;
