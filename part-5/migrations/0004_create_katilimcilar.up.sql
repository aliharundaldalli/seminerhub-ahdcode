-- 0004_create_katilimcilar
-- This file runs inside one SQLite transaction.
CREATE TABLE katilimcilar (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    public_id TEXT NOT NULL UNIQUE,
    ad_soyad TEXT NOT NULL,
    eposta TEXT NOT NULL UNIQUE,
    parola_hash TEXT NOT NULL
);
