-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 21, 2025 at 06:44 PM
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
-- Table structure for table `daftar`
--

CREATE TABLE `daftar` (
  `no` int(50) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `harga` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `daftar`
--

INSERT INTO `daftar` (`no`, `nama`, `harga`) VALUES
(1, 'Beras', '14.000/kg'),
(2, 'Gula Pasir', '12.000/kg'),
(4, 'Telur Ayam', '2.000/butir'),
(5, 'Daging Ayam', '30.000/kg'),
(6, 'Ikan Teri', '25.000/kg'),
(7, 'Sayur Bayam', '5.000/ikat'),
(8, 'Sayur Kangkung', '5.000/ikat'),
(9, 'Bawang Merah', '20.000/kg'),
(10, 'Bawang Putih', '15.000/kg'),
(11, 'Kentang', '10.000/kg'),
(12, 'Wortel', '8.000/kg'),
(13, 'Tomat', '10.000/kg'),
(14, 'Cabe Rawit', '30.000/kg'),
(15, 'Cabe Merah', '20.000/kg'),
(16, 'Kopi Kapal Api', '50.000/kg'),
(17, 'Teh Sariwangi', '30.000/kg'),
(18, 'Susu UHT', '15.000/liter'),
(19, 'Keju Kraft', '50.000/kg'),
(20, 'Roti Sari Ruma', '2.000/biji'),
(21, 'Kue Lapis', '5.000/biji'),
(22, 'Es Krim Wall\'s', '20.000/liter'),
(23, 'Jus Buah', '15.000/glas'),
(24, 'Air Mineral', '5.000/botol'),
(25, 'Sabun', '10.000/biji'),
(26, 'Pasta Gigi Pepsodent', '15.000/tube'),
(27, 'Shampoo Pantene', '20.000/botol'),
(28, 'Sikat Gigi Oral-B', '5.000/biji'),
(29, 'Tissue Rose Brand', '10.000/roll'),
(30, 'Garam', '5.000/kg'),
(31, 'Minyak Goreng', '15.500/kg'),
(32, 'Pulsa', 'admin 2000');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `daftar`
--
ALTER TABLE `daftar`
  ADD PRIMARY KEY (`no`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `daftar`
--
ALTER TABLE `daftar`
  MODIFY `no` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
