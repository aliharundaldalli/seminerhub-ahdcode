-- 0005_add_seminer_to_katilimcilar
-- This file runs inside one SQLite transaction.
ALTER TABLE katilimcilar ADD COLUMN seminer_id INTEGER REFERENCES seminerler(id);
