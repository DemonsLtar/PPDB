-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 19, 2026 at 12:55 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.24

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ppdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `berkas`
--

CREATE TABLE `berkas` (
  `id` int NOT NULL,
  `pendaftaran_id` int NOT NULL,
  `pas_foto` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ijazah` varchar(255) DEFAULT NULL,
  `nilai` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `berkas`
--

INSERT INTO `berkas` (`id`, `pendaftaran_id`, `pas_foto`, `created_at`, `ijazah`, `nilai`) VALUES
(2, 1, '1775584064_foto.jpg', '2026-04-07 17:01:03', NULL, NULL),
(3, 3, '1775614656_foto.jpg', '2026-04-08 02:17:37', '1775614657_ijazah.jpg', '1775614657_nilai.pdf'),
(4, 6, '1775747299_foto.png', '2026-04-09 15:08:19', '1775749545_ijazah.pdf', '1775749545_nilai.pdf'),
(5, 7, '1775750152_foto.png', '2026-04-09 15:55:52', '1775750152_ijazah.png', '1775750152_nilai.pdf'),
(6, 8, '1775781478_foto.png', '2026-04-10 00:37:58', '1775781478_ijazah.png', '1775781478_nilai.pdf'),
(7, 9, '1775792274_foto.png', '2026-04-10 03:37:54', '1775792332_ijazah.png', '1775792274_nilai.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `jk` enum('L','P') DEFAULT NULL,
  `asal_sekolah` varchar(100) NOT NULL,
  `jurusan` varchar(50) NOT NULL,
  `status` enum('belum','menunggu','lulus','tidak lulus') DEFAULT 'belum',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `agama` varchar(50) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text,
  `ayah` varchar(100) DEFAULT NULL,
  `hp_ayah` varchar(20) DEFAULT NULL,
  `ibu` varchar(100) DEFAULT NULL,
  `hp_ibu` varchar(20) DEFAULT NULL,
  `motivasi` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pendaftaran`
--

INSERT INTO `pendaftaran` (`id`, `user_id`, `nama`, `jk`, `asal_sekolah`, `jurusan`, `status`, `created_at`, `tempat_lahir`, `tanggal_lahir`, `agama`, `no_hp`, `alamat`, `ayah`, `hp_ayah`, `ibu`, `hp_ibu`, `motivasi`) VALUES
(1, 7, 'Rifda Nabil Ramadani', 'P', 'SMP Muhamadiyah 3 Balikpapan', 'RPL', 'menunggu', '2026-04-07 15:19:28', 'Penajam', '2007-10-03', 'Islam', '082154975940', 'SABITAH NUR TRAVEL', 'Jumadil', '081325025311', 'Erna Fitriani', '082154975949', 'SEBAB AKU CINTA ISFI'),
(2, 8, 'Rifda Nabil Ramadani', 'L', 'SMP Muhamadiyah 3 Balikpapan', 'RPL', 'menunggu', '2026-04-08 02:08:02', 'Penajam', '2007-10-03', 'Islam', '082154975940', 'SABITAH NUR TRAVEL', 'Jumadil', '081325025311', 'Erna Fitriani', '082154975940', 'happy'),
(3, 9, 'J.K.Rowling', 'P', 'SMP Muhamadiyah 3 Balikpapan', 'RPL', 'menunggu', '2026-04-08 02:16:56', 'KOPO', '2010-10-10', 'ISLAM', '082154975940', 'Jalan Flamboyan V No.5B, RT.042/RW.001, Sungai Miai, Kec. Banjarmasin Utara, Kota Banjarmasin, Kalimantan Selatan 70123', 'Jumadil', '081325025311', 'Erna Fitriani', '082154975940', 'SENANG'),
(6, 10, 'amins mukmin', 'L', 'smp 7 alalak', 'RPL', 'lulus', '2026-04-09 15:07:14', 'Palangkaraya', '2007-03-09', 'Kristen Protestan', '08595542236', '', 'ilham', '085957574989', 'firma', '085957570988', 'kren'),
(7, 11, 'iman nul hakim', 'L', 'SMPN 3 Banjarmasinn', 'Farmasi', 'menunggu', '2026-04-09 15:54:58', 'Banjarmasin', '2007-06-13', 'Islam', '085955423365', 'jl. sutoyo', 'Mukhlas', '085956545152', 'Luna', '085657595854', 'muaantep poll'),
(8, 12, 'Ananda ferdinand', 'L', 'SMPN 14 Banjarmasin', 'RPL', 'lulus', '2026-04-10 00:36:48', 'Banjarmasin', '2008-04-10', 'Islam', '0848918948154548', 'Jalan Sungai Lulut', 'Udin', '0834654334432342', 'Maya', '08645234535256', 'kada di terima di negeri'),
(9, 14, 'Max Verstappens', 'L', 'SMPN 2', 'Farmasi', 'lulus', '2026-04-10 03:36:37', 'Belanda', '2005-07-10', 'Kristen', '0859565656', 'jl sutoyo', 'Jos Vertasppen', '0859599553', 'Maya verstappen', '025359654', 'sekolahny keren');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('siswa','admin') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `role`, `created_at`) VALUES
(7, 'Rifda Nabil Ramadani', 'rifdanabilr03@gmail.com', '$2y$10$Nm4Dtis6oaqjC8gg6wNqeu2TtjnIVU5GazPA0YVIdZQd1qKfHpzqy', 'siswa', '2026-04-05 16:00:48'),
(8, 'dappi', 'dappi@admin.com', '123', 'admin', '2026-04-07 17:59:04'),
(9, 'J.K.Rowling', 'andirifki@yahoo.com', '$2y$10$5Ol5kz7Y42ATyOmegW0JVOzNBssAOi.1G8ZfDyNv/HaDHXXUW.Dda', 'siswa', '2026-04-08 02:16:01'),
(10, 'amin', 'amin@gmail.com', '$2y$12$NZLFgnkL5foN400uUu4pMOmQddnW8FLkm0E.h1DKYn0A7ynpGdHOu', 'siswa', '2026-04-09 15:06:43'),
(11, 'iman', 'iman@gmail.com', '$2y$12$3C5enJ33S1Ts7R7Fmcc8fOmLhwzXIFCc.0aDn5eoq9fL9taWZlZWW', 'siswa', '2026-04-09 15:52:17'),
(12, 'Nanda', 'nanda@gmail.com', '$2y$12$DLD1mhTLfVLA7qpa1V8I2.pSSBiGiknB8tgh7vnqgHBObD8Fq25GW', 'siswa', '2026-04-10 00:33:52'),
(13, 'sidiq', 'sidiq@gmail.com', '$2y$12$kFXHBG1gaJkTcJh9Z4UODejAHUt8NsQhWrneBe5a7crTR858DhBbG', 'siswa', '2026-04-10 00:43:12'),
(14, 'Max', 'max@gmail.com', '$2y$12$uBQy28RWhj0lkMkiCaLecOCB7ZmOl9impJovHnlmdmMFIk9PXtYf6', 'siswa', '2026-04-10 03:34:40');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `berkas`
--
ALTER TABLE `berkas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pendaftaran_id` (`pendaftaran_id`);

--
-- Indexes for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `berkas`
--
ALTER TABLE `berkas`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `berkas`
--
ALTER TABLE `berkas`
  ADD CONSTRAINT `berkas_ibfk_1` FOREIGN KEY (`pendaftaran_id`) REFERENCES `pendaftaran` (`id`);

--
-- Constraints for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `pendaftaran_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
