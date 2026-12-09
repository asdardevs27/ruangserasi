# PRD — Website POS Ruang Serasi

| | |
|---|---|
| **Produk** | Website POS & sewa baju Ruang Serasi |
| **Sumber** | *Susunan Website Ruang Serasi* (rancangan susunan sistem, 09/12/2026) |
| **Versi PRD** | 0.1 (draf) |
| **Tanggal** | 9 Desember 2026 |
| **Status** | Draf, menunggu konfirmasi pertanyaan terbuka (§11) |

---

## 1. Ringkasan

Ruang Serasi menyewakan baju adat/acara (baju bodo, jas, sarung, jilbab & manset). Saat ini pemesanan, jadwal ambil-kembali, pembayaran, dan pencatatan keuangan masih manual. Website ini menggabungkan **katalog online untuk customer** dan **panel admin (POS)** untuk mengelola satu siklus sewa penuh: pilih baju → order → bayar → ambil → kembali, plus pencatatan pengeluaran, stok, dan rekap bulanan.

Pembangunan dibagi tiga tahap: **(1) Inti toko** tanpa layanan berbayar, **(2) Rekap otomatis** dari data tahap 1, **(3) Otomatis & online** dengan WhatsApp API dan payment gateway.

## 2. Masalah & Tujuan

### Masalah
- Customer harus bertanya lewat chat untuk tahu model, ukuran, harga, dan ketersediaan tanggal.
- Risiko **double booking** karena jadwal sewa tidak tercatat terpusat.
- Kondisi baju saat diambil/dikembalikan tidak terdokumentasi, sehingga sengketa kerusakan sulit diselesaikan.
- Baju terlambat kembali tidak terpantau.
- Pendapatan, pengeluaran, dan laba tidak terekap rutin.

### Tujuan
| # | Tujuan | Indikator keberhasilan |
|---|---|---|
| G1 | Customer bisa memilih baju & cek tanggal kosong sendiri | ≥ 70% order masuk lewat form website dalam 3 bulan |
| G2 | Nol double booking | 0 bentrok jadwal per bulan |
| G3 | Setiap serah terima terdokumentasi foto | 100% order punya foto ambil & kembali |
| G4 | Keterlambatan terpantau | Dashboard menampilkan semua baju terlambat setiap hari |
| G5 | Laporan keuangan bulanan tanpa hitung manual | Rekap bulanan tersedia otomatis (tahap 2) |
| G6 | Mengurangi chat manual berulang | Konfirmasi & reminder terkirim otomatis (tahap 3) |

### Di luar cakupan (v1)
- Penjualan baju (hanya sewa).
- Aplikasi mobile native.
- Akun/login untuk customer (cek status cukup dengan nomor order).
- Multi-cabang.

## 3. Pengguna

| Peran | Kebutuhan utama | Akses |
|---|---|---|
| **Customer** | Melihat model, ukuran, harga, tanggal kosong; memesan; membayar; cek jadwal | Publik, tanpa login |
| **Admin / Pemilik** | Kelola katalog, order, jadwal, serah terima, pengeluaran, stok, rekap, pengaturan WA | Panel admin, wajib login |

## 4. Alur Utama (satu kali sewa)

```
Pilih baju ─► Isi form order ─► Pilih tanggal ─► Bayar ─► Ambil baju ─► Kembalikan
                 │                  │              │          │              │
            [Admin] Ada       [Cust] Konfirmasi  [Cust] Bukti  [Cust] Reminder  [Cust] Reminder
            order baru        order + jadwal     bayar diterima H-1 & hari H    H-1 & hari H kembali
                                               [Admin] Pembayaran            [Admin] Baju belum
                                               masuk                          kembali
```

