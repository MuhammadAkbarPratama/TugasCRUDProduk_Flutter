-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 22 Feb 2026 pada 09.34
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
-- Database: `db_produk`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `kode` varchar(200) NOT NULL,
  `harga` int(11) DEFAULT NULL,
  `foto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`id`, `nama`, `kode`, `harga`, `foto`) VALUES
(1, 'golda', 'asdas', 4000, ''),
(7, 'Mie Ayam', '13OP', 7000, ''),
(8, 'Mie Pangsitt', '14OP', 5000, ''),
(11, 'mie ayam akbar pratama', '9', 9000, 'https://www.google.com/url?sa=i&url=https%3A%2F%2Finfomalangan.id%2F4-rekomendasi-mie-ayam-yang-di-sukai-warga-malang%2F&psig=AOvVaw3WQ7nbXpv_Cmwl04oDg6LX&ust=1771828203983000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCKj918a87JIDFQAAAAAdAAAAABAE'),
(12, '', '', 0, ''),
(13, 'Risol Mayo0', '9OP', 2000, 'https://www.google.com/url?sa=i&url=https%3A%2F%2Finfomalangan.id%2F4-rekomendasi-mie-ayam-yang-di-sukai-warga-malang%2F&psig=AOvVaw34N814CCEL-mfraCHQtOFX&ust=1771829874076000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCMDPreLC7JIDFQAAAAAdAAAAABAE'),
(15, 'Samsung A26', 'Handphone', 400000, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRn8OI2iyF7SYKSaMyVt65m9BlxuGzvAywJ2A&s'),
(16, 'Samsung', '807', 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRn8OI2iyF7SYKSaMyVt65m9BlxuGzvAywJ2A&s');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `produk`
--
ALTER TABLE `produk`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
