<?php
function bersihkan($teks)
{
  return htmlspecialchars($teks ?? "", ENT_QUOTES, "UTF-8");
}

function tebal($teks)
{
  return "<strong>" . bersihkan($teks) . "</strong>";
}

// P14: Memeriksa apakah record kontak dengan ID tertentu masih ada.
// Mengembalikan true/false, atau null jika pemeriksaan gagal dijalankan.
function periksaRecordKontak($koneksi, $id)
{
  $stmt = mysqli_prepare($koneksi, "SELECT id FROM tbl_kontak_nim WHERE id = ?");

  if (!$stmt) {
    return null;
  }

  mysqli_stmt_bind_param($stmt, "i", $id);

  if (!mysqli_stmt_execute($stmt)) {
    mysqli_stmt_close($stmt);
    return null;
  }

  $hasil = mysqli_stmt_get_result($stmt);

  if ($hasil === false) {
    mysqli_stmt_close($stmt);
    return null;
  }

  $ada = (mysqli_fetch_assoc($hasil) !== null);

  mysqli_free_result($hasil);
  mysqli_stmt_close($stmt);

  return $ada;
}
