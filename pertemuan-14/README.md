## B.1 Pemeriksaan Artefak Baseline P13

- Direktori sumber: `pertemuan-13/`
- Status aplikasi: [Dapat dijalankan/Tidak dapat dijalankan]
- Fitur READ: [Data kontak berhasil ditampilkan/Tidak berhasil]
- Fitur CREATE: [Data kontak baru berhasil disimpan/Tidak berhasil]
- Tautan Edit dan prefill formulir edit: [Berfungsi/Tidak berfungsi]
- Penyimpanan perubahan pada formulir edit: Belum tersedia (batas implementasi P13)

Catatan hasil pemeriksaan:

[Tuliskan hasil pemeriksaan aktual aplikasi P13 melalui localhost.]

Status pemeriksaan: [Berhasil/Belum berhasil]

Catatan kendala:

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan

**Lokasi direktori proyek:**
`C:\laragon\www\pwd\0344300002-PWD-TI1A-2627O\pertemuan-14\`

**Hasil pemeriksaan struktur direktori:**

- `index.php`: [Sesuai/Tidak sesuai]
- `fungsi.php`: [Tersedia/Tidak tersedia]
- `koneksi.php`: [Tersedia/Tidak tersedia]
- `script.js`: [Tersedia/Tidak tersedia]
- `style.css`: [Tersedia/Tidak tersedia]
- `README.md`: [Tersedia/Tidak tersedia]
- `db_pwd_nim.sql`: [Tersedia/Tidak tersedia]
- Direktori `img/` dan berkas `foto-profil.jpg`: [Tersedia/Tidak tersedia]

**Hasil pemeriksaan layanan:**

- Apache: [Berjalan/Tidak berjalan]
- MySQL: [Berjalan/Tidak berjalan]

**Alamat aplikasi P14:**

`http://localhost/pwd/0344300002-PWD-TI1A-2627O/pertemuan-14/`

**Hasil pengujian aplikasi:**

- Halaman utama: [Dapat diakses/Tidak dapat diakses]
- Formulir Kontak: [Dapat ditampilkan/Tidak dapat ditampilkan]
- Penyajian data kontak: [Data berhasil ditampilkan/Data tidak berhasil ditampilkan]

**Status pemeriksaan:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menyiapkan direktori dan lingkungan pengembangan pertemuan-14"
git push

## B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: db_pwd_nim
- Nama tabel: tbl_kontak_nim
- Atribut primary key: id
- Struktur tabel pada P14: tidak berubah dari P13
- Jumlah record saat pemeriksaan: [isi jumlah aktual]
- Record yang tersedia untuk pengujian UPDATE: [isi ID aktual]

Hasil pemeriksaan:

- Basis data tersedia: Ya/Tidak
- Tabel kontak tersedia: Ya/Tidak
- Record kontak tersedia: Ya/Tidak

Catatan: [Tuliskan kendala jika ditemukan.]

git add .
git commit -m "memeriksa kesiapan basis data dan tabel kontak P14"
git push

## C.1 Pengiriman Primary Key melalui POST pada Formulir Edit

**Perubahan pada formulir edit:**

| Komponen                  | Penerapan pada P14                                         |
| ------------------------- | ---------------------------------------------------------- |
| Metode formulir           | `post` ke `index.php`                                      |
| Primary key               | `<input type="hidden" name="id">` berisi `$dataEdit["id"]` |
| Kemunculan input `id`     | Hanya pada mode edit saat record ditemukan                 |
| Atribut `data-validation` | Berlaku pada mode tambah dan mode edit                     |
| Penghentian pengiriman    | Atribut `onsubmit="return false;"` pada P13 dihapus        |

**Hasil pemeriksaan kode:**

- Input `id` tersembunyi pada mode edit: [Tersedia/Tidak tersedia]
- Input `id` pada mode tambah: [Tidak ada/Ada]
- Nilai `id` diamankan dengan `bersihkan()`: [Sesuai/Tidak sesuai]

**Catatan hasil pemeriksaan:**

[Tuliskan hasil pemeriksaan aktual, termasuk nilai `id` yang terkirim pada record yang diuji.]

