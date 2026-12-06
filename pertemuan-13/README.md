## B.1 Pemeriksaan Artefak Baseline P12

- Direktori sumber: `pertemuan-12/`
- Status aplikasi: Dapat dijalankan
- Tampilan profil dan navigasi: Berfungsi
- Formulir Kontak: Dapat ditampilkan
- Fitur READ: Data kontak berhasil ditampilkan
- Fitur CREATE: Data kontak baru berhasil disimpan

Catatan hasil pemeriksaan:
Aplikasi P12 dapat dijalankan melalui localhost. Data kontak dari tabel `tbl_kontak_nim` berhasil ditampilkan. Formulir tambah juga dapat digunakan untuk menyimpan data kontak baru.

Status pemeriksaan: Berhasil

Catatan kendala:
[Tuliskan kendala yang ditemukan atau "Tidak ada".]

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan

**Lokasi direktori proyek:**
`C:\laragon\www\pwd\0344300002-PWD-TI1A-2627O\pertemuan-13\`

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

**Alamat aplikasi P13:**

`http://localhost/pwd/0344300002-PWD-TI1A-2627O/pertemuan-13/`

**Hasil pengujian aplikasi:**

- Halaman utama: [Dapat diakses/Tidak dapat diakses]
- Tampilan profil dan navigasi: [Sesuai/Tidak sesuai]
- Formulir Kontak: [Dapat ditampilkan/Tidak dapat ditampilkan]
- Penyajian data kontak: [Data berhasil ditampilkan/Data tidak berhasil ditampilkan]

**Catatan hasil pemeriksaan:**

[Tuliskan hasil pemeriksaan aktual, termasuk kendala yang ditemukan. Jika seluruh pemeriksaan berhasil, jelaskan bahwa aplikasi P13 dapat diakses melalui localhost dan data kontak dapat ditampilkan.]

**Status pemeriksaan:** [Berhasil/Belum berhasil]

**Catatan kendala:**

[Tuliskan kendala yang ditemukan atau "Tidak ada".]

git add .
git commit -m "menyiapkan direktori dan lingkungan pengembangan pertemuan-13"
git push

## B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: db_pwd_nim
- Nama tabel: tbl_kontak_nim
- Atribut primary key: id
- Tipe data id: INT
- AUTO_INCREMENT: Ya
- Jumlah record saat pemeriksaan: [isi jumlah aktual]
- Record yang tersedia untuk pengujian: [isi ID aktual]

Hasil pemeriksaan:

- Basis data tersedia: Ya/Tidak
- Tabel kontak tersedia: Ya/Tidak
- Primary key dan AUTO_INCREMENT sesuai: Ya/Tidak
- Record kontak tersedia: Ya/Tidak

Catatan: [Tuliskan kendala jika ditemukan.]

git add .
git commit -m "memeriksa kesiapan basis data dan tabel kontak P13"
git push
