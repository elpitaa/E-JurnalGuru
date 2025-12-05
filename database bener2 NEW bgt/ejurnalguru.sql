-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 08, 2025 at 04:14 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ejurnalguru`
--

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_mengajar`
--

CREATE TABLE `jadwal_mengajar` (
  `id_jadwal_mengajar` int NOT NULL,
  `id_user` int NOT NULL,
  `id_kelas` int NOT NULL,
  `id_jam_pelajaran` int NOT NULL,
  `id_mata_pelajaran` int NOT NULL,
  `id_tahun_ajaran` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jadwal_mengajar`
--

INSERT INTO `jadwal_mengajar` (`id_jadwal_mengajar`, `id_user`, `id_kelas`, `id_jam_pelajaran`, `id_mata_pelajaran`, `id_tahun_ajaran`) VALUES
(1, 4, 1, 1, 3, 1),
(3, 1, 1, 1, 2, 1),
(4, 1, 2, 1, 2, 1),
(5, 1, 2, 1, 1, 1),
(6, 6, 1, 1, 3, 2),
(7, 1, 4, 1, 2, 2),
(9, 8, 1, 1, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `jam_pelajaran`
--

CREATE TABLE `jam_pelajaran` (
  `id_jam_pelajaran` int NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `hari` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jam_pelajaran`
--

INSERT INTO `jam_pelajaran` (`id_jam_pelajaran`, `jam_mulai`, `jam_selesai`, `hari`) VALUES
(1, '07:00:00', '08:00:00', 'Senin'),
(3, '08:15:00', '09:00:00', 'Rabu');

-- --------------------------------------------------------

--
-- Table structure for table `jurnal_guru`
--

CREATE TABLE `jurnal_guru` (
  `id_jurnal_guru` int NOT NULL,
  `id_jadwal_mengajar` int NOT NULL,
  `id_user` int NOT NULL,
  `use_id_user` int NOT NULL,
  `tanggal` date NOT NULL,
  `materi` text COLLATE utf8mb4_general_ci NOT NULL,
  `jumlah_sakit` int NOT NULL,
  `jumlah_izin` int NOT NULL,
  `jumlah_alpa` int NOT NULL,
  `catatan` text COLLATE utf8mb4_general_ci NOT NULL,
  `status_validasi` int NOT NULL,
  `tanggal_validasi` datetime DEFAULT NULL,
  `catatan_validasi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `dokumentasi_path` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurnal_guru`
--

INSERT INTO `jurnal_guru` (`id_jurnal_guru`, `id_jadwal_mengajar`, `id_user`, `use_id_user`, `tanggal`, `materi`, `jumlah_sakit`, `jumlah_izin`, `jumlah_alpa`, `catatan`, `status_validasi`, `tanggal_validasi`, `catatan_validasi`, `dokumentasi_path`) VALUES
(2, 6, 6, 6, '2025-06-01', 'Aljabar linier dua Variabel', 0, 0, 0, '', 1, NULL, 'ontime', 'dok_1748752783_4089.png'),
(3, 6, 6, 7, '2025-06-01', 'Matrix ', 2, 0, 0, '', 2, '2025-06-01 11:49:14', 'ga ontime kamuu', 'dok_1748752809_5415.png'),
(4, 6, 6, 7, '2025-05-03', 'Segi Banyak', 0, 8, 0, '', 2, '2025-06-01 11:49:23', NULL, 'dok_1748752840_6883.png'),
(5, 9, 8, 8, '2025-06-02', 'Ekonomi Bisnis Syariah', 0, 4, 0, '', 1, NULL, NULL, 'dok_1748828431_6028.png'),
(6, 9, 8, 7, '2025-06-01', 'Perbankan', 1, 0, 0, 'Sakit : Amelia', 2, '2025-06-02 08:43:39', NULL, 'dok_1748828538_6260.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int NOT NULL,
  `nama_kelas` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `tingkat` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `nama_kelas`, `tingkat`) VALUES
(1, 'X IPA 1', '10'),
(2, 'X IPA 2', '10'),
(4, 'X IPA 3', '10');

-- --------------------------------------------------------

--
-- Table structure for table `mata_pelajaran`
--

CREATE TABLE `mata_pelajaran` (
  `id_mata_pelajaran` int NOT NULL,
  `nama_mata_pelajaran` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mata_pelajaran`
--

INSERT INTO `mata_pelajaran` (`id_mata_pelajaran`, `nama_mata_pelajaran`) VALUES
(1, 'Ekonomi'),
(2, 'Akuntansi'),
(3, 'Matematika Wajib'),
(4, 'Geografi');

-- --------------------------------------------------------

--
-- Table structure for table `tahun_ajaran`
--

CREATE TABLE `tahun_ajaran` (
  `id_tahun_ajaran` int NOT NULL,
  `tahun` varchar(11) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tahun_ajaran`
--

INSERT INTO `tahun_ajaran` (`id_tahun_ajaran`, `tahun`) VALUES
(1, '2023/2024'),
(2, '2024/2025');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int NOT NULL,
  `nama_user` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `role` int NOT NULL,
  `no_hp` varchar(20) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `nama_user`, `email`, `password`, `role`, `no_hp`) VALUES
(1, 'elvita', 'elvita@gmail.com', '$2y$10$YSmuubu2Bkob5KykIoEs2uYbTnKbd.iQsM1TkpphI3v1xoq802l6y', 1, '0'),
(2, 'titi', 'titi@gmail.com', '$2y$10$28chm.eyr6BQh9ZLqJ/Onue.JFNVKInU3nhSpSLQMnfj8N9eF4Y1a', 2, '0'),
(3, 'siti', 'siti@gmail.com', '$2y$10$GlR9eFmTiX9Fd0F40A5bKu9PkkPsASu77j/420/EdEKj.ozXiTVLG', 3, '0'),
(4, 'Faizah', 'izaa@gmail.com', '1234', 3, '085807166611'),
(6, 'agil munawar', 'agee@gmail.com', '11111', 1, '08577788899'),
(7, 'icha', 'icha@gmail.com', '99999', 2, '469767'),
(8, 'Nadiatul', 'nadia@gmail.com', '1234', 1, '0812345678');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  ADD PRIMARY KEY (`id_jadwal_mengajar`),
  ADD KEY `fk_user` (`id_user`),
  ADD KEY `fk_kelas` (`id_kelas`),
  ADD KEY `fk_jam_pelajaran` (`id_jam_pelajaran`),
  ADD KEY `fk_mata_pelajaran` (`id_mata_pelajaran`),
  ADD KEY `fk_tahun_ajaran` (`id_tahun_ajaran`);

--
-- Indexes for table `jam_pelajaran`
--
ALTER TABLE `jam_pelajaran`
  ADD PRIMARY KEY (`id_jam_pelajaran`);

--
-- Indexes for table `jurnal_guru`
--
ALTER TABLE `jurnal_guru`
  ADD PRIMARY KEY (`id_jurnal_guru`),
  ADD KEY `fk_jadwal_mengajar` (`id_jadwal_mengajar`),
  ADD KEY `fk_user2` (`use_id_user`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`);

--
-- Indexes for table `mata_pelajaran`
--
ALTER TABLE `mata_pelajaran`
  ADD PRIMARY KEY (`id_mata_pelajaran`);

--
-- Indexes for table `tahun_ajaran`
--
ALTER TABLE `tahun_ajaran`
  ADD PRIMARY KEY (`id_tahun_ajaran`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  MODIFY `id_jadwal_mengajar` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `jam_pelajaran`
--
ALTER TABLE `jam_pelajaran`
  MODIFY `id_jam_pelajaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jurnal_guru`
--
ALTER TABLE `jurnal_guru`
  MODIFY `id_jurnal_guru` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `mata_pelajaran`
--
ALTER TABLE `mata_pelajaran`
  MODIFY `id_mata_pelajaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tahun_ajaran`
--
ALTER TABLE `tahun_ajaran`
  MODIFY `id_tahun_ajaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jadwal_mengajar`
--
ALTER TABLE `jadwal_mengajar`
  ADD CONSTRAINT `fk_jam_pelajaran` FOREIGN KEY (`id_jam_pelajaran`) REFERENCES `jam_pelajaran` (`id_jam_pelajaran`),
  ADD CONSTRAINT `fk_kelas` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`),
  ADD CONSTRAINT `fk_mata_pelajaran` FOREIGN KEY (`id_mata_pelajaran`) REFERENCES `mata_pelajaran` (`id_mata_pelajaran`),
  ADD CONSTRAINT `fk_tahun_ajaran` FOREIGN KEY (`id_tahun_ajaran`) REFERENCES `tahun_ajaran` (`id_tahun_ajaran`),
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`);

--
-- Constraints for table `jurnal_guru`
--
ALTER TABLE `jurnal_guru`
  ADD CONSTRAINT `fk_jadwal_mengajar` FOREIGN KEY (`id_jadwal_mengajar`) REFERENCES `jadwal_mengajar` (`id_jadwal_mengajar`),
  ADD CONSTRAINT `fk_user2` FOREIGN KEY (`use_id_user`) REFERENCES `user` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
