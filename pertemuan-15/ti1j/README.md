## B.1 Pemeriksaan Artefak Baseline P14

- Direktori sumber: `pertemuan-14/`
- Status aplikasi: [Dapat dijalankan/Tidak dapat dijalankan]
- Fitur READ: [Data kontak berhasil ditampilkan/Tidak berhasil]
- Fitur CREATE: [Data kontak baru berhasil disimpan/Tidak berhasil]
- Fitur UPDATE: [Perubahan data berhasil disimpan/Tidak berhasil]
- Fitur DELETE: Belum tersedia (batas implementasi P14)

Catatan hasil pemeriksaan:

[Tuliskan hasil pemeriksaan aktual aplikasi P14 melalui localhost.]

Status pemeriksaan: [Berhasil/Belum berhasil]

Catatan kendala:

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan

**Lokasi direktori proyek:**
`C:\laragon\www\pwd\0344300002-PWD-TI1A-2627O\pertemuan-15\`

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

**Alamat aplikasi P15:**

`http://localhost/pwd/0344300002-PWD-TI1A-2627O/pertemuan-15/`

**Hasil pengujian aplikasi:**

- Halaman utama: [Dapat diakses/Tidak dapat diakses]
- Formulir Kontak: [Dapat ditampilkan/Tidak dapat ditampilkan]
- Penyajian data kontak: [Data berhasil ditampilkan/Data tidak berhasil ditampilkan]

**Status pemeriksaan:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menyiapkan direktori dan lingkungan pengembangan pertemuan-15"
git push

## B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: db_pwd_nim
- Nama tabel: tbl_kontak_nim
- Atribut primary key: id
- Struktur tabel pada P15: tidak berubah dari P14
- Jumlah record saat pemeriksaan: [isi jumlah aktual]
- Record yang tersedia untuk pengujian DELETE: [isi ID aktual]

Hasil pemeriksaan:

- Basis data tersedia: Ya/Tidak
- Tabel kontak tersedia: Ya/Tidak
- Record kontak tersedia: Ya/Tidak

Catatan: Sebelum menguji DELETE, ekspor atau siapkan salinan data karena record yang dihapus tidak dapat dikembalikan. [Tuliskan kendala jika ditemukan.]

git add .
git commit -m "memeriksa kesiapan basis data dan tabel kontak P15"
git push

## C.1 Formulir Penghapusan pada Halaman READ

**Perubahan pada setiap data kontak:**

| Komponen            | Penerapan pada P15                                           |
| ------------------- | ------------------------------------------------------------ |
| Tautan Edit         | Tetap tersedia (P13)                                         |
| Tombol Hapus        | Berada di dalam `<form method="post" action="index.php">`    |
| Penanda operasi     | `<input type="hidden" name="aksi" value="hapus">`            |
| Primary key         | `<input type="hidden" name="id">` berisi `$data["id"]`       |
| Pengamanan keluaran | `bersihkan()` pada `id` dan nama pada atribut `data-confirm` |
| Metode pengiriman   | POST, bukan tautan GET                                       |

**Hasil pemeriksaan kode:**

- Formulir Hapus tersedia pada setiap record: [Ya/Tidak]
- Input `aksi` dan `id` tersembunyi: [Tersedia/Tidak tersedia]
- Nilai `id` sesuai record yang dipilih: [Sesuai/Tidak sesuai]
- Permintaan GET `index.php?aksi=hapus&id=...` tidak menghapus data: [Ya/Tidak]

**Catatan hasil pemeriksaan:**

[Tuliskan hasil pemeriksaan aktual, termasuk nilai `id` yang terkirim pada record yang diuji.]

**Status pemeriksaan:** [Sesuai/Belum sesuai]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menambahkan formulir hapus pada halaman read P15"
git push

## C.2 Konfirmasi Penghapusan dengan JavaScript confirm()

**Kode pada `script.js`:**

- Selector: `form[data-confirm]`
- Event: `submit`
- Fungsi: `window.confirm()` menampilkan pesan dari atribut `data-confirm` (memuat nama dan ID record).
- Jika pengguna memilih Batal, `event.preventDefault()` membatalkan pengiriman formulir.

**Hasil pengujian:**

| Tindakan pada kotak konfirmasi | Hasil yang diharapkan         | Hasil aktual            | Status                |
| ------------------------------ | ----------------------------- | ----------------------- | --------------------- |
| Memilih Batal                  | Formulir tidak dikirim        | [Tuliskan hasil aktual] | [Sesuai/Tidak sesuai] |
| Memilih OK                     | Formulir dikirim melalui POST | [Tuliskan hasil aktual] | [Sesuai/Tidak sesuai] |

