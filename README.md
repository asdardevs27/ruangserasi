# Ruang Serasi

Website POS dan sewa baju Ruang Serasi: katalog untuk customer dan panel admin.
Kebutuhan produk ada di [PRD.md](PRD.md); panduan visual ada di [design.md](design.md).

| Bagian | Teknologi | Port |
|---|---|---|
| `backend/` | Go 1.26+, chi, MySQL driver, goose (migrasi) | 8080 |
| `frontend/` | Next.js 16 (App Router, Cache Components), React 19, Tailwind CSS 4 | 3000 |
| Database | MySQL 8 (container Podman `mysql-viano`, port host 3307) | 3307 |

## Persiapan

Butuh Go ≥ 1.26, Node ≥ 20, dan container MySQL yang berjalan.

```bash
podman start mysql-viano   # jika container belum jalan
```

Database `ruangserasi` dan user `ruangserasi` sudah dibuat di container tersebut. Untuk mesin baru:

```sql
CREATE DATABASE ruangserasi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'ruangserasi'@'%' IDENTIFIED BY '<password>';
GRANT ALL PRIVILEGES ON ruangserasi.* TO 'ruangserasi'@'%';
```

Salin file env lalu isi password:

```bash
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env.local
make install
```

## Menjalankan

```bash
make dev-api   # terminal 1: API di http://localhost:8080 (otomatis migrate up)
make seed      # sekali saja: isi data contoh
make dev-web   # terminal 2: web di http://localhost:3000
```

`make help` menampilkan semua perintah (migrate, build, test, lint).

## Struktur

```
backend/
  cmd/api/            entrypoint: serve | migrate <up|down|status|reset> | seed
  internal/config/    konfigurasi dari env / .env
  internal/database/  koneksi MySQL (zona waktu WITA) & runner migrasi
  internal/httpx/     helper JSON, error, CORS
  internal/server/    router & middleware
  internal/catalog/   modul katalog (contoh pola modul: repository + handler)
  migrations/         file SQL goose, di-embed ke binary
  seeds/dev.sql       data contoh development
frontend/
  src/app/(site)/     halaman customer: /, /baju/[slug], /order, /bayar, /status
  src/app/admin/      panel admin: dashboard, katalog, order, serah-terima, pengeluaran, rekap, pengaturan
  src/components/     komponen UI (kartu baju, badge status, header)
  src/lib/api.ts      klien API (hanya dipakai di server)
```

## API

| Method | Path | Keterangan |
|---|---|---|
| GET | `/healthz` | Status API & database |
| GET | `/api/v1/categories` | Daftar kategori |
| GET | `/api/v1/products?category=<slug>` | Model yang tampil di katalog, beserta status ketersediaan |
| GET | `/api/v1/products/{slug}` | Detail model |

Respons sukses berbentuk `{"data": ...}`; respons gagal `{"error": "pesan"}`.

## Konvensi

- Uang disimpan sebagai Rupiah utuh (`BIGINT`), tanpa desimal.
- Waktu memakai zona WITA (`Asia/Makassar`).
- Status baju di katalog dihitung dari unit: ada unit `available` → Tersedia, selain itu Disewa / Laundry.
- Modul baru di backend mengikuti pola `internal/catalog`: satu paket berisi repository + handler, lalu didaftarkan di `internal/server/server.go`.
- Migrasi baru: tambahkan `backend/migrations/0000N_nama.sql` dengan blok `-- +goose Up` / `-- +goose Down`.
- Next.js 16 memakai Cache Components: data runtime (`params`, `searchParams`, fetch tanpa cache) harus dibaca di dalam `<Suspense>`. Baca `frontend/node_modules/next/dist/docs/` sebelum memakai API Next.

## Status

Tahap 1 (PRD §9). Sudah: skema database lengkap, katalog publik (API + halaman), kerangka semua halaman.
Berikutnya: login admin, CRUD katalog dan upload foto, form order dengan cek bentrok tanggal, serah terima, pengeluaran.