| Langkah | Aksi | Notifikasi WA ke customer | Notifikasi WA ke admin |
|---|---|---|---|
| 1. Pilih baju | Lihat katalog model | — | — |
| 2. Isi form order | Nama, sosmed, WA, lokasi, waktu acara | — | Ada order baru |
| 3. Pilih tanggal | Tanggal ambil & kembali | Konfirmasi order + jadwal | — |
| 4. Bayar | VA atau QRIS (DP / lunas) | Bukti bayar diterima | Pembayaran masuk |
| 5. Ambil baju | Admin foto kondisi baju | Reminder H-1 & hari H ambil | — |
| 6. Kembalikan | Admin foto + catatan | Reminder H-1 & hari H kembali | Baju belum kembali (jika lewat jadwal) |

### Status order (usulan)
`Baru` → `Menunggu Bayar` → `DP` / `Lunas` → `Diambil` → `Dikembalikan` → `Selesai`
Cabang: `Terlambat` (lewat tanggal kembali dan belum diterima), `Dibatalkan`.

### Status baju (dari dokumen)
`Tersedia` · `Disewa` · `Laundry` — **berubah otomatis dari jadwal**:
- `Disewa` saat serah terima ambil dicatat.
- `Laundry` saat serah terima kembali dicatat, selama masa buffer laundry (lihat §11).
- `Tersedia` setelah masa laundry selesai atau ditandai selesai oleh admin.

## 5. Peta Halaman

### 5.1 Halaman customer (publik)
| Path | Halaman | Isi |
|---|---|---|
| `/` | Beranda & katalog | Semua model: foto, ukuran, harga sewa, status tersedia; filter kategori |
| `/baju/:slug` | Detail baju | Foto lengkap, ukuran, harga, kalender tanggal yang masih kosong, tombol pesan |
| `/order` | Form order | Nama, sosmed, WA, lokasi acara, waktu acara, tanggal ambil & kembali |
| `/bayar` | Pembayaran | Pilih VA bank atau QRIS; DP atau lunas |
| `/status` | Cek status order | Jadwal ambil & kembali berdasarkan nomor order |

### 5.2 Panel admin (login)
| Path | Halaman | Isi |
|---|---|---|
| `/admin` | Dashboard | Jadwal ambil & kembali hari ini, baju terlambat, order baru |
| `/admin/katalog` | Kelola katalog | Tambah, ubah, sembunyikan model |
| `/admin/order` | Order & jadwal | Daftar order, status bayar, kalender sewa |
| `/admin/serah-terima` | Serah terima | Upload foto saat ambil & kembali, catatan pengembalian |
| `/admin/pengeluaran` | Pengeluaran & stok | Catat belanja per kategori, jumlah stok |
| `/admin/rekap` | Rekap bulanan | Rata-rata sewa, pendapatan, pengeluaran, laba |
| `/admin/pengaturan` | Pengaturan WA | Isi pesan chatbot, nomor WA admin |

> Catatan dari dokumen sumber: alamat halaman dan nama penyedia layanan hanya contoh.

## 6. Kebutuhan Fungsional per Modul

Prioritas: **P0** wajib untuk rilis tahapnya, **P1** penting, **P2** bisa menyusul.

### 6.1 Katalog — Tahap 1
Halaman depan website; customer memilih model sebelum order.

| Data | Isi | Keterangan |
|---|---|---|
| Foto | Beberapa foto per model | Dari sesi foto katalog |
| Nama model | Misal: *Baju bodo hijau sutra* | |
| Kategori | Baju bodo, jas, sarung, jilbab & manset | Untuk filter |
| Ukuran | S, M, L, XL / custom | |
| Harga sewa | Per paket atau per hari | |
| Status | Tersedia / Disewa / Laundry | Otomatis dari jadwal |

| ID | Kebutuhan | Prio |
|---|---|---|
| KAT-1 | Customer melihat grid model dengan foto utama, nama, harga, ukuran, status | P0 |
| KAT-2 | Filter per kategori | P0 |
| KAT-3 | Detail baju: galeri foto, ukuran, harga, kalender ketersediaan | P0 |
| KAT-4 | Admin tambah/ubah model, upload banyak foto, atur urutan foto | P0 |
| KAT-5 | Admin sembunyikan model (tidak tampil di katalog, data tetap ada) | P0 |
| KAT-6 | Stok per ukuran (satu model bisa punya beberapa unit/ukuran) | P0 |
| KAT-7 | Harga per paket dan/atau per hari | P0 |
| KAT-8 | Pencarian nama model | P2 |

