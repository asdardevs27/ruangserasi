# Design System — Ruang Serasi

Panduan visual untuk website Ruang Serasi (halaman customer & panel admin). Semua keputusan di sini diturunkan dari logo resmi (`WhatsApp Image 2026-12-09 at 21.20.00.jpeg`) dan dipakai bersama [PRD.md](PRD.md).

---

## 1. Karakter Brand

Logo menampilkan logotype **"Ruang SERASI"** berwarna taupe hangat di atas kertas krem, dikelilingi relief bunga timbul (*emboss*) putih yang samar. Kesannya:

| Kata kunci | Artinya di UI |
|---|---|
| **Anggun** | Serif kontras tinggi untuk judul, banyak ruang kosong, tidak ramai |
| **Lembut & hangat** | Palet krem–taupe, tanpa hitam pekat dan tanpa warna neon |
| **Taktil / premium** | Bayangan halus seperti kertas timbul, tekstur kertas tipis, garis tipis |
| **Feminin & seremonial** | Motif bunga sebagai ornamen, foto baju jadi tokoh utama |

Prinsip: **foto baju adalah warna utama halaman.** UI cukup netral dan hangat agar warna kain (hijau sutra, merah bodo, emas) tampil menonjol.

## 2. Logo

| Elemen | Pengamatan |
|---|---|
| "Ruang" | Serif transisional, huruf kecil, ukuran ±40% dari "SERASI", rata kiri di atas "S" |
| "SERASI" | Kapital serif kontras tinggi (flared), huruf **A** bergaya dengan sapuan/ekor dekoratif |
| Warna | Taupe `#A08E80`, bayangan dalam `#796B60` (efek emboss) |
| Latar | Krem kertas `#FCF7F4` dengan relief bunga `#EDE5E2` |

### Aturan pakai
- **Jangan menyusun ulang logo dengan font.** Selalu pakai file gambar. Minta ke klien: SVG / PNG transparan versi **taupe**, **putih**, dan **gelap** (`#3B322C`).
- Area bebas minimum = tinggi huruf "R" pada "Ruang" di semua sisi.
- Ukuran minimum: lebar 120 px (header mobile), 160 px (header desktop).
- Di header: logo versi datar (tanpa emboss). Efek emboss hanya untuk hero/splash/halaman login admin.
- Favicon / ikon aplikasi: monogram **"RS"** atau huruf **A** bergaya dari "SERASI", taupe di atas krem.
- Jangan: mengubah warna ke warna cerah, memberi outline, memutar, meregangkan, atau menaruh di atas foto ramai tanpa scrim.

## 3. Warna

### 3.1 Palet brand (dari logo)
| Token | Hex | Sumber / pemakaian |
|---|---|---|
| `--rs-cream-50` | `#FFFCFA` | Permukaan kartu, modal |
| `--rs-cream-100` | `#FCF7F4` | **Latar utama halaman** (kertas logo) |
| `--rs-cream-200` | `#F5EEEA` | Latar section selang-seling, hover baris tabel |
| `--rs-cream-300` | `#EDE5E2` | Relief bunga; border, divider |
| `--rs-taupe-300` | `#CFC2B8` | Border input, garis ornamen |
| `--rs-taupe-400` | `#AF9C8E` | Ikon non-aktif, placeholder dekoratif |
| `--rs-taupe-500` | `#A08E80` | **Warna logo.** Aksen, ornamen, teks besar ≥ 24 px saja |
| `--rs-taupe-600` | `#8A7A6E` | Teks sekunder besar, ikon |
| `--rs-taupe-700` | `#7A6A5E` | **Primary** (tombol, link) — 5.2:1 terhadap putih |
| `--rs-taupe-800` | `#6B5C51` | Primary hover / pressed |
| `--rs-taupe-900` | `#5E524A` | Teks sekunder (body) |
| `--rs-ink` | `#3B322C` | **Teks utama**, logo versi gelap |