**Catatan hasil pengujian:**

[Tuliskan hasil aktual. Pastikan data tetap ada setelah memilih Batal.]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menambahkan konfirmasi penghapusan dengan confirm P15"
git push

## D.1 Pemeriksaan Metode POST dan Validasi Primary Key

**Aturan yang diterapkan:**

- Permintaan DELETE dikenali dari `$_POST["aksi"]` bernilai teks `hapus`.
- `id` harus berupa teks, dipangkas dengan `trim()`, dan divalidasi dengan `filter_var()` `FILTER_VALIDATE_INT` dengan `min_range` 1.
- Jika `id` tidak valid, pesan yang tampil: `ID data tidak valid.` dan kueri DELETE tidak dijalankan.
- Permintaan GET tidak pernah menjalankan DELETE.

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
git commit -m "memvalidasi primary key pada permintaan hapus P15"
git push

## E.1 Kueri DELETE Menggunakan MySQLi Prepared Statement

### 1. Kueri DELETE

```sql
DELETE FROM tbl_kontak_nim WHERE id = ?
```

### 2. Penggunaan MySQLi Prepared Statement

- `mysqli_prepare()`: menyiapkan statement DELETE.
- `mysqli_stmt_bind_param()`: mengikat parameter ID menggunakan tipe `i` (integer).
- `mysqli_stmt_execute()`: menjalankan statement.
- `mysqli_stmt_affected_rows()`: membaca jumlah baris yang terhapus.
- `mysqli_stmt_close()`: menutup statement.

### 3. Penanganan Kondisi

| Kondisi                        | Pesan aplikasi                           |
| ------------------------------ | ---------------------------------------- |
| Persiapan statement gagal      | Kueri penghapusan data gagal disiapkan.  |
| Eksekusi kueri gagal           | Data gagal dihapus dari database.        |
| Baris terpengaruh lebih dari 0 | Data berhasil dihapus.                   |
| Baris terpengaruh 0            | Data dengan ID tersebut tidak ditemukan. |

### 4. Hasil Pengujian

| ID yang Diuji | Kondisi Record                        | Pesan Aktual                 | Hasil                 |
| ------------- | ------------------------------------- | ---------------------------- | --------------------- |
| [isi ID]      | Record tersedia                       | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| [isi ID]      | Record sudah dihapus / tidak tersedia | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |

### 5. Catatan Hasil Pemeriksaan

[Tuliskan hasil pemeriksaan aktual. Pastikan nilai tidak digabungkan langsung ke dalam teks kueri dan kondisi `WHERE id = ?` selalu digunakan, sehingga tidak ada penghapusan seluruh isi tabel.]

**Status pemeriksaan:** [Sesuai/Belum sesuai]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menjalankan delete dengan mysqli prepared statement P15"
git push

## F.1 Pola Post-Redirect-Get dan Flash Message setelah DELETE

**Tujuan redirect dan flash message:**

| Hasil proses DELETE                | Tujuan redirect     | Flash message (session)             |
| ---------------------------------- | ------------------- | ----------------------------------- |
| Berhasil                           | `index.php#contact` | `status_validasi`: berhasil dihapus |
| `id` tidak valid                   | `index.php#contact` | `form_errors`                       |
| Record tidak ditemukan             | `index.php#contact` | `form_errors`                       |
| Kueri gagal disiapkan / dijalankan | `index.php#contact` | `form_errors`                       |

Flash message dibaca satu kali pada permintaan GET berikutnya, lalu dihapus dari session. Pesan dan old input dari proses sebelumnya dihapus sebelum proses DELETE dijalankan.

**Hasil pengujian:**

- Setelah DELETE berhasil, muat ulang halaman tidak mengirim ulang formulir: [Ya/Tidak]
- Pesan berhasil tampil satu kali: [Ya/Tidak]
- Pesan kesalahan tampil satu kali: [Ya/Tidak]
- Data yang dihapus tidak lagi tampil pada bagian "Data Kontak dari Basis Data": [Ya/Tidak]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menerapkan prg dan flash message untuk delete P15"
git push

## F.2 Penghapusan Record yang Sedang Dibuka pada Formulir Edit

**Skenario:** record dibuka melalui `index.php?id=<id>#contact`, kemudian record yang sama dihapus.

**Hasil pengujian:**