**Status pemeriksaan:** [Sesuai/Belum sesuai]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "mengirim primary key formulir edit melalui post P14"
git push

## C.2 Tombol Formulir Edit

| Mode                                        | Tombol yang ditampilkan                         |
| ------------------------------------------- | ----------------------------------------------- |
| Tambah                                      | Kirim, Batal (reset)                            |
| Edit, record ditemukan                      | Simpan Perubahan, Batal (tautan ke `index.php`) |
| Edit, ID tidak valid / data tidak ditemukan | Tautan Kembali ke formulir tambah               |

**Hasil pengujian:**

- Tombol Simpan Perubahan pada mode edit: [Ditampilkan/Tidak ditampilkan]
- Tombol Batal pada mode edit: [Mengembalikan ke formulir tambah/Tidak berfungsi]
- Tombol Simpan Perubahan saat ID tidak valid: [Tidak ditampilkan/Ditampilkan]
- Validasi JavaScript pada mode edit: [Berfungsi/Tidak berfungsi]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "mengaktifkan tombol simpan perubahan formulir edit P14"
git push

## C.3 Perbaikan Penutup Tag Input Radio dan Checkbox

Pada P13, tag `<input>` radio dan checkbox tidak ditutup dengan `>` karena langsung diikuti `<label>`. Pada P14, setiap tag ditutup dengan ` />` setelah keluaran atribut `checked`.

**Hasil pemeriksaan:**

- Radio jenis pesan: [Label dapat diklik/Label tidak dapat diklik]
- Checkbox HTML dan CSS: [Label dapat diklik/Label tidak dapat diklik]
- Prefill `checked` pada formulir edit: [Tetap berfungsi/Tidak berfungsi]

**Status pemeriksaan:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "memperbaiki penutup tag input radio dan checkbox P14"
git push

## D.1 Pemeriksaan Metode POST dan Validasi Primary Key

**Aturan yang diterapkan:**

- Mode update ditentukan oleh keberadaan `id` pada `$_POST`.
- `id` harus berupa teks, dipangkas dengan `trim()`, dan divalidasi dengan `filter_var()` `FILTER_VALIDATE_INT` dengan `min_range` 1.
- Jika `id` tidak valid, pesan yang tampil: `ID data tidak valid.` dan proses UPDATE tidak dijalankan.

**Hasil pengujian:**

| ID yang dikirim | Kondisi                | Pesan aktual                 | Hasil                 |
| --------------- | ---------------------- | ---------------------------- | --------------------- |
| `9`             | Bilangan bulat positif | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| `abc`           | Bukan bilangan bulat   | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| `0`             | Di bawah batas minimal | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| (kosong)        | Tidak diisi            | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |

**Catatan hasil pengujian:**

[Tuliskan hasil aktual. Nilai `id` tidak valid dapat diuji dengan mengubah nilai input hidden melalui DevTools sebelum formulir dikirim.]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "memvalidasi primary key pada permintaan post P14"
git push

## D.2 Validasi Sisi Peladen dan Normalisasi Masukan

Aturan validasi dan normalisasi P12 digunakan bersama oleh operasi CREATE dan UPDATE, sehingga aturan kedua operasi selalu sama.

| Data          | Normalisasi / sanitasi                               | Validasi                              |
| ------------- | ---------------------------------------------------- | ------------------------------------- |
| Nama          | Pemeriksaan tipe teks, `trim()`                      | 3 sampai 50 karakter                  |
| Email         | Pemeriksaan tipe teks, `trim()`                      | `FILTER_VALIDATE_EMAIL`               |
| Semester      | Pemeriksaan tipe teks, `trim()`                      | Bilangan bulat 1 sampai 14            |
| Tanggal       | Pemeriksaan tipe teks, `trim()`                      | Format `YYYY-MM-DD` dan `checkdate()` |
| Jenis pesan   | Pemeriksaan tipe teks, `trim()`                      | `pertanyaan` atau `saran`             |
| Minat         | Hanya nilai teks dalam daftar putih `HTML` dan `CSS` | Minimal satu pilihan                  |
| Program studi | Pemeriksaan tipe teks, `trim()`                      | `SI` atau `TI`                        |
| Pesan         | Pemeriksaan tipe teks, `trim()`                      | Tidak kosong, maksimal 300 karakter   |