### 3.2 Warna status (diselaraskan ke nada hangat)
| Status | Teks / ikon | Latar badge | Pemakaian |
|---|---|---|---|
| **Tersedia** / sukses | `#4E7A5E` (sage) | `#E7F0EA` | Baju tersedia, lunas, selesai |
| **Disewa** / info | `#9E5B66` (dusty rose) | `#F6E6E8` | Baju sedang disewa, order aktif |
| **Laundry** / peringatan | `#8C6A2E` (muted gold) | `#F7EDD9` | Laundry, menunggu bayar, DP |
| **Terlambat** / error | `#A8473F` (terracotta) | `#F8E3E0` | Terlambat, gagal bayar, validasi error |
| Netral | `#5E524A` | `#F5EEEA` | Draf, dibatalkan, disembunyikan |

### 3.3 Aksesibilitas kontras (terhadap `#FCF7F4`)
| Warna | Rasio | Boleh untuk |
|---|---|---|
| `#3B322C` ink | 11.8:1 | Semua teks |
| `#5E524A` taupe-900 | 7.1:1 | Semua teks |
| `#7A6A5E` taupe-700 | 4.9:1 | Teks normal, tombol |
| `#8A7A6E` taupe-600 | 3.9:1 | Teks ≥ 18.5 px bold / 24 px, ikon |
| `#A08E80` taupe-500 | 3.0:1 | **Hanya** teks ≥ 24 px, ornamen, logo |
| Warna status (teks) | 4.6–5.4:1 | Teks badge & pesan |

Status tidak boleh dibedakan hanya dengan warna: selalu sertakan label teks (dan ikon bila perlu).

## 4. Tipografi

| Peran | Font | Alasan |
|---|---|---|
| **Display / judul** | **Cormorant Garamond** (500, 600) | Serif kontras tinggi yang anggun, mirip karakter "Ruang" & "SERASI" |
| **Aksen kapital** (eyebrow, label section) | **Cormorant SC** atau Cormorant Garamond uppercase, `letter-spacing: 0.12em` | Menggemakan "SERASI" kapital |
| **Body & UI** | **Plus Jakarta Sans** (400, 500, 600) | Sans modern buatan Indonesia, sangat terbaca di HP & tabel admin |
| Angka tabel / harga | Plus Jakarta Sans, `font-variant-numeric: tabular-nums` | Kolom rupiah sejajar |

Semua tersedia di Google Fonts. Cormorant **tidak** dipakai di bawah 20 px (hairline terlalu tipis).

### Skala (mobile → desktop)
| Token | Ukuran | Line height | Font | Pemakaian |
|---|---|---|---|---|
| `display` | 40 → 64 px | 1.05 | Cormorant 500 | Hero beranda |
| `h1` | 32 → 44 px | 1.1 | Cormorant 500 | Judul halaman, nama model di detail baju |
| `h2` | 26 → 32 px | 1.15 | Cormorant 600 | Judul section |
| `h3` | 20 → 22 px | 1.25 | Cormorant 600 | Judul kartu, nama model di katalog |
| `eyebrow` | 12 → 13 px | 1.4 | Jakarta 600, uppercase, `0.12em` | Label kategori, label section |
| `body-lg` | 17 → 18 px | 1.6 | Jakarta 400 | Paragraf pengantar |
| `body` | 15 → 16 px | 1.6 | Jakarta 400 | Teks umum, input |
| `small` | 13 → 14 px | 1.5 | Jakarta 400/500 | Keterangan, tabel admin, badge |
| `price` | 18 → 20 px | 1.3 | Jakarta 600, tabular | Harga sewa |

Admin boleh memakai skala lebih rapat: judul halaman admin cukup `h2`, tabel `small`.

## 5. Layout & Spasi

