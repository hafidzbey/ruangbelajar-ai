<p align="center">
  <img src="assets/logo.svg" alt="RuangBelajar AI logo" width="640">
</p>

<h1 align="center">RuangBelajar AI</h1>
<p align="center"><strong>Materi menumpuk, jadi ruang belajar yang rapi.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-planned%20wave%203-3730A3">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Planned — Wave 3, belum dibangun.** Repo ini berisi logo, brand detail, dan rencana produk. Belum ada kode produk, user, atau penjualan.

Repo ini saat ini berisi logo, brand detail, dan rencana produk. Kode menyusul setelah tahap build/QA produk ini selesai — tidak ada fitur yang diklaim live.

## Masalah

Materi kuliah dan sekolah menumpuk sebagai PDF, slide, dan foto catatan. Membuat ringkasan dan flashcard manual makan waktu, sementara aplikasi global berbahasa Inggris dan berbayar dolar.

## Untuk siapa

Pelajar SMA dan mahasiswa Indonesia yang belajar dari PDF modul, slide dosen, dan catatan foto.

## Flow MVP

1. Upload PDF atau foto materi.
2. Ringkasan Bahasa Indonesia dari materi itu sendiri, dengan rujukan halaman.
3. Flashcard dan kuis latihan otomatis dari poin penting.
4. Ulangi yang salah sampai hafal, ekspor bila perlu.

## Fitur & arah produk

- Ringkasan Bahasa Indonesia dengan rujukan halaman sumber.
- Flashcard dan kuis dari materi sendiri, bukan bank soal acak.
- Kuota gratis kecil untuk pelajar, harga rupiah.

## Roadmap

- [ ] Validasi ke satu kelas/komunitas belajar sebagai pilot.
- [ ] MVP upload → ekstraksi teks → ringkasan → flashcard → kuis.
- [ ] Ekspor Anki/PDF untuk paket pro.

## Catatan stack produk ini

Belum ada kode. Target: ekstraksi teks dokumen, model bahasa untuk ringkasan/kuis, storage dokumen per user.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | RuangBelajar AI (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | Materi menumpuk, jadi ruang belajar yang rapi. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#3730A3` |
| Warna aksen | `#38BDF8` |
| Warna latar lembut | `#EEF2FF` |
| Tipografi | Headline: Plus Jakarta Sans tebal. Body: Inter. Aksen tulisan tangan hanya untuk anotasi kecil, bukan teks utama. |
| Voice/tone | Hangat dan menyemangati, Bahasa Indonesia pelajar. Tidak menjanjikan nilai naik — menjanjikan materi lebih mudah diulang. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

All rights reserved — prototype, not open source. Kode dan brand di repo ini milik Abdulloh Hafidz; repo publik untuk transparansi build-in-public, bukan lisensi penggunaan.
