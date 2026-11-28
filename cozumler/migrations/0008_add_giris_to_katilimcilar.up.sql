-- 0008_add_giris_to_katilimcilar
-- This file runs inside one SQLite transaction.
ALTER TABLE katilimcilar ADD COLUMN giris_zamani TEXT;
