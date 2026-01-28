-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 28, 2026 at 04:51 AM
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
-- Database: `db_artikel_edukasi`
--

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` int(11) NOT NULL,
  `judul` varchar(100) DEFAULT NULL,
  `isi` text DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `id_kategori` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `articles`
--

INSERT INTO `articles` (`id`, `judul`, `isi`, `gambar`, `id_kategori`) VALUES
(2, 'Belajar API', 'API digunakan sebagai penghubung antara aplikasi dan database.', 'api.png', 2),
(3, 'Mobile Computing', 'Mobile computing memungkinkan aplikasi berjalan di perangkat bergerak.', 'mobile.png', 1),
(4, 'Teknologi AI', 'AI adalah kecerdasan buatan', NULL, 1),
(6, 'Apa itu Flutter', 'Flutter adalah framework UI dari Google untuk membuat aplikasi mobile.', NULL, 1),
(9, 'Cloud Computing', 'Cloud computing memungkinkan penyimpanan dan pengolahan data secara online.', NULL, 1),
(13, 'Manfaat Membaca Buku', 'Membaca buku meningkatkan wawasan dan kemampuan berpikir kritis.', NULL, 2),
(14, 'Belajar Mandiri', 'Belajar mandiri melatih disiplin dan tanggung jawab siswa.', NULL, 2),
(15, 'Peran Guru di Era Digital', 'Guru berperan sebagai fasilitator dalam pembelajaran modern.', NULL, 2),
(16, 'Pola Hidup Sehat', 'Pola hidup sehat menjaga tubuh tetap bugar dan produktif.', NULL, 3),
(17, 'Manfaat Olahraga', 'Olahraga rutin meningkatkan kesehatan jantung dan stamina.', NULL, 3),
(18, 'Pentingnya Tidur Cukup', 'Tidur cukup membantu proses pemulihan tubuh dan otak.', NULL, 3),
(19, 'Kesehatan Mental', 'Kesehatan mental sama pentingnya dengan kesehatan fisik.', NULL, 3);

-- --------------------------------------------------------

--
-- Table structure for table `artikel`
--

CREATE TABLE `artikel` (
  `id` int(11) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `isi` text NOT NULL,
  `gambar` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artikel`
--

INSERT INTO `artikel` (`id`, `judul`, `isi`, `gambar`, `created_at`) VALUES
(1, 'Teknologi', 'Teknologi adalah penerapan ilmu pengetahuan untuk menciptakan alat, sistem, dan inovasi yang memudahkan aktivitas manusia di berbagai bidang kehidupan.', 'teknologi.png', '2026-01-17 09:06:10'),
(2, 'Pendidikan', 'Pendidikan adalah proses pembelajaran yang bertujuan untuk mengembangkan pengetahuan, keterampilan, dan karakter manusia agar menjadi pribadi yang berkualitas.', 'pendidikan.png', '2026-01-17 09:06:10'),
(3, 'Kesehatan', 'Kesehatan adalah kondisi fisik dan mental yang seimbang sehingga seseorang dapat menjalani aktivitas sehari-hari secara optimal.', 'kesehatan.png', '2026-01-17 09:06:10');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int(11) NOT NULL,
  `nama_kategori` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`) VALUES
(1, 'Teknologi Update'),
(2, 'Pendidikan'),
(5, 'Kesehatan'),
(9, 'olahraga');

-- --------------------------------------------------------

--
-- Table structure for table `tentang`
--

CREATE TABLE `tentang` (
  `id` int(11) NOT NULL,
  `nama_aplikasi` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `pembuat` varchar(100) DEFAULT NULL,
  `versi` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tentang`
--

INSERT INTO `tentang` (`id`, `nama_aplikasi`, `deskripsi`, `pembuat`, `versi`) VALUES
(2, 'wa', 'whatsap', 'siap', '1.2'),
(3, 'whatsapp', 'keren', 'ical', '1.1');

-- --------------------------------------------------------

--
-- Table structure for table `ulasan`
--

CREATE TABLE `ulasan` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `rating` int(11) NOT NULL,
  `komentar` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ulasan`
--

INSERT INTO `ulasan` (`id`, `nama`, `rating`, `komentar`, `created_at`) VALUES
(2, 'Siti', 4, 'Tampilannya bagus, tapi bisa ditambah fitur', '2026-01-18 09:47:59'),
(7, 'Faizal', 5, 'Aplikasinya sangat membantu', '2026-01-18 10:19:37'),
(9, 'Gusty', 5, 'artikelnya mudah dimengerti', '2026-01-18 10:41:56'),
(11, 'reihan', 5, 'menarik untuk dibaca dan cukup membantu', '2026-01-18 10:52:38'),
(14, 'reihan', 2, 'menarik untuk dibaca dan cukup membantu', '2026-01-22 18:08:14');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(1, 'faizal', '12345'),
(2, 'faisal', 'faisalaly'),
(3, 'fadly', 'fadly');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `artikel`
--
ALTER TABLE `artikel`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tentang`
--
ALTER TABLE `tentang`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ulasan`
--
ALTER TABLE `ulasan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `artikel`
--
ALTER TABLE `artikel`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tentang`
--
ALTER TABLE `tentang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ulasan`
--
ALTER TABLE `ulasan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
