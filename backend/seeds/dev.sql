-- Data contoh untuk development saja. Jangan dijalankan di production.
-- Jalankan: make seed (dari root project)

INSERT INTO products (category_id, name, slug, description, price_package, package_days, price_daily, is_visible)
SELECT c.id, v.name, v.slug, v.description, v.price_package, v.package_days, v.price_daily, TRUE
FROM (
    SELECT 'baju-bodo' cat, 'Baju Bodo Hijau Sutra' name, 'baju-bodo-hijau-sutra' slug,
           'Baju bodo sutra hijau zamrud lengkap dengan sarung songket.' description,
           350000 price_package, 3 package_days, 150000 price_daily
    UNION ALL SELECT 'baju-bodo', 'Baju Bodo Merah Marun', 'baju-bodo-merah-marun',
           'Baju bodo marun klasik untuk akad dan mappacci.', 300000, 3, 125000
    UNION ALL SELECT 'jas', 'Jas Tutup Krem', 'jas-tutup-krem',
           'Jas tutup warna krem dengan kancing emas.', 250000, 3, 100000
    UNION ALL SELECT 'sarung', 'Sarung Sutra Bugis Emas', 'sarung-sutra-bugis-emas',
           'Sarung sutra Bugis motif kotak benang emas.', 150000, 3, 60000
    UNION ALL SELECT 'jilbab-manset', 'Set Jilbab & Manset Gading', 'set-jilbab-manset-gading',
           'Jilbab satin dan manset warna gading.', 75000, 3, 30000
) v
JOIN categories c ON c.slug = v.cat
ON DUPLICATE KEY UPDATE name = VALUES(name);

INSERT IGNORE INTO units (product_id, code, size, status)
SELECT p.id, v.code, v.size, v.status
FROM (
    SELECT 'baju-bodo-hijau-sutra' slug, 'BBH-S-01' code, 'S' size, 'available' status
    UNION ALL SELECT 'baju-bodo-hijau-sutra', 'BBH-M-01', 'M', 'rented'
    UNION ALL SELECT 'baju-bodo-hijau-sutra', 'BBH-L-01', 'L', 'available'
    UNION ALL SELECT 'baju-bodo-merah-marun', 'BBM-M-01', 'M', 'rented'
    UNION ALL SELECT 'jas-tutup-krem',        'JTK-L-01', 'L', 'laundry'
    UNION ALL SELECT 'jas-tutup-krem',        'JTK-XL-01', 'XL', 'laundry'
    UNION ALL SELECT 'sarung-sutra-bugis-emas', 'SSE-AS-01', 'All size', 'available'
    UNION ALL SELECT 'set-jilbab-manset-gading', 'JMG-AS-01', 'All size', 'available'
) v
JOIN products p ON p.slug = v.slug;
