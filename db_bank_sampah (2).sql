-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 16, 2026 at 04:19 PM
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
-- Database: `db_bank_sampah`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_transaksi`
--

CREATE TABLE `detail_transaksi` (
  `id_detail` int NOT NULL,
  `id_transaksi` int NOT NULL,
  `id_jenis` int NOT NULL,
  `berat_kg` decimal(10,2) NOT NULL,
  `harga_per_kg` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `detail_transaksi`
--

INSERT INTO `detail_transaksi` (`id_detail`, `id_transaksi`, `id_jenis`, `berat_kg`, `harga_per_kg`, `subtotal`) VALUES
(1, 1, 4, '6.00', '1000.00', '6000.00'),
(2, 3, 3, '7.00', '2500.00', '17500.00'),
(3, 5, 1, '6.00', '2000.00', '12000.00'),
(4, 7, 4, '6.00', '1000.00', '6000.00');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_sampah`
--

CREATE TABLE `jenis_sampah` (
  `id_jenis` int NOT NULL,
  `id_kategori` int DEFAULT NULL,
  `nama_sampah` varchar(100) NOT NULL,
  `foto_jenis` varchar(255) DEFAULT NULL,
  `harga_per_kg` decimal(12,2) NOT NULL,
  `satuan` varchar(20) NOT NULL DEFAULT 'kg',
  `status` varchar(20) NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jenis_sampah`
--

INSERT INTO `jenis_sampah` (`id_jenis`, `id_kategori`, `nama_sampah`, `foto_jenis`, `harga_per_kg`, `satuan`, `status`) VALUES
(1, 1, 'Plastik', NULL, '2000.00', 'kg', 'aktif'),
(2, 2, 'Kertas', NULL, '1500.00', 'kg', 'aktif'),
(3, 3, 'Kardus', NULL, '2500.00', 'kg', 'aktif'),
(4, 4, 'Botol Kaca', NULL, '1000.00', 'kg', 'aktif'),
(5, 5, 'Logam', NULL, '5000.00', 'kg', 'aktif'),
(7, 4, 'botol', '0b7bda009d7cbf557bf300ce519dc183.png', '7000.00', 'Kg', 'aktif'),
(8, 3, 'kertass kardus', '9ede994c5b696250667e56f802c93408.png', '2000.00', 'Kg', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_sampah`
--

CREATE TABLE `kategori_sampah` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `foto_kategori` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_sampah`
--

INSERT INTO `kategori_sampah` (`id_kategori`, `nama_kategori`, `foto_kategori`, `status`) VALUES
(1, 'Plastik', NULL, 'aktif'),
(2, 'Kertas', NULL, 'aktif'),
(3, 'Kardus', NULL, 'aktif'),
(4, 'Botol Kaca', NULL, 'aktif'),
(5, 'Logam', NULL, 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `nasabah`
--

CREATE TABLE `nasabah` (
  `id_nasabah` int NOT NULL,
  `id_user` int NOT NULL,
  `no_anggota` varchar(20) NOT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `alamat` text,
  `tanggal_daftar` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `nasabah`
--

INSERT INTO `nasabah` (`id_nasabah`, `id_user`, `no_anggota`, `no_hp`, `alamat`, `tanggal_daftar`) VALUES
(1, 1, 'NSB2026120811505277', '098765432', 'karawang', '2026-12-08');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int NOT NULL,
  `kode_transaksi` varchar(30) NOT NULL,
  `id_nasabah` int NOT NULL,
  `id_petugas` int NOT NULL,
  `tipe_transaksi` varchar(20) NOT NULL,
  `tanggal_transaksi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_nilai` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` varchar(20) NOT NULL DEFAULT 'BERHASIL',
  `catatan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `kode_transaksi`, `id_nasabah`, `id_petugas`, `tipe_transaksi`, `tanggal_transaksi`, `total_nilai`, `status`, `catatan`) VALUES
(1, 'SETOR2026120813293750', 1, 2, 'setor', '2026-12-08 20:29:37', '6000.00', 'BERHASIL', NULL),
(2, 'TARIK2026120813361394', 1, 2, 'penarikan', '2026-12-08 20:36:13', '2000.00', 'BERHASIL', NULL),
(3, 'SETOR2026120817185644', 1, 2, 'setor', '2026-12-09 00:18:56', '17500.00', 'BERHASIL', NULL),
(4, 'TARIK2026120818583185', 1, 2, 'penarikan', '2026-12-09 01:58:31', '5000.00', 'BERHASIL', NULL),
(5, 'SETOR2026121219514822', 1, 2, 'setor', '2026-12-13 02:51:48', '12000.00', 'BERHASIL', NULL),
(6, 'TARIK2026121313115714', 1, 2, 'penarikan', '2026-12-13 20:11:57', '5000.00', 'BERHASIL', NULL),
(7, 'SETOR2026121313121541', 1, 2, 'setor', '2026-12-13 20:12:15', '6000.00', 'BERHASIL', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `nama_lengkap`, `username`, `password`, `role`, `status`, `created_at`) VALUES
(1, 'Linda', 'Lindadida', '$2y$10$PmApWGUa.yvxdckoPrBwZuL6MqqlYRbjKPfe1xpVSl02pJoPKSYuq', 'nasabah', 'aktif', '2026-12-08 11:50:52'),
(2, 'Petugas Bank Sampah', 'petugas01', '$2y$10$wEYFDu2vhJkUOPTFvDrzEuI6MQfnx2kpbeLHdJCYsrewN8vJAmhbG', 'petugas', 'aktif', '2026-12-08 13:27:20'),
(3, 'Administrator', 'admin', '$2y$10$K.a7GSoAEQY1lXbjMsGE..v4eR2Ikwugw1grQ3yFECbH.mij81YVq', 'admin', 'aktif', '2026-12-08 17:14:10');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_saldo_nasabah`
-- (See below for the actual view)
--
CREATE TABLE `view_saldo_nasabah` (
`id_nasabah` int
,`nama_lengkap` varchar(100)
,`no_anggota` varchar(20)
,`saldo` decimal(34,2)
);

-- --------------------------------------------------------

--
-- Structure for view `view_saldo_nasabah`
--
DROP TABLE IF EXISTS `view_saldo_nasabah`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_saldo_nasabah`  AS SELECT `n`.`id_nasabah` AS `id_nasabah`, `u`.`nama_lengkap` AS `nama_lengkap`, `n`.`no_anggota` AS `no_anggota`, coalesce(sum((case when (`t`.`tipe_transaksi` = 'SETOR') then `t`.`total_nilai` when (`t`.`tipe_transaksi` = 'PENARIKAN') then -(`t`.`total_nilai`) else 0 end)),0) AS `saldo` FROM ((`nasabah` `n` join `users` `u` on((`n`.`id_user` = `u`.`id_user`))) left join `transaksi` `t` on(((`n`.`id_nasabah` = `t`.`id_nasabah`) and (`t`.`status` = 'BERHASIL')))) GROUP BY `n`.`id_nasabah`, `u`.`nama_lengkap`, `n`.`no_anggota``no_anggota`  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_transaksi` (`id_transaksi`),
  ADD KEY `id_jenis` (`id_jenis`);

--
-- Indexes for table `jenis_sampah`
--
ALTER TABLE `jenis_sampah`
  ADD PRIMARY KEY (`id_jenis`),
  ADD KEY `fk_jenis_kategori` (`id_kategori`);

--
-- Indexes for table `kategori_sampah`
--
ALTER TABLE `kategori_sampah`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indexes for table `nasabah`
--
ALTER TABLE `nasabah`
  ADD PRIMARY KEY (`id_nasabah`),
  ADD UNIQUE KEY `id_user` (`id_user`),
  ADD UNIQUE KEY `no_anggota` (`no_anggota`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD UNIQUE KEY `kode_transaksi` (`kode_transaksi`),
  ADD KEY `id_nasabah` (`id_nasabah`),
  ADD KEY `id_petugas` (`id_petugas`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jenis_sampah`
--
ALTER TABLE `jenis_sampah`
  MODIFY `id_jenis` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `kategori_sampah`
--
ALTER TABLE `kategori_sampah`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `nasabah`
--
ALTER TABLE `nasabah`
  MODIFY `id_nasabah` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD CONSTRAINT `detail_transaksi_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`),
  ADD CONSTRAINT `detail_transaksi_ibfk_2` FOREIGN KEY (`id_jenis`) REFERENCES `jenis_sampah` (`id_jenis`);

--
-- Constraints for table `jenis_sampah`
--
ALTER TABLE `jenis_sampah`
  ADD CONSTRAINT `fk_jenis_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_sampah` (`id_kategori`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `nasabah`
--
ALTER TABLE `nasabah`
  ADD CONSTRAINT `nasabah_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_nasabah`) REFERENCES `nasabah` (`id_nasabah`),
  ADD CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`id_petugas`) REFERENCES `users` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