- **Grid spasi 4 px**: `4, 8, 12, 16, 24, 32, 48, 64, 96`.
- **Lebar konten** maksimum 1200 px (customer), 1440 px (admin). Padding samping 20 px mobile, 32 px tablet, 48 px desktop.
- **Breakpoint**: `sm 640`, `md 768`, `lg 1024`, `xl 1280`.
- **Grid katalog**: 2 kolom (mobile) → 3 (tablet) → 4 (desktop), gap 16 / 24 px.
- Section customer diberi jarak lega (64–96 px) untuk kesan butik; panel admin lebih padat (24–32 px).

## 6. Bentuk, Garis & Bayangan

| Token | Nilai | Pemakaian |
|---|---|---|
| `--rs-radius-sm` | 6 px | Badge, input kecil |
| `--rs-radius-md` | 10 px | Input, tombol |
| `--rs-radius-lg` | 16 px | Kartu, modal |
| `--rs-radius-full` | 999 px | Chip filter, avatar |
| `--rs-border` | `1px solid #EDE5E2` | Kartu, divider |
| `--rs-shadow-sm` | `0 1px 2px rgba(59,50,44,.06)` | Kartu diam |
| `--rs-shadow-md` | `0 8px 24px -8px rgba(59,50,44,.14)` | Kartu hover, dropdown |
| `--rs-shadow-emboss` | `inset 0 1px 0 rgba(255,255,255,.8), 0 1px 2px rgba(121,107,96,.18)` | Efek "kertas timbul" pada tombol utama & kartu hero |

Hindari sudut tajam (0 px) dan bayangan gelap/tebal.

## 7. Ornamen & Tekstur

- **Motif bunga timbul** dari logo dipakai sebagai ilustrasi latar: hero beranda, halaman login admin, halaman sukses order, footer. Warna `#EDE5E2` di atas `#FCF7F4`, opasitas rendah, diletakkan di tepi/sudut, tidak di belakang teks panjang.
- Siapkan sebagai **SVG garis** (lebih ringan) atau PNG/WebP transparan ≤ 150 KB.
- **Tekstur kertas** opsional: noise halus 2–3% pada `body` customer. Tidak dipakai di admin.
- **Divider ornamen**: garis tipis `#CFC2B8` dengan titik/kelopak kecil di tengah, untuk memisah section customer.

## 8. Fotografi

- Rasio foto katalog **4:5** (potret), seragam di semua model. Foto detail bisa 4:5 dan 1:1.
- Latar foto netral hangat (krem, putih tulang, kayu muda) agar menyatu dengan UI.
- Pencahayaan lembut, tanpa filter dingin/biru.
- Foto serah terima (admin) bebas rasio; tampil sebagai thumbnail 1:1 yang bisa diperbesar.
- Placeholder saat foto belum ada: blok `#F5EEEA` dengan ornamen bunga taupe-300 di tengah.

## 9. Ikon

- Set: **Lucide** (garis, mudah dipakai di React/Vue/HTML).
- Stroke 1.5 px, ukuran 20 px (UI) / 24 px (navigasi), warna mengikuti teks.
- Ikon alur sewa: `shirt` pilih baju · `file-text` form order · `calendar` pilih tanggal · `qr-code` bayar · `camera` ambil baju · `rotate-ccw` kembalikan · `message-circle` WA.

## 10. Komponen

### Tombol
| Varian | Gaya | Pemakaian |
|---|---|---|
| Primary | Latar `taupe-700`, teks putih, `shadow-emboss`; hover `taupe-800` | Pesan sekarang, Simpan, Bayar |
| Secondary | Latar transparan, border `taupe-300`, teks `ink`; hover latar `cream-200` | Batal, Lihat detail |
| Ghost | Teks `taupe-700`, tanpa border | Aksi tersier, link di tabel |
| WhatsApp | Latar `#4E7A5E` (sage), ikon WA, teks putih | "Chat via WhatsApp" |
| Danger | Teks/latar `#A8473F` | Batalkan order, hapus |

Tinggi 44 px (mobile, area sentuh), 40 px (admin desktop). Teks Jakarta 600, 15 px, tanpa uppercase.

