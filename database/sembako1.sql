-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2025 at 04:43 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sembako1`
--

-- --------------------------------------------------------

--
-- Table structure for table `berita`
--

CREATE TABLE `berita` (
  `berita_id` int(5) NOT NULL,
  `judul` varchar(100) NOT NULL,
  `isi` longtext NOT NULL,
  `input_by` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daftar`
--

CREATE TABLE `daftar` (
  `id` int(50) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `stok` enum('Tersedia','Kosong') NOT NULL,
  `harga` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `daftar`
--

INSERT INTO `daftar` (`id`, `nama`, `stok`, `harga`) VALUES
(1, 'Beras', 'Tersedia', '14.000/kg'),
(2, 'Gula Pasir', 'Tersedia', '12.000/kg'),
(4, 'Telur Ayam', 'Tersedia', '2.000/butir'),
(5, 'Daging Ayam', 'Tersedia', '30.000/kg'),
(6, 'Ikan Teri', 'Tersedia', '25.000/kg'),
(7, 'Sayur Bayam', 'Tersedia', '5.000/ikat'),
(8, 'Sayur Kangkung', 'Tersedia', '5.000/ikat'),
(9, 'Bawang Merah', 'Tersedia', '20.000/kg'),
(10, 'Bawang Putih', 'Tersedia', '15.000/kg'),
(11, 'Kentang', 'Tersedia', '10.000/kg'),
(12, 'Wortel', 'Tersedia', '8.000/kg'),
(13, 'Tomat', 'Tersedia', '10.000/kg'),
(14, 'Cabe Rawit', 'Tersedia', '30.000/kg'),
(15, 'Cabe Merah', 'Tersedia', '20.000/kg'),
(16, 'Kopi Kapal Api', 'Tersedia', '50.000/kg'),
(17, 'Teh Sariwangi', 'Tersedia', '30.000/kg'),
(18, 'Susu UHT', 'Tersedia', '15.000/liter'),
(19, 'Keju Kraft', 'Tersedia', '50.000/kg'),
(20, 'Roti Sari Ruma', 'Tersedia', '2.000/biji'),
(21, 'Kue Lapis', 'Tersedia', '5.000/biji'),
(22, 'Es Krim Wall\'s', 'Tersedia', '20.000/liter'),
(23, 'Jus Buah', 'Tersedia', '15.000/glas'),
(24, 'Air Mineral', 'Tersedia', '5.000/botol'),
(25, 'Sabun', 'Tersedia', '10.000/biji'),
(26, 'Pasta Gigi Pepsodent', 'Tersedia', '15.000/tube'),
(27, 'Shampoo Pantene', 'Tersedia', '20.000/botol'),
(28, 'Sikat Gigi Oral-B', 'Tersedia', '5.000/biji'),
(29, 'Tissue Rose Brand', 'Tersedia', '10.000/roll'),
(30, 'Garam', 'Tersedia', '5.000/kg'),
(31, 'Minyak Goreng', 'Tersedia', '15.500/kg'),
(32, 'Pulsa', 'Tersedia', 'admin 2000'),
(33, 'minyak telon', 'Tersedia', '10.0000/btl');

-- --------------------------------------------------------

--
-- Table structure for table `komentar`
--

CREATE TABLE `komentar` (
  `komentar_id` int(5) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `pesan` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `komentar`
--

INSERT INTO `komentar` (`komentar_id`, `nama`, `email`, `pesan`, `date`) VALUES
(2, 'Budi', 'budi@gmail.com', 'Secara desain sudah bisa, tetapi sebaiknya dilakukan update secara berkala pada website agar lebih informatif ', '2023-12-18 03:05:51'),
(3, 'Delta', 'delta@yahoo.com', 'Tes saja ', '2023-12-18 03:06:29'),
(0, 'adi', 'mamri26@gmail.com', 'bungul\r\n\r\n', '2025-11-21 10:02:50');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `mahasiswa_id` int(5) NOT NULL,
  `nim` char(8) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `alamat` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`mahasiswa_id`, `nim`, `nama`, `jenis_kelamin`, `alamat`) VALUES
(1, '00000008', 'Alfa Delta', 'Perempuan', 'Medan Kota'),
(2, '00000002', 'Bravo', 'Laki-laki', 'Medan');

-- --------------------------------------------------------

--
-- Table structure for table `memesan`
--

CREATE TABLE `memesan` (
  `nama` varchar(50) NOT NULL,
  `no` varchar(50) NOT NULL,
  `barang` varchar(50) NOT NULL,
  `jumlah` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `memesan`
--

INSERT INTO `memesan` (`nama`, `no`, `barang`, `jumlah`) VALUES
('kevin', '085283086500', 'beras', '1kg'),
('tiwi', '081360273146', 'gula', '2kg'),
('kolis', '088888888888', 'gula', '2kg'),
('dea', '087344393988', 'beras', '5kg'),
('wili', '078776776656', 'beras', 'kg'),
('Rizky', '085283086500', 'minyak goreng', '2kg'),
('adi', '085283086500', 'gula', '3kg');

-- --------------------------------------------------------

--
-- Table structure for table `pesan`
--

CREATE TABLE `pesan` (
  `nama` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `no` varchar(50) NOT NULL,
  `alamat` varchar(50) NOT NULL,
  `pesan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesan`
--

INSERT INTO `pesan` (`nama`, `email`, `no`, `alamat`, `pesan`) VALUES
('Rizky fauzan', 'rizkyfauzan0409@gmail.com', '082272529234', 'sungai ular', ' antarkan minyak goreng kerumah ya mbak');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(254) NOT NULL,
  `email` varchar(50) NOT NULL,
  `token` char(128) DEFAULT NULL,
  `status` char(1) DEFAULT NULL,
  `foto` varchar(50) NOT NULL,
  `last_login` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `username`, `password`, `email`, `token`, `status`, `foto`, `last_login`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', 'roberto.kakaban@yahoo.com', 'c0e024d9200b5705bc4804722636378a', '1', '2025-11-21-19-59-17.jpg', '2025-12-05 22:30:36'),
(2, 'desi', '069e2dd171f61ecffb845190a7adf425', 'desiarmita12@gmail.com', 'e991c979465ee215732fd04f2ea74940', '1', '', '2025-12-05 22:47:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `daftar`
--
ALTER TABLE `daftar`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`mahasiswa_id`),
  ADD UNIQUE KEY `nim` (`nim`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `daftar`
--
ALTER TABLE `daftar`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `mahasiswa_id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
