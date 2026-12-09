-- +goose Up
-- Data acuan yang dibutuhkan aplikasi di semua lingkungan.

INSERT INTO categories (name, slug, sort_order) VALUES
    ('Baju Bodo',         'baju-bodo',     1),
    ('Jas',               'jas',           2),
    ('Sarung',            'sarung',        3),
    ('Jilbab & Manset',   'jilbab-manset', 4);

INSERT INTO expense_categories (name) VALUES
    ('Laundry'), ('Jahit & perbaikan'), ('Beli baju baru'), ('Aksesori & perlengkapan'),
    ('Operasional'), ('Iklan & promosi'), ('Lainnya');

-- Nilai awal; ubah lewat /admin/pengaturan. Lihat PRD §11 (Q1, Q4).
INSERT INTO settings (`key`, value) VALUES
    ('admin_whatsapp',        ''),
    ('dp_percent',            '50'),
    ('laundry_buffer_days',   '1'),
    ('payment_expiry_hours',  '24'),
    ('bank_accounts',         '[]');

INSERT INTO message_templates (code, name, recipient, body) VALUES
    ('order_new_admin',        'Order baru',                 'admin',
     'Order baru {no_order} dari {nama} ({whatsapp}). Ambil {tanggal_ambil}, kembali {tanggal_kembali}. Total {total}.'),
    ('order_confirmed',        'Konfirmasi order + jadwal',  'customer',
     'Halo Kak {nama}, order {no_order} sudah kami terima. Jadwal ambil {tanggal_ambil}, kembali {tanggal_kembali}. Total {total}. Terima kasih sudah memilih Ruang Serasi.'),
    ('payment_received',       'Bukti bayar diterima',       'customer',
     'Halo Kak {nama}, pembayaran {jumlah} untuk order {no_order} sudah kami terima.'),
    ('payment_received_admin', 'Pembayaran masuk',           'admin',
     'Pembayaran {jumlah} masuk untuk order {no_order} ({nama}).'),
    ('pickup_reminder',        'Reminder ambil',             'customer',
     'Halo Kak {nama}, pengingat: baju order {no_order} dapat diambil pada {tanggal_ambil}.'),
    ('return_reminder',        'Reminder kembali',           'customer',
     'Halo Kak {nama}, pengingat: baju order {no_order} dikembalikan pada {tanggal_kembali}. Terima kasih.'),
    ('overdue_admin',          'Baju belum kembali',         'admin',
     'Order {no_order} ({nama}, {whatsapp}) belum kembali. Jadwal kembali {tanggal_kembali}.');

-- +goose Down
DELETE FROM message_templates;
DELETE FROM settings;
DELETE FROM expense_categories;
DELETE FROM categories;
