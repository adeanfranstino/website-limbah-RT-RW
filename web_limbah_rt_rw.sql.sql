-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 21 Des 2026 pada 14.06
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_rt_rw`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(10) UNSIGNED NOT NULL,
  `nama` varchar(120) NOT NULL,
  `username` varchar(60) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Admin','Ketua RT','Ketua RW','Petugas Kebersihan') NOT NULL DEFAULT 'Admin',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id_admin`, `nama`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'Administrator Demo', 'admin', '$2y$10$SNlbgLziwNjd7j6VZfK0d.hp.KYPYeAs3qunRH.kk92Q814LqQWt2', 'Admin', '2026-10-21 13:11:16');

-- --------------------------------------------------------

--
-- Struktur dari tabel `aktivitas`
--

CREATE TABLE `aktivitas` (
  `id_aktivitas` bigint(20) UNSIGNED NOT NULL,
  `id_admin` int(10) UNSIGNED DEFAULT NULL,
  `aktivitas` varchar(255) NOT NULL,
  `waktu` timestamp NOT NULL DEFAULT current_timestamp(),
  `alamat_ip` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `aktivitas`
--

INSERT INTO `aktivitas` (`id_aktivitas`, `id_admin`, `aktivitas`, `waktu`, `alamat_ip`) VALUES
(1, 1, 'Masuk ke sistem', '2026-10-21 13:14:54', '::1'),
(2, 1, 'Menambahkan data warga #3', '2026-10-21 13:15:06', '::1'),
(3, 1, 'Menghapus data warga #3', '2026-10-21 13:15:06', '::1'),
(4, NULL, 'Masuk ke sistem', '2026-10-21 13:18:03', '::1'),
(5, 1, 'Masuk ke sistem', '2026-10-21 13:28:28', '::1'),
(6, 1, 'Masuk ke sistem', '2026-11-12 04:27:18', '::1');

-- --------------------------------------------------------

--
-- Struktur dari tabel `berita`
--

CREATE TABLE `berita` (
  `id_berita` int(10) UNSIGNED NOT NULL,
  `judul` varchar(180) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `isi` mediumtext NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `tanggal_publikasi` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('Draft','Terbit') NOT NULL DEFAULT 'Draft',
  `id_admin` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `berita`
--

INSERT INTO `berita` (`id_berita`, `judul`, `slug`, `isi`, `gambar`, `tanggal_publikasi`, `status`, `id_admin`, `created_at`, `updated_at`) VALUES
(1, 'Jadwal Kerja Bakti Lingkungan', 'jadwal-kerja-bakti-lingkungan', 'Warga diundang mengikuti kegiatan kerja bakti sesuai jadwal yang akan ditetapkan pengurus. Informasi ini merupakan contoh data dummy.', NULL, '2026-10-21 20:11:16', 'Terbit', 1, '2026-10-21 13:11:16', '2026-10-21 13:11:16');

-- --------------------------------------------------------

--
-- Struktur dari tabel `laporan_sampah`
--

CREATE TABLE `laporan_sampah` (
  `id_laporan` int(10) UNSIGNED NOT NULL,
  `id_warga` int(10) UNSIGNED DEFAULT NULL,
  `judul_laporan` varchar(180) NOT NULL,
  `jenis_sampah` enum('Organik','Anorganik','Sampah B3 rumah tangga','Sampah elektronik','Sampah besar','Limbah cair','Lainnya') NOT NULL,
  `deskripsi` text NOT NULL,
  `lokasi` varchar(220) NOT NULL,
  `tanggal_laporan` date NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status` enum('Menunggu','Diverifikasi','Dalam Penanganan','Selesai','Ditolak') NOT NULL DEFAULT 'Menunggu',
  `catatan_petugas` text DEFAULT NULL,
  `kode_pelacakan_hash` char(64) DEFAULT NULL,
  `id_petugas` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `laporan_sampah`
--

INSERT INTO `laporan_sampah` (`id_laporan`, `id_warga`, `judul_laporan`, `jenis_sampah`, `deskripsi`, `lokasi`, `tanggal_laporan`, `foto`, `status`, `catatan_petugas`, `kode_pelacakan_hash`, `id_petugas`, `created_at`, `updated_at`) VALUES
(1, 1, 'Tumpukan daun di taman', 'Organik', 'Terdapat tumpukan daun yang perlu diangkut.', 'Taman blok A', '2026-10-21', NULL, 'Menunggu', NULL, NULL, NULL, '2026-10-21 13:11:16', '2026-10-21 13:11:16'),
(2, 2, 'Sampah kemasan di selokan', 'Anorganik', 'Sampah kemasan menyumbat sebagian saluran.', 'Gang Kenanga', '2026-10-21', NULL, 'Dalam Penanganan', NULL, NULL, NULL, '2026-10-21 13:11:16', '2026-10-21 13:11:16');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelanggaran`
--

CREATE TABLE `pelanggaran` (
  `id_pelanggaran` int(10) UNSIGNED NOT NULL,
  `id_warga` int(10) UNSIGNED DEFAULT NULL,
  `id_peraturan` int(10) UNSIGNED DEFAULT NULL,
  `tanggal_kejadian` date NOT NULL,
  `lokasi_kejadian` varchar(220) NOT NULL,
  `deskripsi_kejadian` text NOT NULL,
  `bukti` varchar(255) DEFAULT NULL,
  `status_verifikasi` enum('Menunggu Verifikasi','Terverifikasi','Tidak Terbukti','Selesai Ditindaklanjuti') NOT NULL DEFAULT 'Menunggu Verifikasi',
  `tindak_lanjut` text DEFAULT NULL,
  `catatan_pengurus` text DEFAULT NULL,
  `id_petugas` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pelanggaran`
--

INSERT INTO `pelanggaran` (`id_pelanggaran`, `id_warga`, `id_peraturan`, `tanggal_kejadian`, `lokasi_kejadian`, `deskripsi_kejadian`, `bukti`, `status_verifikasi`, `tindak_lanjut`, `catatan_pengurus`, `id_petugas`, `created_at`, `updated_at`) VALUES
(1, 2, 1, '2026-10-21', 'Area titik pengumpulan', 'Contoh catatan dugaan, belum diverifikasi dan tidak ditujukan untuk publik.', NULL, 'Menunggu Verifikasi', NULL, NULL, NULL, '2026-10-21 13:11:16', '2026-10-21 13:11:16');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengaduan`
--

CREATE TABLE `pengaduan` (
  `id_pengaduan` int(10) UNSIGNED NOT NULL,
  `id_warga` int(10) UNSIGNED DEFAULT NULL,
  `judul` varchar(180) NOT NULL,
  `kategori` enum('Pembuangan sampah sembarangan','Pembakaran sampah','Saluran air tersumbat','Pencemaran lingkungan','Kebisingan','Ketertiban umum','Lainnya') NOT NULL,
  `deskripsi` text NOT NULL,
  `lokasi` varchar(220) NOT NULL,
  `tanggal_pengaduan` date NOT NULL,
  `foto_bukti` varchar(255) DEFAULT NULL,
  `status` enum('Menunggu','Diverifikasi','Dalam Penanganan','Selesai','Ditolak') NOT NULL DEFAULT 'Menunggu',
  `tanggapan_pengurus` text DEFAULT NULL,
  `kode_pelacakan_hash` char(64) DEFAULT NULL,
  `id_petugas` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pengaduan`
--

INSERT INTO `pengaduan` (`id_pengaduan`, `id_warga`, `judul`, `kategori`, `deskripsi`, `lokasi`, `tanggal_pengaduan`, `foto_bukti`, `status`, `tanggapan_pengurus`, `kode_pelacakan_hash`, `id_petugas`, `created_at`, `updated_at`) VALUES
(1, 1, 'Saluran air perlu dibersihkan', 'Saluran air tersumbat', 'Aliran air melambat setelah hujan.', 'Jalan Melati', '2026-10-21', NULL, 'Menunggu', NULL, NULL, NULL, '2026-10-21 13:11:16', '2026-10-21 13:11:16');

-- --------------------------------------------------------

--
-- Struktur dari tabel `peraturan`
--

CREATE TABLE `peraturan` (
  `id_peraturan` int(10) UNSIGNED NOT NULL,
  `judul_peraturan` varchar(180) NOT NULL,
  `kategori` enum('Kebersihan Lingkungan','Pengelolaan Sampah','Ketertiban Kampung','Keamanan Lingkungan','Kegiatan Kemasyarakatan') NOT NULL,
  `isi_peraturan` text NOT NULL,
  `dasar_hukum` varchar(255) DEFAULT NULL,
  `jenis_sanksi` varchar(255) DEFAULT NULL,
  `tanggal_berlaku` date DEFAULT NULL,
  `status` enum('Aktif','Nonaktif') NOT NULL DEFAULT 'Aktif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `peraturan`
--

INSERT INTO `peraturan` (`id_peraturan`, `judul_peraturan`, `kategori`, `isi_peraturan`, `dasar_hukum`, `jenis_sanksi`, `tanggal_berlaku`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pemilahan dan Penempatan Sampah', 'Pengelolaan Sampah', 'Warga bersama-sama memilah sampah dan menempatkannya di titik pengumpulan sesuai jadwal yang disepakati.', 'Contoh: hasil musyawarah warga (sesuaikan dengan keputusan setempat).', NULL, '2025-01-01', 'Aktif', '2026-10-21 13:11:16', '2026-10-21 13:11:16'),
(2, 'Menjaga Kebersihan Saluran Air', 'Kebersihan Lingkungan', 'Warga menjaga saluran air di sekitar rumah dan melaporkan penyumbatan kepada pengurus.', 'Contoh: hasil musyawarah warga (sesuaikan dengan keputusan setempat).', NULL, '2025-01-01', 'Aktif', '2026-10-21 13:11:16', '2026-10-21 13:11:16');

-- --------------------------------------------------------

--
-- Struktur dari tabel `warga`
--

CREATE TABLE `warga` (
  `id_warga` int(10) UNSIGNED NOT NULL,
  `nomor_kk` varchar(32) NOT NULL,
  `nik` varchar(32) NOT NULL,
  `nama` varchar(120) NOT NULL,
  `alamat` varchar(220) NOT NULL,
  `nomor_rumah` varchar(20) DEFAULT NULL,
  `nomor_telepon` varchar(30) DEFAULT NULL,
  `rt` varchar(5) NOT NULL DEFAULT '001',
  `rw` varchar(5) NOT NULL DEFAULT '001',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `warga`
--

INSERT INTO `warga` (`id_warga`, `nomor_kk`, `nik`, `nama`, `alamat`, `nomor_rumah`, `nomor_telepon`, `rt`, `rw`, `created_at`, `updated_at`) VALUES
(1, 'DUMMY-KK-001', 'DUMMY-NIK-001', 'Warga Contoh Satu', 'Jalan Melati Blok A', 'A-01', '000000000001', '001', '001', '2026-10-21 13:11:16', '2026-10-21 13:11:16'),
(2, 'DUMMY-KK-002', 'DUMMY-NIK-002', 'Warga Contoh Dua', 'Jalan Kenanga Blok B', 'B-02', '000000000002', '001', '001', '2026-10-21 13:11:16', '2026-10-21 13:11:16');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `aktivitas`
--
ALTER TABLE `aktivitas`
  ADD PRIMARY KEY (`id_aktivitas`),
  ADD KEY `idx_aktivitas_waktu` (`waktu`),
  ADD KEY `fk_aktivitas_admin` (`id_admin`);

--
-- Indeks untuk tabel `berita`
--
ALTER TABLE `berita`
  ADD PRIMARY KEY (`id_berita`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_berita_status_tanggal` (`status`,`tanggal_publikasi`),
  ADD KEY `fk_berita_admin` (`id_admin`);

--
-- Indeks untuk tabel `laporan_sampah`
--
ALTER TABLE `laporan_sampah`
  ADD PRIMARY KEY (`id_laporan`),
  ADD UNIQUE KEY `kode_pelacakan_hash` (`kode_pelacakan_hash`),
  ADD KEY `idx_sampah_status_tanggal` (`status`,`tanggal_laporan`),
  ADD KEY `fk_sampah_warga` (`id_warga`),
  ADD KEY `fk_sampah_petugas` (`id_petugas`);

--
-- Indeks untuk tabel `pelanggaran`
--
ALTER TABLE `pelanggaran`
  ADD PRIMARY KEY (`id_pelanggaran`),
  ADD KEY `idx_pelanggaran_status` (`status_verifikasi`),
  ADD KEY `fk_pelanggaran_warga` (`id_warga`),
  ADD KEY `fk_pelanggaran_peraturan` (`id_peraturan`),
  ADD KEY `fk_pelanggaran_petugas` (`id_petugas`);

--
-- Indeks untuk tabel `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD PRIMARY KEY (`id_pengaduan`),
  ADD UNIQUE KEY `kode_pelacakan_hash` (`kode_pelacakan_hash`),
  ADD KEY `idx_pengaduan_status_tanggal` (`status`,`tanggal_pengaduan`),
  ADD KEY `fk_pengaduan_warga` (`id_warga`),
  ADD KEY `fk_pengaduan_petugas` (`id_petugas`);

--
-- Indeks untuk tabel `peraturan`
--
ALTER TABLE `peraturan`
  ADD PRIMARY KEY (`id_peraturan`),
  ADD KEY `idx_peraturan_status` (`status`);

--
-- Indeks untuk tabel `warga`
--
ALTER TABLE `warga`
  ADD PRIMARY KEY (`id_warga`),
  ADD UNIQUE KEY `nik` (`nik`),
  ADD KEY `idx_warga_nama` (`nama`),
  ADD KEY `idx_warga_rt_rw` (`rt`,`rw`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `aktivitas`
--
ALTER TABLE `aktivitas`
  MODIFY `id_aktivitas` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `berita`
--
ALTER TABLE `berita`
  MODIFY `id_berita` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `laporan_sampah`
--
ALTER TABLE `laporan_sampah`
  MODIFY `id_laporan` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `pelanggaran`
--
ALTER TABLE `pelanggaran`
  MODIFY `id_pelanggaran` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `pengaduan`
--
ALTER TABLE `pengaduan`
  MODIFY `id_pengaduan` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `peraturan`
--
ALTER TABLE `peraturan`
  MODIFY `id_peraturan` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `warga`
--
ALTER TABLE `warga`
  MODIFY `id_warga` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `aktivitas`
--
ALTER TABLE `aktivitas`
  ADD CONSTRAINT `fk_aktivitas_admin` FOREIGN KEY (`id_admin`) REFERENCES `admin` (`id_admin`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `berita`
--
ALTER TABLE `berita`
  ADD CONSTRAINT `fk_berita_admin` FOREIGN KEY (`id_admin`) REFERENCES `admin` (`id_admin`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `laporan_sampah`
--
ALTER TABLE `laporan_sampah`
  ADD CONSTRAINT `fk_sampah_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `admin` (`id_admin`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sampah_warga` FOREIGN KEY (`id_warga`) REFERENCES `warga` (`id_warga`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `pelanggaran`
--
ALTER TABLE `pelanggaran`
  ADD CONSTRAINT `fk_pelanggaran_peraturan` FOREIGN KEY (`id_peraturan`) REFERENCES `peraturan` (`id_peraturan`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pelanggaran_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `admin` (`id_admin`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pelanggaran_warga` FOREIGN KEY (`id_warga`) REFERENCES `warga` (`id_warga`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD CONSTRAINT `fk_pengaduan_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `admin` (`id_admin`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pengaduan_warga` FOREIGN KEY (`id_warga`) REFERENCES `warga` (`id_warga`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
