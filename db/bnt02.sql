-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 26 Sep 2025 pada 11.31
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bnt02`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `aspirasi`
--

CREATE TABLE `aspirasi` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `pesan` text NOT NULL,
  `tanggal` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','approved') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `aspirasi`
--

INSERT INTO `aspirasi` (`id`, `nama`, `email`, `pesan`, `tanggal`, `status`) VALUES
(1, 'Selly RA', 'sellyrizkiaprila@gmail.com', 'BNT HAYU!', '2025-09-15 00:27:13', 'approved'),
(8, 'Reyza', 'reyza@gmail.com', 'WELLLL!', '2025-09-20 13:15:41', 'approved');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kegiatan`
--

CREATE TABLE `kegiatan` (
  `id` int(11) NOT NULL,
  `judul` varchar(100) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `foto` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kegiatan`
--

INSERT INTO `kegiatan` (`id`, `judul`, `tanggal`, `foto`) VALUES
(4, 'PERLOMBAAN', '2024-08-15', '20250920174836_perlombaan.jpg'),
(5, 'KREASI SENI', '2024-08-24', '20250920174907_kreasiseni.jpg'),
(6, 'KREASI SENI DESA CIRANGKONG', '2024-08-25', '20250920174949_desa.jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kepengurusan`
--

CREATE TABLE `kepengurusan` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jabatan` varchar(50) NOT NULL,
  `foto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kepengurusan`
--

INSERT INTO `kepengurusan` (`id`, `nama`, `jabatan`, `foto`) VALUES
(3, 'Ajriel Akmal Hakika Dedeng', 'Ketua', 'ketua.png'),
(4, 'Reyza Firansyah A.', 'Anggota', 'rey.png'),
(5, 'Siska Nurfadillah', 'Bendahara 1', 'siska.png'),
(6, 'Fasya Gibran Afgari', 'Bidang Keorganisasian & Kaderisasi', 'gari.png'),
(7, 'Shinta Dian P.', 'Anggota', 'shinta.png'),
(9, 'Anandhita Putria', 'Anggota', 'dita.png'),
(10, 'Fahreza Oktaviani A.', 'Anggota', 'reza.png'),
(11, 'Nadiva Budiarindani', 'Bidang Pemberdayaan Perempuan', 'diva.png'),
(12, 'Wendi Ardina Hidayat', 'Wakil Ketua', 'wakil.png'),
(13, 'Azkha Maulida', 'Bidang Pemberdayaan Perempuan', 'azka.png'),
(16, 'M. Fadilah Sukrisna', 'Anggota', 'fadil.png'),
(17, 'Cika Miranti', 'Anggota', 'cika.png'),
(18, 'Memey Melani', 'Sekretaris 1', 'memey.png'),
(20, 'Sarah Rizki S.', 'Anggota', 'sarah.png'),
(21, 'Rendi Miftahul M.', 'Bidang Olahraga', 'enye.png'),
(22, 'Rizky Anwary', 'Anggota', 'dede.png'),
(23, 'Aira Putri W.', 'Anggota', 'aira.png'),
(25, 'Aira Fitri A.', 'Anggota', 'airacika.png'),
(26, 'Alifvia Mesty', 'Anggota', 'alipia.png'),
(27, 'Taryana', 'Anggota', 'carli.png'),
(29, 'Fahmi Syahril A.', 'Anggota', 'emi.png'),
(30, 'Fika Enjelika', 'Anggota', 'fika.png'),
(31, 'M. Irgi Setia', 'Anggota', 'irgi.png'),
(33, 'Angga Permana', 'Bendahara 2', 'sabam.png'),
(34, 'Selly Rizki Aprila', 'Bidang Kominfo', 'saya.png'),
(35, 'Syifa Fatihah N.W.', 'Anggota', 'syifa.png'),
(36, 'Gustira Bahari', 'Anggota', 'uye.png'),
(37, 'Wazira Lubna H.', 'Anggota', 'zira.png'),
(39, 'Haikal Izamudin', 'Bidang Keorganisasian & Kaderisasi', 'ikal.png'),
(40, 'Fajar Giantara', 'Anggota', 'gigi.png'),
(42, 'Restu Hanggara', 'Anggota', 'restu.png'),
(43, 'Tia Setiadi', 'Anggota', 'obor.png'),
(44, 'Agung Budiman', 'Bidang Kominfo', 'ableh.png'),
(45, 'Habieb Zhikry Wijaya', 'Bidang Keagamaan', 'habieb.png'),
(46, 'Trisna Mulyadi', 'Sekretaris 2', 'trisna.png'),
(47, 'Agam Efry Hidayat', 'Bidang Keorganisasian & Kaderisasi', 'agam.png'),
(48, 'Laela Rostiana', 'Bidang Keagamaan', 'laela.png'),
(49, 'Azi Nurazhia', 'Bidang Sosial', 'ebel.png'),
(50, 'Jihan Ayu Pratiwi', 'Bidang Sosial', 'jihan.png'),
(51, 'Sofia Nurfadilah', 'Bidang Seni & Budaya', 'sofia.png'),
(52, 'Teguh Budiawan', 'Bidang Seni & Budaya', 'teguh.png'),
(53, 'Kaisya Wibiana D.M.', 'Bidang Olahraga', 'kekey.png'),
(54, 'Vian Gustiana', 'Bidang Ekonomi', 'vian.png'),
(55, 'M. Aqiona Naufal H.', 'Bidang Ekonomi', 'agis.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kreativitas`
--

CREATE TABLE `kreativitas` (
  `id` int(11) NOT NULL,
  `judul` varchar(150) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `kategori` varchar(50) NOT NULL,
  `tanggal` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `prestasi`
--

CREATE TABLE `prestasi` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `juara` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id`, `username`, `password`) VALUES
(0, 'admin', 'e2fbc405a59bb52f02c9556c95d57f07');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `aspirasi`
--
ALTER TABLE `aspirasi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kegiatan`
--
ALTER TABLE `kegiatan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kepengurusan`
--
ALTER TABLE `kepengurusan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kreativitas`
--
ALTER TABLE `kreativitas`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `prestasi`
--
ALTER TABLE `prestasi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `aspirasi`
--
ALTER TABLE `aspirasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `kegiatan`
--
ALTER TABLE `kegiatan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `kepengurusan`
--
ALTER TABLE `kepengurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT untuk tabel `kreativitas`
--
ALTER TABLE `kreativitas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `prestasi`
--
ALTER TABLE `prestasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
