# AI BOOTCAMP Batch 1 — Registration System V3.1 (Google Sheets + Logo SMK PINTAR)

Versi ini memakai **GitHub + Cloudflare Pages + Google Sheets + Google Drive**. Tidak menggunakan D1, R2, maupun fitur sertifikat.

## Fitur
- Landing page responsif tema merah-putih dengan logo resmi SMK 17 Agustus 1945 Muncar.
- Footer mencantumkan: Design by SMK PINTAR Batch 1 · Copyright@12.12.2026.
- Formulir: nama, NISN 10 digit, tanggal kegiatan, WhatsApp, alamat, asal sekolah, dan foto kartu pelajar wajib.
- Kode registrasi otomatis dan pencegahan NISN ganda.
- Data peserta masuk ke Google Sheets.
- Foto kartu pelajar disimpan di folder Google Drive privat; hanya admin yang login dapat melihat foto melalui situs.
- Dashboard admin: statistik, pencarian, filter status, detail peserta, ubah status Pending/Diterima/Ditolak, export CSV.
- Login admin memakai cookie HttpOnly dan secret Cloudflare.
- Tidak ada halaman, API, upload, atau unduh sertifikat.

## 1. Siapkan Google Sheets dan Google Drive
1. Buka https://script.google.com/ lalu buat project Apps Script baru.
2. Hapus isi `Code.gs`, lalu salin seluruh kode dari folder `google-apps-script/Code.gs` pada project ini.
3. Simpan project.
4. Pilih fungsi `setupBootcamp`, lalu klik **Run**. Berikan izin akses Google Sheets dan Google Drive saat diminta.
5. Setelah selesai, buka **Execution log**. Catat nilai `SHEETS_API_KEY` (rahasia) dan URL Spreadsheet. Spreadsheet otomatis dibuat dengan tab `Pendaftar`; folder foto privat otomatis dibuat di Drive.
6. Jangan membagikan spreadsheet atau folder foto kepada publik. Batasi akses hanya untuk panitia yang berwenang.

## 2. Deploy Apps Script sebagai Web App
1. Klik **Deploy → New deployment**.
2. Pilih jenis **Web app**.
3. Execute as: **Me**.
4. Who has access: **Anyone**. Akses publik ini diperlukan agar Cloudflare Pages dapat memanggil endpoint; data tetap dilindungi API key rahasia dan folder Drive tidak dibuat publik.
5. Klik Deploy, selesaikan otorisasi, lalu salin URL Web App yang berakhiran `/exec`.
6. Jika mengubah kode Apps Script di kemudian hari, buka **Deploy → Manage deployments → Edit → New version → Deploy**.

## 3. Upload project ke GitHub
1. Buat repository GitHub baru, misalnya `ai-bootcamp-batch-1`.
2. Upload seluruh isi folder project ini ke root repository (bukan folder zip di dalam repository).
3. Pastikan folder `public/` dan `functions/` berada di root.
4. Commit dan push ke branch `main`.

## 4. Deploy ke Cloudflare Pages
1. Cloudflare Dashboard → Workers & Pages → Create → Pages → Connect to Git.
2. Pilih repository `ai-bootcamp-batch-1`.
3. Framework preset: **None**.
4. Build command: kosongkan atau `exit 0`.
5. Build output directory: `public`.
6. Root directory: `/`.
7. Deploy. Situs akan mendapat alamat `https://NAMA-PROJECT.pages.dev`.

## 5. Atur Secrets Cloudflare
Buka Pages project → Settings → Variables and Secrets. Tambahkan sebagai **Secret** (bukan variabel frontend):

| Nama | Isi |
|---|---|
| `SHEETS_API_URL` | URL Web App Apps Script yang berakhiran `/exec` |
| `SHEETS_API_KEY` | Nilai `SHEETS_API_KEY` dari Execution log fungsi `setupBootcamp` |
| `ADMIN_PASSWORD` | Password admin yang kuat dan unik |
| `ADMIN_SESSION_SECRET` | String acak rahasia minimal 32 karakter, berbeda dari password admin |

Atur pada Production (dan Preview bila diperlukan), lalu lakukan redeploy. Jangan pernah memasukkan API key atau password ke file JavaScript, HTML, GitHub, atau chat publik.

## 6. Tes
1. Buka situs Pages, lakukan pendaftaran uji menggunakan data dan foto yang memang boleh digunakan.
2. Pastikan baris peserta muncul pada tab `Pendaftar` di Google Sheets.
3. Pastikan foto tersimpan pada folder Drive privat yang dibuat oleh `setupBootcamp`.
4. Buka `https://NAMA-PROJECT.pages.dev/admin.html`, login dengan `ADMIN_PASSWORD`.
5. Uji pencarian, detail, lihat foto, ubah status, dan Export CSV.
6. Coba NISN yang sama sekali lagi; sistem harus menolak pendaftaran ganda.

## 7. Jika ada perubahan Apps Script
Setelah mengubah kode Apps Script, deploy sebagai **New version**. URL `/exec` biasanya tetap sama bila mengedit deployment yang sudah ada. Bila membuat deployment baru, perbarui `SHEETS_API_URL` di Cloudflare dan redeploy Pages.

## Keamanan dan privasi
- NISN dan foto kartu pelajar adalah data pribadi anak. Pastikan ada persetujuan orang tua/wali, pemberitahuan tujuan penggunaan data, pembatasan akses panitia, dan jadwal penghapusan data.
- Folder foto di Google Drive dibuat privat. Jangan ubah menjadi Anyone/public dan jangan menaruh link foto langsung di halaman publik.
- Web App Apps Script harus dapat dipanggil oleh Cloudflare, tetapi semua operasi API memerlukan `SHEETS_API_KEY`. Simpan key hanya sebagai Secret Cloudflare dan Script Properties.
- Gunakan akun Google milik sekolah/panitia yang dikelola resmi. Tetapkan pemilik cadangan dan prosedur pemulihan akun.
- Spreadsheet adalah database sederhana; untuk pendaftaran dengan trafik besar atau transaksi serentak tinggi, perlu pengujian beban dan penguatan anti-spam/rate-limit.
- Export CSV berisi data pribadi. Simpan dan bagikan hanya kepada petugas yang berwenang.

## Struktur
- `public/` — landing page, form, admin dashboard, CSS, JavaScript, dan `assets/logo-smk-pintar.webp`.
- `functions/` — API Cloudflare Pages yang menjadi perantara ke Apps Script.
- `google-apps-script/Code.gs` — backend Google Sheets dan penyimpanan foto Google Drive.
- `wrangler.toml` — konfigurasi Cloudflare Pages tanpa D1/R2.