**Hasil pengujian:**

| Data uji                          | Pesan aktual                 | Hasil                 |
| --------------------------------- | ---------------------------- | --------------------- |
| Nama `ab`                         | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| Email `salah`                     | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| Semester `15`                     | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| Seluruh topik minat tidak dipilih | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| Pesan lebih dari 300 karakter     | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |

**Catatan hasil pengujian:**

[Karena atribut `novalidate` dan validasi JavaScript dapat dilewati, jelaskan cara pengujian validasi sisi peladen, misalnya menonaktifkan JavaScript atau mengubah nilai melalui DevTools.]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menerapkan validasi dan normalisasi masukan untuk update P14"
git push

## E.1 Kueri UPDATE Menggunakan MySQLi Prepared Statement

### 1. Kueri UPDATE

```sql
UPDATE tbl_kontak_nim
SET nama = ?, email = ?, semester = ?, tanggal = ?,
    jenis_pesan = ?, minat = ?, prodi = ?, pesan = ?
WHERE id = ?
```

### 2. Penggunaan MySQLi Prepared Statement

- `mysqli_prepare()`: menyiapkan statement UPDATE.
- `mysqli_stmt_bind_param()`: mengikat sembilan parameter dengan tipe `ssisssssi`; `id` berada di urutan terakhir sebagai kondisi `WHERE`.
- `mysqli_stmt_execute()`: menjalankan statement.
- `mysqli_stmt_affected_rows()`: membaca jumlah baris yang terpengaruh.
- `mysqli_stmt_close()`: menutup statement.

### 3. Penanganan Kondisi

| Kondisi                               | Pesan aplikasi                           |
| ------------------------------------- | ---------------------------------------- |
| Persiapan statement gagal             | Kueri pembaruan data gagal disiapkan.    |
| Eksekusi kueri gagal                  | Data gagal diperbarui di database.       |
| Baris terpengaruh lebih dari 0        | Data berhasil diperbarui.                |
| Baris terpengaruh 0, record masih ada | Tidak ada perubahan data.                |
| Baris terpengaruh 0, record tidak ada | Data dengan ID tersebut tidak ditemukan. |
| Pemeriksaan keberadaan record gagal   | Pemeriksaan data gagal dijalankan.       |

Pemeriksaan keberadaan record dilakukan oleh fungsi `periksaRecordKontak()` pada `fungsi.php` menggunakan `SELECT id FROM tbl_kontak_nim WHERE id = ?`.

### 4. Catatan Hasil Pemeriksaan Kode

[Tuliskan hasil pemeriksaan aktual. Pastikan nilai tidak digabungkan langsung ke dalam teks kueri dan kondisi `WHERE id = ?` selalu digunakan.]

**Status pemeriksaan:** [Sesuai/Belum sesuai]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menjalankan update dengan mysqli prepared statement P14"
git push

## F.1 Pola Post-Redirect-Get dan Flash Message

**Tujuan redirect setelah POST:**

| Hasil proses UPDATE        | Tujuan redirect             | Flash message (session)       |
| -------------------------- | --------------------------- | ----------------------------- |
| Berhasil                   | `index.php#contact`         | `status_validasi`             |
| Tidak ada perubahan        | `index.php#contact`         | `status_info`                 |
| Validasi atau proses gagal | `index.php?id=<id>#contact` | `form_errors` dan `old_input` |
| `id` POST tidak valid      | `index.php#contact`         | `form_errors`                 |

Seluruh flash message dibaca satu kali pada permintaan GET berikutnya, lalu dihapus dari session.

**Hasil pengujian:**

- Setelah UPDATE berhasil, muat ulang halaman tidak mengirim ulang formulir: [Ya/Tidak]
- Pesan berhasil tampil satu kali: [Ya/Tidak]
- Pesan "Tidak ada perubahan data." tampil dengan gaya informasi: [Ya/Tidak]
- Pesan kesalahan tampil satu kali: [Ya/Tidak]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menerapkan prg dan flash message untuk update P14"
git push

