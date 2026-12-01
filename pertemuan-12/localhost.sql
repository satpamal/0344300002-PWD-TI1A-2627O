-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 01, 2026 at 12:25 PM
-- Server version: 8.0.30
-- PHP Version: 8.4.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pwd_2611510004`
--
CREATE DATABASE IF NOT EXISTS `db_pwd_2611510004` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `db_pwd_2611510004`;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kontak_2611510004`
--

CREATE TABLE `tbl_kontak_2611510004` (
  `id` int NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `semester` tinyint NOT NULL,
  `tanggal` date NOT NULL,
  `jenis_pesan` varchar(20) NOT NULL,
  `minat` varchar(50) NOT NULL,
  `prodi` varchar(2) NOT NULL,
  `pesan` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_kontak_2611510004`
--

INSERT INTO `tbl_kontak_2611510004` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES
(3, 'Surya Abraham Lincon', 'ganteng@banget.com', 2, '2026-11-22', 'pertanyaan', 'HTML, CSS', 'SI', 'saya mau menjadi perwira dengan istri soleha cantik'),
(4, 'Dhea Ananda', 'cantik@banget.com', 1, '2026-11-21', 'pertanyaan', 'CSS', 'TI', 'saya mau menjadi istri perwira'),
(7, 'Aldi Doang', 'aldi@ganteng.com', 3, '2026-11-13', 'pertanyaan', 'CSS', 'TI', 'ringo sayang aldi sebagai teman');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_uas_2611510004`
--

CREATE TABLE `tbl_uas_2611510004` (
  `id` int NOT NULL,
  `namalengkap` varchar(60) DEFAULT NULL,
  `jenkel` varchar(1) DEFAULT NULL,
  `tinggi` smallint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_uas_nim`
--

CREATE TABLE `tbl_uas_nim` (
  `id` int NOT NULL,
  `namalengkap` varchar(60) NOT NULL,
  `jenkel` varchar(1) NOT NULL,
  `tinggi` smallint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_kontak_2611510004`
--
ALTER TABLE `tbl_kontak_2611510004`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_uas_2611510004`
--
ALTER TABLE `tbl_uas_2611510004`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_uas_nim`
--
ALTER TABLE `tbl_uas_nim`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_kontak_2611510004`
--
ALTER TABLE `tbl_kontak_2611510004`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tbl_uas_2611510004`
--
ALTER TABLE `tbl_uas_2611510004`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_uas_nim`
--
ALTER TABLE `tbl_uas_nim`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