### Kartu baju (katalog)
- Foto 4:5 di atas, radius 16 px, badge status di pojok kiri atas foto.
- Di bawah foto: eyebrow kategori → nama model (`h3`, Cormorant) → ukuran (chip kecil) → harga (`price`) + "/paket" atau "/hari" dalam `small`.
- Hover desktop: foto zoom 1.03×, `shadow-md`. Kartu `Disewa` tetap bisa diklik (melihat tanggal kosong lain).

### Badge status
Pill radius 6 px, padding 2×8 px, teks `small` 600, warna sesuai §3.2, dengan titik bulat 6 px di depan label.

### Form
- Label di atas input (Jakarta 500, 14 px, `ink`), teks bantu di bawah (`small`, taupe-900).
- Input: latar `cream-50`, border `taupe-300`, radius 10 px, tinggi 48 px (mobile). Fokus: border `taupe-700` + ring `0 0 0 3px rgba(122,106,94,.18)`.
- Error: border & pesan `#A8473F`, ikon `alert-circle`.
- Input WA dengan prefiks `+62` tetap.
- Form order dibagi langkah (Data diri → Acara → Tanggal → Ringkasan) dengan indikator langkah bernomor gaya Cormorant.

### Kalender ketersediaan
- Sel tanggal: kosong = putih + angka `ink`; terpakai = `cream-200` + angka dicoret `taupe-400`; terpilih = latar `taupe-700` + angka putih; rentang terpilih = `#EFE7E1`.
- Legenda di bawah kalender. Minggu mulai **Senin**, nama hari/bulan bahasa Indonesia.

### Tabel admin
- Header `eyebrow` style, latar `cream-200`. Baris tinggi 52 px, hover `cream-200`, divider `cream-300`.
- Kolom rupiah rata kanan, tabular-nums. Di mobile tabel berubah jadi daftar kartu.

### Navigasi
- **Customer**: header krem dengan logo di tengah (mobile) / kiri (desktop), menu: Katalog · Cek Status · Kontak. Tombol WA mengambang di kanan bawah (mobile).
- **Admin**: sidebar kiri `cream-50` dengan border kanan, logo kecil di atas, item aktif latar `cream-200` + garis kiri 3 px `taupe-700`. Mobile: bottom nav 5 item (Dashboard, Order, Serah terima, Katalog, Lainnya).

### Kartu ringkasan (dashboard & rekap)
Label `eyebrow`, angka besar Cormorant 600 36 px, perbandingan bulan lalu dalam `small` berwarna sage (naik) / terracotta (turun) + ikon panah.

### Grafik (rekap)
Seri utama `taupe-700`, pembanding `taupe-300`, kategori pengeluaran memakai urutan: `#7A6A5E`, `#9E5B66`, `#4E7A5E`, `#8C6A2E`, `#AF9C8E`. Gridline `cream-300`, tanpa latar.

## 11. Gerak

- Durasi 150 ms (hover, fokus), 250 ms (dropdown, modal), easing `cubic-bezier(.2,.7,.2,1)`.
- Gambar katalog fade-in saat dimuat. Tidak ada animasi berlebihan atau parallax.
- Hormati `prefers-reduced-motion`.

## 12. Bahasa & Nada Tulisan

- Bahasa Indonesia yang hangat, sopan, singkat. Sapaan **"Kak"** untuk customer.
- Tombol berupa kata kerja: "Pesan sekarang", "Cek tanggal", "Kirim bukti bayar".
- Format: `Rp 350.000`, `Sabtu, 12 Des 2026`, jam `14.00 WITA`.
- Pesan kosong ramah, contoh: *"Belum ada jadwal ambil hari ini."*

## 13. Customer vs Admin

