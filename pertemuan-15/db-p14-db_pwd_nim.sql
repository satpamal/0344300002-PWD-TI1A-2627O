-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db_pwd_nim
CREATE DATABASE IF NOT EXISTS `db_pwd_nim` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_pwd_nim`;

-- Dumping structure for table db_pwd_nim.tbl_kontak_nim
CREATE TABLE IF NOT EXISTS `tbl_kontak_nim` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `semester` tinyint NOT NULL,
  `tanggal` date NOT NULL,
  `jenis_pesan` varchar(20) NOT NULL,
  `minat` varchar(50) NOT NULL,
  `prodi` varchar(2) NOT NULL,
  `pesan` varchar(300) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table db_pwd_nim.tbl_kontak_nim: ~12 rows (approximately)
INSERT IGNORE INTO `tbl_kontak_nim` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES
	(1, 'Yohanes Setiawan Japriadi', 'ysetiawanj@atmaluhur.ac.id', 2, '2026-11-15', 'saran', 'HTML, CSS', 'TI', 'rajin-rajin lah belajar, jangan sampai menyesal kemudian atau ngeribetin dosen'),
	(2, 'Andi Arief', 'andi@coba.com', 3, '2026-06-19', 'saran', 'HTML', 'SI', 'Saya ingin belajar pemrograman web. pengen banget'),
	(3, 'Citra Kirana', 'citra@cit.com', 2, '2026-11-15', 'saran', 'HTML, CSS', 'TI', 'Hore saya bersinar cerah'),
	(4, 'Sujono Adni', 'sujono@atmaluhur.ac.id', 3, '2026-11-24', 'pertanyaan', 'HTML, CSS', 'SI', 'Lanjutkan proses yang diperlukan agar semangat'),
	(5, 'Rafika Cantik', 'rafika@durian.com', 2, '2026-06-19', 'pertanyaan', 'HTML, CSS', 'TI', 'Pak, kapan pulang'),
	(7, 'Giselle Anastasia', 'gading@marten.com', 3, '2026-11-22', 'saran', 'CSS', 'TI', 'hore hote dodo bentar lagi natal'),
	(8, 'Ringo Muhamad', 'ringo@soulmate.com', 1, '2026-12-01', 'pertanyaan', 'HTML', 'SI', 'saya mau bertanya, kenapa cinta tidak pernah lagi'),
	(9, 'Gracella Edrea Japriadi', 'cela@gmail.com', 3, '2026-12-06', 'saran', 'CSS', 'SI', 'Cheese puff'),
	(10, 'Steven Rich Valentino', 'rich@kaya.com', 2, '2026-12-07', 'pertanyaan', 'CSS', 'TI', 'saya suka yang cantik cantik'),
	(11, 'Surya Citra Paloh', 'paloh@gmail.com', 1, '2026-12-07', 'pertanyaan', 'HTML, CSS', 'SI', 'Hore saya pindah ke TI karena ada kelvin yang ganteng'),
	(12, 'Cinta Bunda Feliani', 'cinta@feliani.com', 3, '2026-06-19', 'saran', 'HTML', 'SI', 'saya rajin belajar, agar orangtua saya bangga kepada saya. hore saya senang'),
	(13, 'Surya Citra Febriani', 'surya@febriani.com', 2, '2026-06-19', 'saran', 'CSS', 'TI', 'Hore saya pindah ke TI karena ada kelvin yang ganteng kurang cantik'),
	(14, 'Gracella Edrea Japriadi', 'cela@gmail.com', 3, '2026-12-01', 'pertanyaan', 'CSS', 'TI', 'Kapan UAS pak? saya sudah tidak sabar menguji ilmu yang sudah saya peroleh');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
