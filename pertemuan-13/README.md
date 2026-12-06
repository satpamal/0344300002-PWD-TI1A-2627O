# Dokumentasi P13

DOKUMENTASI PERTEMUAN 13 - Pemrograman Web Dasar

## Tahap 1 - Menyalin Artefak P12 sebagai Baseline P13

1. Menyalin seluruh isi direktori `pertemuan-12/` sebagai dasar pengembangan `pertemuan-13/`.
2. Mempertahankan direktori `pertemuan-12/` tanpa melakukan perubahan.
3. Menjadikan direktori `pertemuan-13/` sebagai lingkungan pengembangan P13.

**Status:** Penyalinan artefak P12 telah dilakukan. Belum ada perubahan implementasi fitur P13.

**Tujuan:** Mempertahankan seluruh fungsionalitas P12 sebagai baseline untuk pengembangan fitur pemilihan data dan formulir edit pada P13.

git add .
git commit -m "menyalin artefak pertemuan-12 ke pertemuan-13 sebagai baseline"
git push

## Tahap 2 - Pemeriksaan Baseline P13

1. Memeriksa kelengkapan berkas hasil penyalinan artefak P12.
2. Menjalankan aplikasi P13 melalui localhost.
3. Memeriksa tampilan profil, navigasi, dan formulir Kontak.
4. Memeriksa penyajian data kontak menggunakan operasi READ.
5. Menguji kembali operasi CREATE untuk memastikan penyimpanan data tetap berfungsi.
6. Memastikan direktori pertemuan-12/ tidak mengalami perubahan.

**HASIL PEMERIKSAAN:** [Tuliskan hasil aktual pemeriksaan aplikasi P13].

**CATATAN:** Belum dilakukan implementasi pemilihan data dan formulir edit. Seluruh fungsionalitas P12 dipertahankan sebagai baseline pengembangan P13.

git add .
git commit -m "memverifikasi fungsionalitas baseline pertemuan-13"
git push

## Tahap 3 - Menambahkan Pilihan Edit pada Halaman READ

1. Menambahkan tautan **Edit** pada setiap record yang ditampilkan melalui operasi READ.
2. Menggunakan kolom `id` sebagai kunci utama untuk mengidentifikasi record yang akan diedit.
3. Mengirimkan nilai kunci utama melalui parameter GET pada URL dengan tujuan `edit.php`.
4. Mempertahankan penyajian data dan pengamanan keluaran HTML yang telah diterapkan pada P12.

**Hasil Pengerjaan:** Setiap record pada halaman READ telah dilengkapi tautan Edit yang membawa nilai kunci utama masing-masing melalui parameter GET.

**Catatan:** Pada tahap ini, berkas `edit.php` belum diimplementasikan. Penerimaan dan validasi parameter GET serta pengambilan data untuk formulir edit akan dikerjakan pada tahap berikutnya.

git add .
git commit -m "menambahkan tautan edit pada setiap record di halaman read"
git push