### 6.2 Form Order & Jadwal — Tahap 1
| ID | Kebutuhan | Prio |
|---|---|---|
| ORD-1 | Form: nama, akun sosmed, nomor WA, lokasi acara, waktu acara, tanggal ambil, tanggal kembali, model + ukuran | P0 |
| ORD-2 | Validasi: tanggal kembali ≥ tanggal ambil; nomor WA valid; tanggal tidak di masa lalu | P0 |
| ORD-3 | Cegah double booking: hanya tanggal yang unitnya kosong yang bisa dipilih; cek ulang di server saat submit | P0 |
| ORD-4 | Satu order bisa berisi lebih dari satu item (mis. baju bodo + sarung) | P1 |
| ORD-5 | Sistem membuat **nomor order** unik dan menampilkannya ke customer | P0 |
| ORD-6 | Hitung total otomatis (harga × durasi/paket) | P0 |
| ORD-7 | Admin: daftar order dengan filter status & status bayar | P0 |
| ORD-8 | Admin: kalender sewa (per hari/minggu) menampilkan ambil & kembali | P0 |
| ORD-9 | Admin dapat membuat order manual (walk-in / dari chat) dan membatalkan order | P0 |
| ORD-10 | Order yang belum dibayar dalam X jam otomatis dilepas agar tanggal tidak terkunci | P1 |
| ORD-11 | `/status`: customer cek jadwal & status dengan nomor order (+ 4 digit akhir WA untuk privasi) | P0 |

### 6.3 Pembayaran
| ID | Kebutuhan | Tahap | Prio |
|---|---|---|---|
| PAY-1 | Opsi DP atau lunas; nominal DP diatur admin | 1 | P0 |
| PAY-2 | Pembayaran manual: tampilkan rekening/QRIS statis; admin menandai DP/lunas dan nominal | 1 | P0 |
| PAY-3 | Customer dapat upload bukti transfer | 1 | P1 |
| PAY-4 | Pencatatan pelunasan sisa (mis. saat ambil baju) | 1 | P0 |
| PAY-5 | Integrasi payment gateway **VA bank & QRIS dinamis** (Midtrans / Xendit) | 3 | P0 |
| PAY-6 | Status bayar berubah otomatis via webhook gateway | 3 | P0 |

### 6.4 Serah Terima — Tahap 1
| ID | Kebutuhan | Prio |
|---|---|---|
| SRT-1 | Saat **ambil**: admin upload foto kondisi baju (bisa dari kamera HP), tandai diambil → status baju `Disewa` | P0 |
| SRT-2 | Saat **kembali**: admin upload foto + catatan pengembalian (kerusakan, kekurangan item) → status baju `Laundry` | P0 |
| SRT-3 | Foto ambil & kembali tampil berdampingan untuk perbandingan | P1 |
| SRT-4 | Catat denda/biaya kerusakan atau keterlambatan (jika kebijakan ada) | P1 |
| SRT-5 | Tandai laundry selesai → `Tersedia` | P0 |
| SRT-6 | Halaman serah terima nyaman dipakai di HP (mobile-first) | P0 |

### 6.5 Pengeluaran & Stok — Tahap 1
| ID | Kebutuhan | Prio |
|---|---|---|
| EXP-1 | Catat pengeluaran: tanggal, kategori, deskripsi, nominal, foto nota (opsional) | P0 |
| EXP-2 | Kategori pengeluaran dapat dikelola (mis. laundry, jahit/perbaikan, beli baju baru, operasional, iklan) | P0 |
| EXP-3 | Catat jumlah stok (unit baju per model/ukuran, dan/atau barang pendukung) | P0 |
| EXP-4 | Riwayat perubahan stok (tambah/kurang + alasan) | P1 |

