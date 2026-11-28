-- 0006_add_rol_to_katilimcilar
-- This file runs inside one SQLite transaction.
ALTER TABLE katilimcilar ADD COLUMN rol TEXT NOT NULL DEFAULT 'katilimci';
