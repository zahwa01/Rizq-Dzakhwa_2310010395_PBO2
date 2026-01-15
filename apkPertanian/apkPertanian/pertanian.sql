-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 14 Jan 2026 pada 22.03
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
-- Database: `pertanian`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `data_barang`
--

CREATE TABLE `data_barang` (
  `Kode_Barang` varchar(20) NOT NULL,
  `Nama_barang` varchar(100) DEFAULT NULL,
  `Kategori` varchar(50) DEFAULT NULL,
  `Harga_petani` varchar(50) DEFAULT NULL,
  `Harga_pengepul` varchar(50) DEFAULT NULL,
  `Harga_grosir` varchar(50) DEFAULT NULL,
  `Harga_konsumen` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `data_barang`
--

INSERT INTO `data_barang` (`Kode_Barang`, `Nama_barang`, `Kategori`, `Harga_petani`, `Harga_pengepul`, `Harga_grosir`, `Harga_konsumen`) VALUES
('BRG01', 'Cabai Merah Keriting', 'Sayuran', '25000', '28000', '32000', '40000'),
('BRG02', 'Mangga Arumanis', 'Buah-buahan', '12000', '15000', '18000', '25000'),
('BRG03', 'Jagung Pipil', 'Palawija', '5000', '5500', '6200', '8000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `data_server`
--

CREATE TABLE `data_server` (
  `Index_Server` varchar(20) NOT NULL,
  `NamaServer` varchar(100) DEFAULT NULL,
  `IP` varchar(50) DEFAULT NULL,
  `Alamat` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `data_server`
--

INSERT INTO `data_server` (`Index_Server`, `NamaServer`, `IP`, `Alamat`) VALUES
('SRV01', 'Server Utama Riau', '192.168.1.10', 'Pekanbaru'),
('SRV02', 'Server Backup Sumbar', '192.168.1.11', 'Padang'),
('SRV03', 'Server Distribusi Jambi', '192.168.1.12', 'Jambi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `id_server`
--

CREATE TABLE `id_server` (
  `Nama` varchar(100) NOT NULL,
  `Alamat` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `id_server`
--

INSERT INTO `id_server` (`Nama`, `Alamat`) VALUES
('Admin_Pusat', 'Jakarta Selatan'),
('Node_Jawa', 'Surabaya'),
('Node_Sumatera', 'Medan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `Index_Kategori` varchar(20) NOT NULL,
  `Kategori` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`Index_Kategori`, `Kategori`) VALUES
('KAT01', 'Sayuran'),
('KAT02', 'Buah-buahan'),
('KAT03', 'Palawija');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `data_barang`
--
ALTER TABLE `data_barang`
  ADD PRIMARY KEY (`Kode_Barang`);

--
-- Indeks untuk tabel `data_server`
--
ALTER TABLE `data_server`
  ADD PRIMARY KEY (`Index_Server`);

--
-- Indeks untuk tabel `id_server`
--
ALTER TABLE `id_server`
  ADD PRIMARY KEY (`Nama`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`Index_Kategori`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