- Setelah DELETE, tampilan kembali ke `index.php#contact` (mode tambah): [Ya/Tidak]
- Membuka kembali `index.php?id=<id>#contact`: [Tampil "Data dengan ID tersebut tidak ditemukan."/Tidak sesuai]
- Tombol Simpan Perubahan pada record yang sudah dihapus: [Tidak ditampilkan/Ditampilkan]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menguji hapus record yang sedang dibuka pada formulir edit P15"
git push

## G.1 Pengujian Operasi DELETE Kondisi Berhasil dan Gagal

| No | Skenario                                | Hasil yang diharapkan                    | Hasil aktual                 | Status                |
| -- | --------------------------------------- | ---------------------------------------- | ---------------------------- | --------------------- |
| 1  | Hapus record ID [isi ID], pilih OK      | Data berhasil dihapus.                   | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 2  | Hapus record, pilih Batal               | Tidak ada permintaan; data tetap ada     | [Tuliskan hasil aktual]      | [Sesuai/Tidak sesuai] |
| 3  | Kirim ulang `id` yang sudah dihapus     | Data dengan ID tersebut tidak ditemukan. | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 4  | Kirim `id` tidak valid (`abc`, `0`)     | ID data tidak valid.                     | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| 5  | Buka `index.php?aksi=hapus&id=[isi ID]` | Tidak ada data yang dihapus (GET)        | [Tuliskan hasil aktual]      | [Sesuai/Tidak sesuai] |
| 6  | Muat ulang halaman setelah DELETE       | Tidak ada penghapusan ulang              | [Tuliskan hasil aktual]      | [Sesuai/Tidak sesuai] |

**Catatan hasil pengujian:**

[Tuliskan hasil aktual dan kendala yang ditemukan pada setiap skenario.]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menguji operasi delete kondisi berhasil dan gagal P15"
git push

## G.2 Integrasi dan Pengujian Siklus CRUD

**Alur yang diuji pada satu record:**

CREATE (formulir tambah) → READ (data tampil) → UPDATE (Edit, Simpan Perubahan) → READ (data berubah) → DELETE (Hapus, konfirmasi) → READ (data hilang).

| Tahap  | Tindakan                           | Hasil yang diharapkan                | Hasil aktual                 | Status                |
| ------ | ---------------------------------- | ------------------------------------ | ---------------------------- | --------------------- |
| CREATE | Kirim formulir tambah (data valid) | Data berhasil disimpan ke database.  | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| READ   | Periksa daftar data                | Record baru tampil                   | [Tuliskan hasil aktual]      | [Sesuai/Tidak sesuai] |
| UPDATE | Edit dan simpan perubahan          | Data berhasil diperbarui.            | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| READ   | Periksa daftar data                | Data baru sesuai perubahan           | [Tuliskan hasil aktual]      | [Sesuai/Tidak sesuai] |
| DELETE | Hapus dan konfirmasi OK            | Data berhasil dihapus.               | [Tuliskan pesan yang tampil] | [Sesuai/Tidak sesuai] |
| READ   | Periksa daftar data                | Record tidak lagi tampil             | [Tuliskan hasil aktual]      | [Sesuai/Tidak sesuai] |

**Pemeriksaan tambahan:**

- Record lain tidak terpengaruh oleh UPDATE dan DELETE: [Ya/Tidak]
- Jumlah record sebelum siklus: [isi jumlah]; sesudah siklus: [isi jumlah]
- Data pada tabel `tbl_kontak_nim` (phpMyAdmin) sesuai tampilan aplikasi: [Sesuai/Tidak sesuai]

**Catatan hasil pengujian:**

[Tuliskan hasil aktual siklus CRUD dan perbaikan galat yang dilakukan.]

**Status pengujian:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "mengintegrasikan dan menguji siklus crud P15"
git push

## H.1 Ringkasan Perkembangan P11 sampai P15

| Pertemuan | Operasi / Fitur                                                       |
| --------- | --------------------------------------------------------------------- |
| P11       | READ: koneksi MySQLi dan penyajian data                               |
| P12       | CREATE: validasi, prepared INSERT, PRG, flash, old input              |
| P13       | Pemilihan data: tautan Edit, validasi id, SELECT satu record, prefill |
| P14       | UPDATE: validasi dan prepared UPDATE melalui POST                     |
| P15       | DELETE: konfirmasi, validasi id, prepared DELETE; integrasi CRUD      |

Catatan persiapan UAS: [Tuliskan hal yang perlu diperbaiki atau dipelajari lagi sebelum UAS, atau "Tidak ada".]

git add .
git commit -m "menyelesaikan operasi delete dan integrasi crud P15"
git push
