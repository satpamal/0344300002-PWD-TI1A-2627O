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
3. Mengirimkan nilai kunci utama melalui parameter GET pada URL dengan tujuan `index.php?id=<?= bersihkan($data["id"]); ?>`.
4. Mempertahankan penyajian data dan pengamanan keluaran HTML yang telah diterapkan pada P12.

**Hasil Pengerjaan:** Setiap record pada halaman READ telah dilengkapi tautan Edit yang membawa nilai kunci utama masing-masing melalui parameter GET.

**Catatan:** Pada tahap ini, `index.php?id=<?= bersihkan($data["id"]); ?>` belum diimplementasikan. Penerimaan dan validasi parameter GET serta pengambilan data untuk formulir edit akan dikerjakan pada tahap berikutnya.

git add .
git commit -m "menambahkan tautan edit pada setiap record di halaman read"
git push

## Tahap 4 - Menerima dan Memvalidasi ID melalui GET

1. Mengubah tujuan tautan Edit agar mengirimkan ID record melalui parameter GET ke `index.php`.
2. Menerima parameter `id` menggunakan variabel `$_GET`.
3. Memastikan nilai ID berbentuk teks dan merupakan bilangan bulat positif menggunakan `FILTER_VALIDATE_INT`.
4. Menampilkan pesan hasil validasi untuk membedakan ID valid dan tidak valid.

**Hasil Pengerjaan:** Aplikasi dapat menerima dan memvalidasi ID record melalui parameter GET.

**Catatan:** Pada tahap ini belum dilakukan pengambilan record berdasarkan ID. Proses SELECT menggunakan MySQLi Prepared Statement akan dikerjakan pada tahap berikutnya.

git add .
git commit -m "menambahkan penerimaan dan validasi id melalui get"
git push

## Tahap 5 - Mengambil Satu Record Berdasarkan ID

1. Membuat kueri SELECT untuk mengambil satu record dari tabel `tbl_kontak_nim` berdasarkan kolom `id`.
2. Menggunakan MySQLi Prepared Statement untuk mengikat parameter ID pada kueri.
3. Menjalankan kueri dan mengambil hasilnya sebagai larik asosiatif.
4. Menangani kondisi kueri gagal, data tidak ditemukan, dan data berhasil ditemukan.
5. Menyimpan record yang ditemukan ke dalam variabel `$dataEdit` untuk digunakan pada formulir edit.

**Hasil Pengerjaan:** Aplikasi dapat mengambil satu record berdasarkan ID yang valid dan membedakan kondisi data ditemukan maupun tidak ditemukan.

**Catatan:** Pada tahap ini belum dibuat formulir edit dan belum dilakukan penyimpanan perubahan data ke basis data.

git add .
git commit -m "menambahkan select satu record berdasarkan id dengan prepared statement"
git push

## Tahap 6 - Menampilkan Formulir Edit dengan Data Awal

1. Menentukan mode formulir berdasarkan keberhasilan pengambilan record melalui `$dataEdit`.
2. Menggunakan `$dataEdit` sebagai sumber nilai awal pada mode edit.
3. Mempertahankan `$oldInput` sebagai sumber nilai formulir pada mode tambah.
4. Menyesuaikan penyajian nilai input teks, radio button, checkbox, select, dan textarea.
5. Mengubah data minat dari format teks database menjadi larik agar dapat ditampilkan pada checkbox.
6. Mempertahankan pengamanan keluaran menggunakan fungsi `bersihkan()`.
7. Menonaktifkan pengiriman formulir edit sementara agar tidak diproses sebagai CREATE.

**Hasil Pengerjaan:** Formulir dapat menampilkan data lama berdasarkan record yang dipilih, sedangkan formulir tambah tetap mempertahankan mekanisme `oldInput` dari P12.

**Catatan:** Penyimpanan perubahan data belum diterapkan. Proses validasi dan UPDATE database akan dibahas pada P14.

git add .
git commit -m "menampilkan formulir edit dengan data awal dari database"
git push

## Tahap 7 - Penyempurnaan Mode Formulir Edit

1. Memisahkan status mode edit berdasarkan keberadaan parameter GET `id` dari status keberhasilan pengambilan record.
2. Menentukan apakah formulir dapat ditampilkan berdasarkan mode tambah atau keberhasilan pengambilan record.
3. Memastikan formulir tambah tidak ditampilkan ketika ID tidak valid atau record tidak ditemukan.
4. Membatasi atribut `data-validation="contact"` hanya pada formulir tambah agar validasi JavaScript P12 tidak memproses formulir edit.
5. Mempertahankan penggunaan `oldInput` pada formulir tambah dan data hasil SELECT pada formulir edit.

**Hasil Pengujian:**

- ID valid: formulir edit menampilkan data sesuai record.
- ID tidak ditemukan (`999`): aplikasi menampilkan pesan data tidak ditemukan.
- ID tidak valid (`abc` dan `0`): aplikasi menampilkan pesan ID tidak valid.
- CREATE: data baru berhasil disimpan ke database dan ditampilkan pada daftar data kontak.

**Kesimpulan:** Pemilihan data dan penyajian formulir edit telah berjalan sesuai kondisi yang diuji. Proses penyimpanan perubahan belum diterapkan dan menjadi materi P14.

## Tahap 8 - Penyempurnaan Tampilan P13

1. Menambahkan pembeda visual antara formulir tambah dan formulir edit.
2. Menyempurnakan tampilan input dan tombol formulir.
3. Mengubah tautan Edit menjadi tombol.
4. Menampilkan setiap record hasil READ dalam bentuk kartu.
5. Menyesuaikan tata letak kartu berdasarkan lebar layar.

**Hasil Pengerjaan:** Formulir tambah, formulir edit, dan daftar data kontak memiliki tampilan yang lebih terstruktur dan responsif.

**Batasan:** Perubahan pada tahap ini hanya mencakup tampilan. Proses UPDATE dan DELETE belum diterapkan.

git add .
git commit -m "menyempurnakan mode formulir edit dan dokumentasi P13"
git push

## Tahap 9 - Pengujian Akhir dan Finalisasi P13

1. Melakukan pengujian akhir terhadap pemilihan data dan penyajian formulir edit.
2. Menguji kondisi primary key valid, tidak valid, dan record tidak ditemukan.
3. Memastikan formulir tambah dan operasi CREATE tetap berfungsi.
4. Memeriksa kembali tampilan formulir dan daftar data kontak.
5. Memastikan seluruh proses penyimpanan perubahan belum diterapkan karena menjadi materi P14.

**Hasil Pengujian:** Seluruh skenario pengujian yang direncanakan telah dilaksanakan sesuai hasil yang dicatat pada dokumentasi praktikum.

**Kesimpulan:** Implementasi P13 telah mencakup pemilihan data berdasarkan primary key, validasi identitas data, pengambilan satu record menggunakan MySQLi prepared statement, penanganan data tidak ditemukan, dan penyajian formulir edit dengan data awal. Fungsionalitas CREATE dari P12 tetap dipertahankan.

**Batasan:** Penyimpanan perubahan data melalui operasi UPDATE akan dikembangkan pada P14.

git add .
git commit -m "menyelesaikan pengembangan dan pengujian pertemuan-13"
git push