### 6.6 Dashboard Admin — Tahap 1
| ID | Kebutuhan | Prio |
|---|---|---|
| DSH-1 | Jadwal ambil hari ini | P0 |
| DSH-2 | Jadwal kembali hari ini | P0 |
| DSH-3 | Daftar baju terlambat (lewat tanggal kembali, belum serah terima kembali) | P0 |
| DSH-4 | Order baru / menunggu konfirmasi bayar | P0 |
| DSH-5 | Tombol cepat "Chat WA" ke customer (link `wa.me`) | P1 |

### 6.7 Rekap Bulanan — Tahap 2
Semua dihitung dari data tahap 1, tanpa input tambahan.

| ID | Kebutuhan | Prio |
|---|---|---|
| RKP-1 | Pendapatan per bulan (dari pembayaran tercatat) | P0 |
| RKP-2 | Pengeluaran per bulan per kategori | P0 |
| RKP-3 | Laba = pendapatan − pengeluaran | P0 |
| RKP-4 | Rata-rata penyewaan (jumlah order & nilai rata-rata per order) | P0 |
| RKP-5 | Model terlaris | P0 |
| RKP-6 | Sisa stok | P0 |
| RKP-7 | Pilih bulan & bandingkan dengan bulan sebelumnya | P1 |
| RKP-8 | Ekspor ke Excel/PDF | P2 |

### 6.8 Notifikasi & Chatbot WA — Tahap 3
Via penyedia WA API (Fonnte / Wablas).

| ID | Pemicu | Penerima | Prio |
|---|---|---|---|
| WA-1 | Order baru masuk | Admin | P0 |
| WA-2 | Order dikonfirmasi + jadwal | Customer | P0 |
| WA-3 | Pembayaran diterima | Customer | P0 |
| WA-4 | Pembayaran masuk | Admin | P0 |
| WA-5 | Reminder H-1 & hari H ambil | Customer | P0 |
| WA-6 | Reminder H-1 & hari H kembali | Customer | P0 |
| WA-7 | Baju belum kembali (lewat jadwal) | Admin | P0 |
| WA-8 | Admin mengubah isi template pesan (dengan variabel `{nama}`, `{no_order}`, `{tanggal_ambil}`, dst.) dan nomor WA admin di `/admin/pengaturan` | — | P0 |
| WA-9 | Chatbot balasan otomatis untuk pertanyaan umum (katalog, cara order, cek status) | Customer | P1 |
| WA-10 | Log pengiriman pesan (terkirim / gagal) | Admin | P1 |

> Sebelum tahap 3, notifikasi digantikan tombol `wa.me` berisi pesan siap kirim (DSH-5) agar admin tetap bisa mengirim manual dengan satu klik.

## 7. Model Data (usulan)

| Entitas | Field utama |
|---|---|
| **Kategori** | id, nama |
| **Model** | id, slug, nama, kategori_id, deskripsi, harga_paket, harga_harian, tampil (bool), foto[] |
| **Unit** | id, model_id, ukuran, kode_unit, status (tersedia/disewa/laundry/nonaktif) |
| **Customer** | id, nama, sosmed, no_wa |
| **Order** | id, no_order, customer_id, lokasi_acara, waktu_acara, tgl_ambil, tgl_kembali, total, status, catatan |
| **OrderItem** | id, order_id, unit_id, harga |
| **Pembayaran** | id, order_id, jenis (DP/pelunasan), metode (manual/VA/QRIS), nominal, bukti, status, ref_gateway, dibayar_pada |
| **SerahTerima** | id, order_id, jenis (ambil/kembali), foto[], catatan, denda, oleh_admin, waktu |
| **Pengeluaran** | id, tanggal, kategori, deskripsi, nominal, foto_nota |
| **MutasiStok** | id, item/unit, jumlah, alasan, tanggal |
| **Pengaturan** | no_wa_admin, nominal/persen DP, buffer laundry, rekening, template_pesan[] |
| **LogNotifikasi** | id, order_id, tujuan, template, status, waktu |
| **Admin** | id, nama, email, password_hash |

