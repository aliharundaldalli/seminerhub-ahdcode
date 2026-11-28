-- 0007_create_anketler
-- This file runs inside one SQLite transaction.
CREATE TABLE anketler (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    katilimci_id INTEGER NOT NULL UNIQUE REFERENCES katilimcilar(id),
    puan INTEGER NOT NULL CHECK (puan BETWEEN 1 AND 5),
    yorum TEXT NOT NULL DEFAULT ''
);