## F.2 Pemertahanan Old Input pada Formulir Edit

**Aturan sumber nilai formulir pada P14:**

| Kondisi                                        | Sumber nilai formulir                          |
| ---------------------------------------------- | ---------------------------------------------- |
| Mode edit, record ditemukan, tanpa old input   | Data record hasil SELECT                       |
| Mode edit, record ditemukan, UPDATE gagal      | Old input dari session (id sama dengan record) |
| Mode tambah, CREATE gagal                      | Old input dari session (tanpa id)              |
| Mode edit, ID tidak valid atau tidak ditemukan | Formulir dikosongkan                           |

Old input yang berasal dari formulir edit tidak ditampilkan pada formulir tambah, dan sebaliknya.

**Hasil pengujian:**

| Elemen               | Nilai yang dikirim | Hasil tampil setelah UPDATE gagal |
| -------------------- | ------------------ | --------------------------------- |
| Nama                 | [isi nilai uji]    | [Sesuai/Tidak sesuai]             |
| Email                | [isi nilai uji]    | [Sesuai/Tidak sesuai]             |
| Radio jenis pesan    | [isi nilai uji]    | [Sesuai/Tidak sesuai]             |
| Checkbox minat       | [isi nilai uji]    | [Sesuai/Tidak sesuai]             |
| Select program studi | [isi nilai uji]    | [Sesuai/Tidak sesuai]             |
| Textarea pesan       | [isi nilai uji]    | [Sesuai/Tidak sesuai]             |

**Catatan hasil pengujian:**

[Tuliskan hasil aktual. Pastikan data di database tidak berubah ketika UPDATE gagal.]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "mempertahankan old input pada formulir edit P14"
git push

## G.1 Pengujian Operasi UPDATE Kondisi Berhasil dan Gagal

| No | Skenario                                   | Hasil yang diharapkan                        | Hasil aktual                 | Status                |
| -- | ------------------------------------------ | -------------------------------------------- | ---------------------------- | --------------------- |
| 1  | Ubah data valid pada record ID [isi ID]    | Data berhasil diperbarui.                    | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 2  | Simpan tanpa mengubah data                 | Tidak ada perubahan data.                    | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 3  | Kirim data tidak valid                     | Pesan validasi dan old input tampil kembali  | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 4  | Kirim `id` tidak valid (`abc`, `0`)        | ID data tidak valid.                         | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 5  | Kirim `id` valid yang tidak ada (`122`)    | Data dengan ID tersebut tidak ditemukan.     | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 6  | Buka `index.php?id=122#contact`            | Data dengan ID tersebut tidak ditemukan.     | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 7  | Isi nilai dengan tanda kutip `'` dan `<b>` | Tersimpan apa adanya dan tampil sebagai teks | [Tuliskan hasil aktual]      | [Sesuai/Tidak sesuai] |
| 8  | Tambah data melalui formulir tambah        | CREATE tetap berfungsi                       | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |

**Catatan hasil pengujian:**

[Tuliskan hasil aktual dan kendala yang ditemukan pada setiap skenario.]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menguji operasi update kondisi berhasil dan gagal P14"
git push

## G.2 Verifikasi Hasil UPDATE melalui READ

**Record yang diuji:**

- ID record: [isi ID]
- Data sebelum diubah: [isi nilai awal]
- Data setelah diubah: [isi nilai baru]

**Hasil verifikasi:**

- Data pada bagian "Data Kontak dari Basis Data" sesuai masukan: [Sesuai/Tidak sesuai]
- Data pada tabel `tbl_kontak_nim` (phpMyAdmin) sesuai masukan: [Sesuai/Tidak sesuai]
- Record lain tidak berubah: [Ya/Tidak]
- Jumlah record tidak berubah: [Ya/Tidak]

**Catatan hasil pemeriksaan:**

[Tuliskan hasil aktual verifikasi.]

**Batas implementasi P14:**

Aplikasi belum memiliki operasi DELETE. Penghapusan data dan integrasi siklus CRUD akan dikembangkan pada P15.

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "memverifikasi hasil update melalui read P14"
git push