**Aturan ketersediaan:** sebuah unit dianggap terpakai pada rentang `[tgl_ambil, tgl_kembali + buffer_laundry]` untuk setiap order yang belum dibatalkan.

## 8. Kebutuhan Non-Fungsional

| Area | Kebutuhan |
|---|---|
| Perangkat | Mobile-first: mayoritas customer dari HP; admin memakai HP untuk foto serah terima |
| Kinerja | Halaman katalog termuat < 3 detik di 4G; foto dikompresi & di-resize otomatis |
| Keamanan | Panel admin dengan login & sesi aman; halaman `/status` tidak membocorkan data customer lain; webhook gateway diverifikasi signature |
| Privasi | Nomor WA & data customer hanya terlihat admin |
| Bahasa | Bahasa Indonesia; format Rupiah & tanggal Indonesia; zona waktu WITA |
| Keandalan | Backup database harian; foto disimpan di object storage |
| Biaya | Tahap 1–2 tanpa layanan pihak ketiga berbayar (selain hosting) |

## 9. Tahapan Rilis

| Tahap | Nama | Cakupan | Ketergantungan |
|---|---|---|---|
| **1** | Inti toko | Katalog & detail baju · Form order & jadwal · Serah terima + foto · Pengeluaran & stok · Dashboard · Pembayaran manual · Cek status | Hosting saja |
| **2** | Rekap otomatis | Rata-rata penyewaan · Pendapatan & laba · Model terlaris · Sisa stok | Data tahap 1 |
| **3** | Otomatis & online | Chatbot & notifikasi WA (Fonnte/Wablas) · Pembayaran VA/QRIS (Midtrans/Xendit) | Akun & biaya layanan pihak ketiga |

## 10. Asumsi

1. Satu toko, satu atau beberapa admin dengan hak akses sama.
2. Stok dilacak per **unit fisik** (model + ukuran) agar ketersediaan per tanggal akurat.
3. Sebelum tahap 3, pembayaran dicatat manual oleh admin.
4. "Status otomatis dari jadwal" diterapkan berdasarkan pencatatan serah terima, dengan buffer laundry setelah kembali.
5. Isi halaman dan penyedia layanan dalam dokumen sumber hanya contoh dan bisa diganti.

## 11. Pertanyaan Terbuka

| # | Pertanyaan | Dampak |
|---|---|---|
| Q1 | Berapa nominal/persen DP, dan kapan pelunasan wajib (saat ambil)? | PAY-1, PAY-4 |
| Q2 | Apakah ada **deposit/jaminan** (uang atau KTP) saat ambil baju? | Model data, serah terima |
| Q3 | Kebijakan **denda** keterlambatan & kerusakan? | SRT-4, rekap |
| Q4 | Berapa hari buffer laundry setelah baju kembali? | Aturan ketersediaan |
| Q5 | Definisi "paket": apa isinya dan berapa hari? | Perhitungan harga |
| Q6 | Ukuran "custom": apakah ada jasa jahit/penyesuaian dan biayanya? | Form order |
| Q7 | Apakah order dari website perlu disetujui admin dulu sebelum customer membayar? | Alur status |
| Q8 | "Stok" di modul pengeluaran: unit baju, barang pendukung (aksesori, hanger, plastik), atau keduanya? | EXP-3 |
| Q9 | Apakah ada layanan antar-jemput baju ke lokasi acara? (form mencatat lokasi acara) | Ongkir, jadwal |
| Q10 | Berapa jumlah admin, dan perlu pembedaan peran (pemilik vs staf)? | Hak akses |
| Q11 | Domain & hosting yang akan dipakai? | Infrastruktur |
