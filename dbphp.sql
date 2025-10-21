-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 21 Okt 2025 pada 07.55
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbphp`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbphp`
--

CREATE TABLE `tbphp` (
  `Id` int(11) NOT NULL,
  `Nama` varchar(225) NOT NULL,
  `Pesan` text NOT NULL,
  `Create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbphp`
--

INSERT INTO `tbphp` (`Id`, `Nama`, `Pesan`, `Create_at`) VALUES
(1, 'Maya Agnesia Sani Kolne', 'Haiii', '2025-10-05 17:00:00'),
(2, 'Felix', 'Annyeong', '2025-10-06 17:00:00'),
(3, 'Mingyu', 'Posisi', '2025-10-07 17:00:00'),
(4, 'Cha enwoo', 'Ganteng polll', '2025-10-08 17:00:00'),
(8, 'Jeonghan', 'p, inpo mabar', '2025-10-18 09:02:59'),
(9, 'Minghao', 'Cakeppp', '2025-10-18 09:01:35'),
(10, 'Daehoon', 'p, inpo pengajian', '2025-10-18 09:02:30'),
(13, 'Lee Min Hoo', 'Saranghae', '2025-10-18 08:59:09'),
(14, 'Park Seo Joon', 'p, serlok', '2025-10-18 08:59:14');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_detailpenjualan`
--

CREATE TABLE `tb_detailpenjualan` (
  `Id_Detail` int(11) NOT NULL,
  `Id_Penjualan` int(11) DEFAULT NULL,
  `Id_Produk` int(11) DEFAULT NULL,
  `Jumlah_Produk` int(11) DEFAULT NULL,
  `Sub_Total` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_pelanggan`
--

CREATE TABLE `tb_pelanggan` (
  `Id_Pelanggan` int(11) NOT NULL,
  `Nama_Pelanggan` varchar(255) DEFAULT NULL,
  `Alamat_Pelanggan` text DEFAULT NULL,
  `No_Telp_Pelanggan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_penjualan`
--

CREATE TABLE `tb_penjualan` (
  `Id_Penjualan` int(11) NOT NULL,
  `Tanggal_Penjualan` date DEFAULT NULL,
  `Total_Harga` int(11) DEFAULT NULL,
  `Id_Pelanggan` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_produk`
--

CREATE TABLE `tb_produk` (
  `Id_Produk` int(11) NOT NULL,
  `Nama_Produk` varchar(255) DEFAULT NULL,
  `Harga_Produk` int(11) DEFAULT NULL,
  `Stok_Produk` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_user`
--

CREATE TABLE `tb_user` (
  `Id_User` int(11) NOT NULL,
  `Nama` varchar(255) DEFAULT NULL,
  `Username` varchar(225) DEFAULT NULL,
  `Password` varchar(255) DEFAULT NULL,
  `Level` varchar(225) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tbphp`
--
ALTER TABLE `tbphp`
  ADD PRIMARY KEY (`Id`);

--
-- Indeks untuk tabel `tb_detailpenjualan`
--
ALTER TABLE `tb_detailpenjualan`
  ADD PRIMARY KEY (`Id_Detail`);

--
-- Indeks untuk tabel `tb_pelanggan`
--
ALTER TABLE `tb_pelanggan`
  ADD PRIMARY KEY (`Id_Pelanggan`);

--
-- Indeks untuk tabel `tb_penjualan`
--
ALTER TABLE `tb_penjualan`
  ADD PRIMARY KEY (`Id_Penjualan`);

--
-- Indeks untuk tabel `tb_produk`
--
ALTER TABLE `tb_produk`
  ADD PRIMARY KEY (`Id_Produk`);

--
-- Indeks untuk tabel `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`Id_User`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tbphp`
--
ALTER TABLE `tbphp`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `tb_detailpenjualan`
--
ALTER TABLE `tb_detailpenjualan`
  MODIFY `Id_Detail` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_pelanggan`
--
ALTER TABLE `tb_pelanggan`
  MODIFY `Id_Pelanggan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_penjualan`
--
ALTER TABLE `tb_penjualan`
  MODIFY `Id_Penjualan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_produk`
--
ALTER TABLE `tb_produk`
  MODIFY `Id_Produk` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `Id_User` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
