# Galeri Foto — Studi Kasus 1

Aplikasi mobile *Galeri Foto* berbasis Flutter dan Supabase.

- **Mata Kuliah:** Pemrograman Berorientasi Objek
- **Program Studi:** D4 Teknik Informatika
- **Dosen Pengampu:** M. Nishom, S.Kom., M.Kom.
- **Kelas / Kelompok:** 3B — Kelompok 6

## Anggota Kelompok & Pembagian Peran

| Peran           | Nama | NIM      | GitHub         | Branch Minggu 1 | Fokus Tugas |
|:----------------| :--- |:---------|:---------------| :--- | :--- |
| **Mahasiswa A** | M. Naufal Labib Haidar | 25090045 | @Naufal-Labib  | `main` | Repo & Integrasi (setup proyek Flutter, struktur folder, model `Photo`, `.gitignore`, proteksi branch `main`, integrasi service) |
| **Mahasiswa B** | Moh. Ferdy Dwi Setyawan | 25090059 | @frdyds14      | `setup/supabase` | Data & Halaman Galeri (setup proyek Supabase, `supabase/setup.sql`, `env.example.json`, halaman daftar/grid galeri) |
| **Mahasiswa C** | Mutiara Indah | 25090016 | @MutiaraIndah0 | `docs/readme` | Form & Dokumentasi (`README.md`, `lib/services/photo_service.dart`, halaman form tambah/edit/hapus foto) |

## Langkah Setup Supabase

1. Buka [Supabase](https://www.google.com/search?q=https%3A%2F%2Fsupabase.com) lalu buat proyek baru (*New Project*).
2. Masuk ke menu **SQL Editor** di dashboard proyek Supabase.
3. Buka file `supabase/setup.sql` dari repositori ini, salin seluruh isinya ke **SQL Editor**, lalu klik **Run** untuk membuat:
    - Tabel `photos`
    - Kebijakan *Row Level Security* (RLS)
    - Fitur *Realtime* pada tabel `photos`
    - *Storage bucket* bernama `photos`
4. Masuk ke menu **Project Settings > API**, lalu catat dua nilai berikut:
    - **Project URL**
    - **anon public key**
5. Bagikan **Project URL** dan **anon key** hanya secara privat ke anggota kelompok. **Jangan pernah membagikan atau meng-commit `service_role key` ke GitHub.**

## Cara Menjalankan Proyek

1. **Clone repositori** ke komputer lokal:

   ```bash
   git clone [URL_REPOSITORI_GITHUB]
   cd [NAMA_FOLDER_PROYEK]
   ```

2. **Siapkan file konfigurasi `env.json`** dengan menyalin dari `env.example.json`:

   ```bash
   cp env.example.json env.json
   ```

   Di Windows PowerShell, gunakan:

   ```powershell
   Copy-Item env.example.json env.json
   ```

3. **Isi `env.json`** dengan **Project URL** dan **anon key** dari proyek Supabase kelompok:

   ```json
   {
     "SUPABASE_URL": "https://PROJECT_REF.supabase.co",
     "SUPABASE_ANON_KEY": "ISI_ANON_KEY_DI_SINI"
   }
   ```

   Pastikan file `env.json` tercatat di `.gitignore` agar tidak pernah ikut terunggah ke GitHub.

4. **Pasang seluruh dependensi Flutter:**

   ```bash
   flutter pub get
   ```

5. **Jalankan aplikasi** menggunakan file konfigurasi `env.json`:

   ```bash
   flutter run --dart-define-from-file=env.json
   ```

## Alur Kerja Git Kelompok

1. Branch `main` diproteksi dan hanya menerima perubahan melalui **Pull Request (PR)** dengan minimal **1 approval** dari anggota tim lain.
2. Setiap anggota bekerja di branch masing-masing sesuai pembagian tugas (contoh: `setup/supabase`, `docs/readme`, `fitur/integrasi-service`, `fitur/halaman-galeri`, `fitur/form-crud`).
3. Lakukan commit secara bertahap dengan pesan commit yang jelas dan deskriptif.
4. Setelah selesai, lakukan `git push` ke branch sendiri, buka Pull Request menuju `main`, dan minta anggota lain melakukan review dengan komentar sebelum di-merge.