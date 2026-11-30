-- 0001_create_seminerler
-- This file runs inside one SQLite transaction.
CREATE TABLE seminerler (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    baslik TEXT NOT NULL,
    tarih TEXT NOT NULL,
    konusmaci TEXT NOT NULL
);
