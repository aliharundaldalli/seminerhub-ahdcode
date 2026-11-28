-- 0002_seed_seminerler
-- This file runs inside one SQLite transaction.
INSERT INTO seminerler (baslik, tarih, konusmaci) VALUES
    ('AhdCode ile Web''e Giriş', '10 Aralık', 'Ali Yılmaz'),
    ('Veritabanı Temelleri', '17 Aralık', 'Ayşe Demir'),
    ('Güvenli Formlar', '24 Aralık', 'Mert Kaya');