| Aspek | Halaman customer | Panel admin |
|---|---|---|
| Nuansa | Butik, lapang, emosional | Rapi, padat, efisien |
| Judul | Cormorant besar | Cormorant ukuran sedang, sisanya Jakarta |
| Ornamen | Motif bunga & tekstur kertas | Minimal, hanya di login & state kosong |
| Latar | `cream-100` | `cream-50` konten, `cream-100` latar luar |
| Prioritas | Foto & ajakan pesan | Jadwal hari ini, status, aksi cepat |

## 14. Token Siap Pakai

### CSS
```css
:root {
  /* brand */
  --rs-cream-50:  #FFFCFA;
  --rs-cream-100: #FCF7F4;
  --rs-cream-200: #F5EEEA;
  --rs-cream-300: #EDE5E2;
  --rs-taupe-300: #CFC2B8;
  --rs-taupe-400: #AF9C8E;
  --rs-taupe-500: #A08E80;
  --rs-taupe-600: #8A7A6E;
  --rs-taupe-700: #7A6A5E;
  --rs-taupe-800: #6B5C51;
  --rs-taupe-900: #5E524A;
  --rs-ink:       #3B322C;

  /* status */
  --rs-success: #4E7A5E; --rs-success-bg: #E7F0EA;
  --rs-info:    #9E5B66; --rs-info-bg:    #F6E6E8;
  --rs-warning: #8C6A2E; --rs-warning-bg: #F7EDD9;
  --rs-danger:  #A8473F; --rs-danger-bg:  #F8E3E0;

  /* semantic */
  --rs-bg: var(--rs-cream-100);
  --rs-surface: var(--rs-cream-50);
  --rs-border-color: var(--rs-cream-300);
  --rs-text: var(--rs-ink);
  --rs-text-muted: var(--rs-taupe-900);
  --rs-primary: var(--rs-taupe-700);
  --rs-primary-hover: var(--rs-taupe-800);

  /* type */
  --rs-font-display: "Cormorant Garamond", "Times New Roman", serif;
  --rs-font-body: "Plus Jakarta Sans", system-ui, sans-serif;

  /* shape */
  --rs-radius-sm: 6px;
  --rs-radius-md: 10px;
  --rs-radius-lg: 16px;
  --rs-shadow-sm: 0 1px 2px rgba(59,50,44,.06);
  --rs-shadow-md: 0 8px 24px -8px rgba(59,50,44,.14);
  --rs-shadow-emboss: inset 0 1px 0 rgba(255,255,255,.8), 0 1px 2px rgba(121,107,96,.18);
}
```

### Tailwind (`theme.extend`)
```js
colors: {
  cream: { 50: '#FFFCFA', 100: '#FCF7F4', 200: '#F5EEEA', 300: '#EDE5E2' },
  taupe: { 300: '#CFC2B8', 400: '#AF9C8E', 500: '#A08E80', 600: '#8A7A6E',
           700: '#7A6A5E', 800: '#6B5C51', 900: '#5E524A' },
  ink: '#3B322C',
  success: { DEFAULT: '#4E7A5E', bg: '#E7F0EA' },
  info:    { DEFAULT: '#9E5B66', bg: '#F6E6E8' },
  warning: { DEFAULT: '#8C6A2E', bg: '#F7EDD9' },
  danger:  { DEFAULT: '#A8473F', bg: '#F8E3E0' },
},
fontFamily: {
  display: ['"Cormorant Garamond"', 'serif'],
  sans: ['"Plus Jakarta Sans"', 'system-ui', 'sans-serif'],
},
borderRadius: { sm: '6px', md: '10px', lg: '16px' },
```

## 15. Aset yang Perlu Diminta ke Klien

1. Logo vektor (SVG/AI/PDF) versi taupe, putih, dan gelap; serta versi tanpa latar.
2. Ilustrasi bunga timbul terpisah (tanpa logo) dalam resolusi tinggi, atau file sumbernya.
3. Nama font asli logo (bila ada lisensi) — untuk memastikan font display sepadan.
4. Foto katalog per model (rasio 4:5).
5. Nomor WA admin & akun sosial media untuk footer.
