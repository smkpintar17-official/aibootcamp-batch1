# AI BOOTCAMP Batch 1 — Registration System V2

Project lengkap landing page, pendaftaran, admin panel, verifikasi peserta, dan upload/download sertifikat.

## Fitur
- Landing page responsif tema merah-putih.
- Pendaftaran: nama, NISN unik 10 digit, tanggal kegiatan otomatis, WhatsApp, alamat, asal sekolah, upload foto Kartu Pelajar wajib.
- Kode registrasi otomatis.
- Admin login dengan cookie HttpOnly, dashboard statistik, pencarian dan filter.
- Detail peserta, akses foto kartu pelajar hanya untuk admin.
- Status peserta Pending / Diterima / Ditolak.
- Export CSV (kompatibel Excel).
- Admin dapat upload sertifikat PDF/JPG/PNG maksimal 10 MB per peserta.
- Peserta dapat download sertifikat dengan kode registrasi dan NISN.
- Cloudflare D1 untuk data; dua bucket R2 privat untuk kartu pelajar dan sertifikat.

## A. Siapkan Cloudflare
Buat resource:
1. D1 database `ai-bootcamp-db`.
2. R2 bucket `ai-bootcamp-student-cards`.
3. R2 bucket `ai-bootcamp-certificates`.

Jalankan isi `migrations/0001_create_registrations.sql` di D1 Console.

## B. Upload ke GitHub
Buat repository baru dan upload seluruh isi folder ini ke root repository. Folder `public`, `functions`, `migrations` dan `wrangler.toml` harus berada di root.

## C. Deploy Cloudflare Pages
Cloudflare Dashboard → Workers & Pages → Create → Pages → Connect to Git.
- Framework preset: None
- Build command: kosong
- Build output directory: `public`
Deploy.

## D. Bindings (Production dan Preview jika digunakan)
Pages project → Settings → Functions:
- D1 binding name `DB` → `ai-bootcamp-db`
- R2 binding name `STUDENT_CARDS` → `ai-bootcamp-student-cards`
- R2 binding name `CERTIFICATES` → `ai-bootcamp-certificates`

## E. Secrets
Pages project → Settings → Variables and Secrets:
- `ADMIN_PASSWORD`: password admin yang kuat dan unik.
- `ADMIN_SESSION_SECRET`: string acak rahasia minimal 32 karakter dan berbeda dari password admin.
Keduanya harus berupa Secret, bukan variabel frontend. Redeploy setelah menambahkannya.

## F. Tes sistem
1. Isi pendaftaran uji memakai data dan foto uji yang memang boleh digunakan.
2. Buka `https://DOMAIN-ANDA/admin.html`, login memakai ADMIN_PASSWORD.
3. Buka Detail / Kelola, periksa data dan foto kartu pelajar.
4. Ubah status peserta dan simpan.
5. Pilih file sertifikat, lalu Upload Sertifikat.
6. Pada landing page, bagian Unduh Sertifikat, masukkan kode registrasi dan NISN yang cocok.
7. Periksa sertifikat berhasil diunduh.

## Catatan batasan dan keamanan
- Export disediakan sebagai CSV yang dapat dibuka di Excel, bukan XLSX native.
- Admin masih memakai satu password bersama. Untuk beberapa petugas, kembangkan akun individual, role, audit log, dan rotasi kredensial.
- Belum termasuk kuota, jadwal tutup otomatis, WhatsApp/email gateway, generator sertifikat, atau daftar hadir.
- Tambahkan Cloudflare Turnstile dan rate limiting sebelum publikasi untuk mengurangi spam.
- NISN dan foto kartu pelajar adalah data pribadi anak. Minta persetujuan orang tua/wali, tampilkan pemberitahuan privasi dan tujuan pemrosesan, batasi akses panitia, tetapkan retensi, dan hapus data setelah tidak diperlukan.
- Jangan aktifkan public access untuk kedua bucket R2.
- Jangan bagikan kode registrasi dan NISN bersamaan ke publik.
- Tanggal kegiatan pada halaman adalah Sabtu, 16 Januari 2027.
