-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 08 Des 2026 pada 02.54
-- Versi server: 10.4.28-MariaDB
-- Versi PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `absensi_surat`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `admin_name` varchar(150) DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `description` varchar(255) NOT NULL,
  `subject_type` varchar(150) DEFAULT NULL,
  `subject_id` bigint(20) UNSIGNED DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`properties`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `admin_id`, `admin_name`, `action`, `description`, `subject_type`, `subject_id`, `properties`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(9, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '127.0.0.1', 'curl/8.1.2', '2026-11-26 09:10:53', '2026-11-26 09:10:53'),
(10, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '192.168.4.218', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-26 09:12:19', '2026-11-26 09:12:19'),
(11, 10, 'Administrator', 'participants.exported', 'Mengekspor data peserta ke CSV.', NULL, NULL, '{\"filters\":[]}', '192.168.4.218', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-26 09:12:51', '2026-11-26 09:12:51'),
(12, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '127.0.0.1', 'curl/8.1.2', '2026-11-26 09:13:59', '2026-11-26 09:13:59'),
(13, 10, 'Administrator', 'office_unit.created', 'Menambahkan Kode Uker 551 — KC Batu.', 'App\\Models\\OfficeUnit', 9, '{\"is_active\":true}', '192.168.4.218', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-26 09:16:42', '2026-11-26 09:16:42'),
(14, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '192.168.4.218', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-26 10:26:51', '2026-11-26 10:26:51'),
(15, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-27 02:43:33', '2026-11-27 02:43:33'),
(16, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 02:44:05', '2026-11-27 02:44:05'),
(17, 10, 'Administrator', 'admin.created', 'Membuat akun admin meyvafirsa@gmail.com.', 'App\\Models\\Admin', 11, '{\"is_active\":true}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 02:51:18', '2026-11-27 02:51:18'),
(18, 10, 'Administrator', 'settings.updated', 'Memperbarui pengaturan acara.', 'App\\Models\\EventSetting', 1, '{\"changes\":[],\"logo_changed\":false,\"letterhead_logos_changed\":[\"logo_left_path\",\"logo_right_path\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 02:58:16', '2026-11-27 02:58:16'),
(19, 10, 'Administrator', 'version.revised', 'Membuat draft versi 2 dari versi 1.', 'App\\Models\\StatementVersion', 5, '{\"source_version\":1,\"version_number\":2}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 02:58:27', '2026-11-27 02:58:27'),
(20, 10, 'Administrator', 'version.updated', 'Memperbarui draft versi 2.', 'App\\Models\\StatementVersion', 5, '{\"title_changed\":true,\"body_changed\":false,\"activated\":true}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 02:58:41', '2026-11-27 02:58:41'),
(21, 10, 'Administrator', 'settings.updated', 'Memperbarui pengaturan acara.', 'App\\Models\\EventSetting', 1, '{\"changes\":{\"event_name\":{\"from\":\"Sistem Persetujuan Surat Pernyataan\",\"to\":\"Lembar Komitmen\"}},\"logo_changed\":false,\"letterhead_logos_changed\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 03:00:00', '2026-11-27 03:00:00'),
(22, 10, 'Administrator', 'version.revised', 'Membuat draft versi 3 dari versi 2.', 'App\\Models\\StatementVersion', 6, '{\"source_version\":2,\"version_number\":3}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-27 04:29:46', '2026-11-27 04:29:46'),
(23, 10, 'Administrator', 'version.deleted', 'Menghapus draft versi 3 — Lembar Komitmen.', 'App\\Models\\StatementVersion', 6, '{\"version_number\":3}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-27 04:30:23', '2026-11-27 04:30:23'),
(24, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:04:54', '2026-11-27 07:04:54'),
(25, 11, 'Firsa Meyva', 'version.revised', 'Membuat draft versi 3 dari versi 2.', 'App\\Models\\StatementVersion', 7, '{\"source_version\":2,\"version_number\":3}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:05:48', '2026-11-27 07:05:48'),
(26, 11, 'Firsa Meyva', 'version.activated', 'Mengaktifkan versi 3 — Lembar Komitmen.', 'App\\Models\\StatementVersion', 7, '{\"previous_version\":2}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:06:00', '2026-11-27 07:06:00'),
(27, 11, 'Firsa Meyva', 'version.activated', 'Mengaktifkan versi 2 — Lembar Komitmen.', 'App\\Models\\StatementVersion', 5, '{\"previous_version\":3}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:06:09', '2026-11-27 07:06:09'),
(28, 11, 'Firsa Meyva', 'participants.exported', 'Mengekspor data peserta ke CSV.', NULL, NULL, '{\"filters\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:14:41', '2026-11-27 07:14:41'),
(29, 11, 'Firsa Meyva', 'settings.updated', 'Memperbarui pengaturan acara.', 'App\\Models\\EventSetting', 1, '{\"changes\":[],\"logo_changed\":true,\"letterhead_logos_changed\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:16:34', '2026-11-27 07:16:34'),
(30, 11, 'Firsa Meyva', 'settings.updated', 'Memperbarui pengaturan acara.', 'App\\Models\\EventSetting', 1, '{\"changes\":{\"event_name\":{\"from\":\"Lembar Komitmen\",\"to\":\"DASHBOARD\"}},\"logo_changed\":false,\"letterhead_logos_changed\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:17:04', '2026-11-27 07:17:04'),
(31, 11, 'Firsa Meyva', 'settings.updated', 'Memperbarui pengaturan acara.', 'App\\Models\\EventSetting', 1, '{\"changes\":{\"event_name\":{\"from\":\"DASHBOARD\",\"to\":\".\"}},\"logo_changed\":false,\"letterhead_logos_changed\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:17:15', '2026-11-27 07:17:15'),
(32, 11, 'Firsa Meyva', 'settings.updated', 'Memperbarui pengaturan acara.', 'App\\Models\\EventSetting', 1, '{\"changes\":{\"event_name\":{\"from\":\".\",\"to\":\"LEMBAR KOMITMEN\"}},\"logo_changed\":false,\"letterhead_logos_changed\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 07:17:30', '2026-11-27 07:17:30'),
(33, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-27 07:22:03', '2026-11-27 07:22:03'),
(34, 10, 'Administrator', 'participants.exported', 'Mengekspor data peserta ke CSV.', NULL, NULL, '{\"filters\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-27 08:06:16', '2026-11-27 08:06:16'),
(35, 10, 'Administrator', 'participant.deleted', 'Menghapus peserta Tes Hapus UI (ZZ-DELETE-UI) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"ZZ-DELETE-UI\",\"name\":\"Tes Hapus UI\",\"uker_code\":\"UK001\",\"branch_office\":\"Kantor Pusat Jakarta\",\"reference_numbers\":[\"SP\\/2026\\/DELETEUITEST\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-27 08:14:35', '2026-11-27 08:14:35'),
(36, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta memeeeyva (900960) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"900960\",\"name\":\"memeeeyva\",\"uker_code\":\"551\",\"branch_office\":\"KC Batu\",\"reference_numbers\":[\"SP\\/2026\\/01M8DF4P158ESGMZ37YX07CZ5N\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 08:17:37', '2026-11-27 08:17:37'),
(37, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Meyva (90196005) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"90196005\",\"name\":\"Meyva\",\"uker_code\":\"UK001\",\"branch_office\":\"Kantor Pusat Jakarta\",\"reference_numbers\":[\"SP\\/2026\\/01M8BBNFB7TYSB5AW3PDDS0JK0\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 08:21:24', '2026-11-27 08:21:24'),
(38, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta jhghjhb (097880) beserta 0 persetujuan.', NULL, NULL, '{\"personal_number\":\"097880\",\"name\":\"jhghjhb\",\"uker_code\":\"UK001\",\"branch_office\":\"Kantor Pusat Jakarta\",\"reference_numbers\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 08:21:30', '2026-11-27 08:21:30'),
(39, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Kevin tio (0975834) beserta 0 persetujuan.', NULL, NULL, '{\"personal_number\":\"0975834\",\"name\":\"Kevin tio\",\"uker_code\":\"551\",\"branch_office\":\"KC Batu\",\"reference_numbers\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 08:21:32', '2026-11-27 08:21:32'),
(40, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Memeeey (9001794) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"9001794\",\"name\":\"Memeeey\",\"uker_code\":\"UK001\",\"branch_office\":\"Kantor Pusat Jakarta\",\"reference_numbers\":[\"SP\\/2026\\/01M8BJ4GX70Q7JW695FHAGG4VA\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 08:21:39', '2026-11-27 08:21:39'),
(41, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Meyvaa (900918009) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"900918009\",\"name\":\"Meyvaa\",\"uker_code\":\"UK001\",\"branch_office\":\"Kantor Pusat Jakarta\",\"reference_numbers\":[\"SP\\/2026\\/01M8BHVWAPSY34QQT0B61GNCNK\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 08:21:42', '2026-11-27 08:21:42'),
(42, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta cici (09866547) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"09866547\",\"name\":\"cici\",\"uker_code\":\"UK001\",\"branch_office\":\"Kantor Pusat Jakarta\",\"reference_numbers\":[\"SP\\/2026\\/01M8DMW6GRRVFH5ZS4KQ8CT6YC\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 08:21:47', '2026-11-27 08:21:47'),
(43, 11, 'Firsa Meyva', 'version.deleted', 'Menghapus versi 3 — Lembar Komitmen.', NULL, NULL, '{\"version_number\":3,\"title\":\"Lembar Komitmen\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 08:25:12', '2026-11-27 08:25:12'),
(44, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 00:00:44', '2026-11-30 00:00:44'),
(45, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 03:27:29', '2026-11-30 03:27:29'),
(46, 11, 'Firsa Meyva', 'office_unit.deactivated', 'Menonaktifkan Kode Uker UK001.', 'App\\Models\\OfficeUnit', 6, '{\"is_active\":false}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 03:27:48', '2026-11-30 03:27:48'),
(47, 11, 'Firsa Meyva', 'version.revised', 'Membuat draft versi 4 dari versi 3.', 'App\\Models\\StatementVersion', 9, '{\"source_version\":3,\"version_number\":4}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 04:21:48', '2026-11-30 04:21:48'),
(48, 11, 'Firsa Meyva', 'version.updated', 'Memperbarui draft versi 4.', 'App\\Models\\StatementVersion', 9, '{\"title_changed\":false,\"body_changed\":true,\"activated\":true}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 04:22:48', '2026-11-30 04:22:48'),
(49, 11, 'Firsa Meyva', 'version.revised', 'Membuat draft versi 5 dari versi 4.', 'App\\Models\\StatementVersion', 10, '{\"source_version\":4,\"version_number\":5}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 04:23:11', '2026-11-30 04:23:11'),
(50, 11, 'Firsa Meyva', 'version.updated', 'Memperbarui draft versi 5.', 'App\\Models\\StatementVersion', 10, '{\"title_changed\":false,\"body_changed\":true,\"activated\":true}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 04:23:21', '2026-11-30 04:23:21'),
(51, 11, 'Firsa Meyva', 'version.deleted', 'Menghapus versi 4 — Lembar Komitmen.', NULL, NULL, '{\"version_number\":4,\"title\":\"Lembar Komitmen\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 04:23:35', '2026-11-30 04:23:35'),
(52, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 06:51:50', '2026-11-30 06:51:50'),
(53, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Meyva (0909967) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"0909967\",\"name\":\"Meyva\",\"uker_code\":\"KC Martadinata\",\"branch_office\":\"KC Martadinata\",\"reference_numbers\":[\"SP\\/2026\\/01M8NAJX70V2TFSJF3QXBPC2N6\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 06:54:20', '2026-11-30 06:54:20'),
(54, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Ravella (976979) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"976979\",\"name\":\"Ravella\",\"uker_code\":\"551\",\"branch_office\":\"KC Batu\",\"reference_numbers\":[\"SP\\/2026\\/01M8DZWMGA418EABCSFDJKE6GK\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 06:54:31', '2026-11-30 06:54:31'),
(55, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Daffa (5749502) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"5749502\",\"name\":\"Daffa\",\"uker_code\":\"551\",\"branch_office\":\"KC Batu\",\"reference_numbers\":[\"SP\\/2026\\/01M8DX1D6A12A4TCK4TFDQVYXY\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 06:54:34', '2026-11-30 06:54:34'),
(56, 11, 'Firsa Meyva', 'version.deleted', 'Menghapus versi 2 — Lembar Komitmen.', NULL, NULL, '{\"version_number\":2,\"title\":\"Lembar Komitmen\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 06:54:40', '2026-11-30 06:54:40'),
(57, 11, 'Firsa Meyva', 'office_unit.activated', 'Mengaktifkan Kode Uker UK001.', 'App\\Models\\OfficeUnit', 6, '{\"is_active\":true}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 06:55:15', '2026-11-30 06:55:15'),
(58, 11, 'Firsa Meyva', 'office_unit.deactivated', 'Menonaktifkan Kode Uker 551.', 'App\\Models\\OfficeUnit', 9, '{\"is_active\":false}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 06:55:17', '2026-11-30 06:55:17'),
(59, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-01 02:47:11', '2026-12-01 02:47:11'),
(60, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-12-01 10:15:50', '2026-12-01 10:15:50'),
(61, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-01 10:26:04', '2026-12-01 10:26:04'),
(62, 11, 'Firsa Meyva', 'participant.created', 'Menambahkan peserta syalala (123456).', 'App\\Models\\Participant', 34, '{\"personal_number\":\"123456\",\"name\":\"syalala\",\"position\":\"SOL\",\"uker_code\":\"KC Batu\",\"branch_office\":\"KC Batu\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-01 10:26:35', '2026-12-01 10:26:35'),
(63, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:06:58', '2026-12-02 01:06:58'),
(64, 11, 'Firsa Meyva', 'participant.updated', 'Memperbarui data peserta syalala (12345678).', 'App\\Models\\Participant', 34, '{\"changes\":{\"personal_number\":{\"from\":\"123456\",\"to\":\"12345678\"}}}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:07:12', '2026-12-02 01:07:12'),
(65, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta syalala (12345678) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"12345678\",\"name\":\"syalala\",\"uker_code\":\"KC Batu\",\"branch_office\":\"KC Batu\",\"reference_numbers\":[\"SP\\/2026\\/01M8RJA6VYGFJE0P32C6VTP00S\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:07:35', '2026-12-02 01:07:35'),
(66, 11, 'Firsa Meyva', 'participant.created', 'Menambahkan peserta Meyva Firsa (12345678).', 'App\\Models\\Participant', 35, '{\"personal_number\":\"12345678\",\"name\":\"Meyva Firsa\",\"position\":\"SOL\",\"uker_code\":\"KC Tulungagung\",\"branch_office\":\"Unit Kota\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:08:39', '2026-12-02 01:08:39'),
(67, 11, 'Firsa Meyva', 'version.activated', 'Mengaktifkan versi 1 — Surat Pernyataan Peserta.', 'App\\Models\\StatementVersion', 2, '{\"previous_version\":5}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:15:08', '2026-12-02 01:15:08'),
(68, 11, 'Firsa Meyva', 'version.activated', 'Mengaktifkan versi 3 — Lembar Komitmen.', 'App\\Models\\StatementVersion', 8, '{\"previous_version\":1}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:15:13', '2026-12-02 01:15:13'),
(69, 11, 'Firsa Meyva', 'version.activated', 'Mengaktifkan versi 5 — Lembar Komitmen.', 'App\\Models\\StatementVersion', 10, '{\"previous_version\":3}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:15:29', '2026-12-02 01:15:29'),
(70, 11, 'Firsa Meyva', 'consent.deleted', 'Menghapus persetujuan SP/2026/01M8BPRPW11J4WA1SXNT3Y1E1W atas nama Prima.', NULL, NULL, '{\"reference_number\":\"SP\\/2026\\/01M8BPRPW11J4WA1SXNT3Y1E1W\",\"personal_number\":\"12445887\",\"participant_name\":\"Prima\",\"statement_version_id\":2}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:16:51', '2026-12-02 01:16:51'),
(71, 11, 'Firsa Meyva', 'consent.deleted', 'Menghapus persetujuan SP/2026/01M8EA16DD97WKD993NA4YG6DW atas nama Darwin Munez.', NULL, NULL, '{\"reference_number\":\"SP\\/2026\\/01M8EA16DD97WKD993NA4YG6DW\",\"personal_number\":\"90909090\",\"participant_name\":\"Darwin Munez\",\"statement_version_id\":8}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:16:59', '2026-12-02 01:16:59'),
(72, 11, 'Firsa Meyva', 'consent.deleted', 'Menghapus persetujuan SP/2026/01M8BPMHFJDCVZS22Q4Z57QZ8X atas nama Melinda Purna.', NULL, NULL, '{\"reference_number\":\"SP\\/2026\\/01M8BPMHFJDCVZS22Q4Z57QZ8X\",\"personal_number\":\"00206707\",\"participant_name\":\"Melinda Purna\",\"statement_version_id\":2}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:17:07', '2026-12-02 01:17:07'),
(73, 11, 'Firsa Meyva', 'version.deleted', 'Menghapus versi 3 — Lembar Komitmen.', NULL, NULL, '{\"version_number\":3,\"title\":\"Lembar Komitmen\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:17:15', '2026-12-02 01:17:15'),
(74, 11, 'Firsa Meyva', 'version.deleted', 'Menghapus versi 1 — Surat Pernyataan Peserta.', NULL, NULL, '{\"version_number\":1,\"title\":\"Surat Pernyataan Peserta\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:17:17', '2026-12-02 01:17:17'),
(75, 11, 'Firsa Meyva', 'participant.created', 'Menambahkan peserta Ravella (98437865).', 'App\\Models\\Participant', 36, '{\"personal_number\":\"98437865\",\"name\":\"Ravella\",\"position\":\"SOL\",\"uker_code\":\"KC Sukarno Hatta\",\"branch_office\":\"KC Sukarno Hatta\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:27:50', '2026-12-02 01:27:50'),
(76, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-12-02 01:45:17', '2026-12-02 01:45:17'),
(77, 11, 'Firsa Meyva', 'participants.exported', 'Mengekspor data peserta ke CSV.', NULL, NULL, '{\"filters\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:51:49', '2026-12-02 01:51:49'),
(78, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Ravella (98437865) beserta 0 persetujuan.', NULL, NULL, '{\"personal_number\":\"98437865\",\"name\":\"Ravella\",\"uker_code\":\"KC Sukarno Hatta\",\"branch_office\":\"KC Sukarno Hatta\",\"reference_numbers\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:52:13', '2026-12-02 01:52:13'),
(79, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Meyva Firsa (12345678) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"12345678\",\"name\":\"Meyva Firsa\",\"uker_code\":\"KC Tulungagung\",\"branch_office\":\"Unit Kota\",\"reference_numbers\":[\"SP\\/2026\\/01M8T4TBBSZJGQXTF1QED6G0MY\"]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 01:52:18', '2026-12-02 01:52:18'),
(80, 11, 'Firsa Meyva', 'participant.imported', 'Mengimpor data peserta dari CSV (91 baru, 0 diperbarui, 0 dilewati).', NULL, NULL, '{\"created\":91,\"updated\":0,\"skipped\":0,\"duplicates\":9,\"invalid_rows\":0}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(81, 11, 'Firsa Meyva', 'participants.exported', 'Mengekspor data peserta ke CSV.', NULL, NULL, '{\"filters\":{\"q\":\"130071\"}}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 02:18:48', '2026-12-02 02:18:48'),
(82, 11, 'Firsa Meyva', 'participants.exported', 'Mengekspor data peserta ke CSV.', NULL, NULL, '{\"filters\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-02 02:19:06', '2026-12-02 02:19:06'),
(83, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 01:15:49', '2026-12-03 01:15:49'),
(84, 11, 'Firsa Meyva', 'participants.exported', 'Mengekspor data peserta ke CSV.', NULL, NULL, '{\"filters\":[]}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 01:27:54', '2026-12-03 01:27:54'),
(85, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '36.67.33.146', 'curl/8.1.2', '2026-12-03 02:38:07', '2026-12-03 02:38:07'),
(86, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '36.67.33.146', 'curl/8.1.2', '2026-12-03 02:41:42', '2026-12-03 02:41:42'),
(87, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '36.67.33.146', 'curl/8.1.2', '2026-12-03 02:43:38', '2026-12-03 02:43:38'),
(88, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '36.67.33.146', 'curl/8.1.2', '2026-12-03 02:43:53', '2026-12-03 02:43:53'),
(89, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 02:53:44', '2026-12-03 02:53:44'),
(90, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '36.67.33.146', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 03:04:47', '2026-12-03 03:04:47'),
(91, 11, 'Firsa Meyva', 'consent.deleted', 'Menghapus persetujuan SP/2026/01M8WXZ0H72T89A43RGDQ3E525 atas nama Ratih Ratna Endriasari.', NULL, NULL, '{\"reference_number\":\"SP\\/2026\\/01M8WXZ0H72T89A43RGDQ3E525\",\"personal_number\":\"00055568\",\"participant_name\":\"Ratih Ratna Endriasari\",\"statement_version_id\":10}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 03:13:52', '2026-12-03 03:13:52'),
(92, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Firsa Meyva (8785383) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"8785383\",\"name\":\"Firsa Meyva\",\"uker_code\":\"KC Kawi\",\"branch_office\":\"KC Kawi\",\"reference_numbers\":[\"SP\\/2026\\/01M8NKMKEWRVSZT7TQP1X5ZXCA\"]}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 03:14:29', '2026-12-03 03:14:29'),
(93, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 03:42:23', '2026-12-03 03:42:23'),
(94, 11, 'Firsa Meyva', 'admin.created', 'Membuat akun admin prima.aprilia87@gmail.com.', 'App\\Models\\Admin', 12, '{\"is_active\":true}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 03:45:47', '2026-12-03 03:45:47'),
(95, 11, 'Firsa Meyva', 'admin.logout', 'Keluar dari panel admin.', 'App\\Models\\Admin', 11, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 03:46:11', '2026-12-03 03:46:11'),
(96, 12, 'Prima Aprilia', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 12, NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 03:46:17', '2026-12-03 03:46:17'),
(97, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 06:41:32', '2026-12-03 06:41:32'),
(98, 11, 'Firsa Meyva', 'participant.deleted', 'Menghapus peserta Prima (12445887) beserta 1 persetujuan.', NULL, NULL, '{\"personal_number\":\"12445887\",\"name\":\"Prima\",\"uker_code\":\"551\",\"branch_office\":\"KC Batu\",\"reference_numbers\":[\"SP\\/2026\\/01M8T50G26WVXZTQ03C57HC9ZZ\"]}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 06:46:55', '2026-12-03 06:46:55'),
(99, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 01:02:22', '2026-12-04 01:02:22'),
(100, 11, 'Firsa Meyva', 'participant.imported', 'Mengimpor data peserta dari CSV (9 baru, 91 diperbarui, 0 dilewati).', NULL, NULL, '{\"created\":9,\"updated\":91,\"skipped\":0,\"duplicates\":0,\"invalid_rows\":0}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 01:05:12', '2026-12-04 01:05:12'),
(101, 11, 'Firsa Meyva', 'admin.created', 'Membuat akun admin zulfida@gmail.com.', 'App\\Models\\Admin', 13, '{\"is_active\":true}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 01:24:24', '2026-12-04 01:24:24'),
(102, 13, 'Zulfida', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 13, NULL, '36.67.33.146', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 01:25:04', '2026-12-04 01:25:04'),
(103, 11, 'Firsa Meyva', 'consent.deleted', 'Menghapus persetujuan SP/2026/01M8ZAJ2Z2XYJEY6W4WHAXAXWB atas nama Ririn Oktavia Sari.', NULL, NULL, '{\"reference_number\":\"SP\\/2026\\/01M8ZAJ2Z2XYJEY6W4WHAXAXWB\",\"personal_number\":\"00221034\",\"participant_name\":\"Ririn Oktavia Sari\",\"statement_version_id\":10}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 02:04:30', '2026-12-04 02:04:30'),
(113, 10, 'Administrator', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 10, NULL, '36.67.33.146', 'curl/8.1.2', '2026-12-04 04:30:46', '2026-12-04 04:30:46'),
(114, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:32:59', '2026-12-04 04:32:59'),
(115, 11, 'Firsa Meyva', 'attendance.manual', 'Menandai kehadiran Aditya Putra Bagus Sugiyanto (00218317) secara manual.', 'App\\Models\\Attendance', 12, '{\"participant_id\":105,\"personal_number\":\"00218317\",\"method\":\"manual\"}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:33:16', '2026-12-04 04:33:16'),
(116, 11, 'Firsa Meyva', 'attendance.deleted', 'Membatalkan catatan kehadiran Aditya Putra Bagus Sugiyanto (00218317).', NULL, NULL, '{\"participant_id\":105,\"personal_number\":\"00218317\"}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:33:23', '2026-12-04 04:33:23'),
(117, 11, 'Firsa Meyva', 'attendance.deleted', 'Membatalkan catatan kehadiran Aditya Putra Bagus Sugiyanto (00218317).', NULL, NULL, '{\"participant_id\":105,\"personal_number\":\"00218317\"}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:35:01', '2026-12-04 04:35:01'),
(118, 11, 'Firsa Meyva', 'attendance.manual', 'Menandai kehadiran Akhmad Ritaudin Hariadi (00196966) secara manual.', 'App\\Models\\Attendance', 14, '{\"participant_id\":48,\"personal_number\":\"00196966\",\"method\":\"manual\"}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:37:00', '2026-12-04 04:37:00'),
(119, 11, 'Firsa Meyva', 'attendance.deleted', 'Membatalkan catatan kehadiran Akhmad Ritaudin Hariadi (00196966).', NULL, NULL, '{\"participant_id\":48,\"personal_number\":\"00196966\"}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:37:06', '2026-12-04 04:37:06'),
(120, 11, 'Firsa Meyva', 'attendance.deleted', 'Membatalkan catatan kehadiran Melinda Purna (00206707).', NULL, NULL, '{\"participant_id\":14,\"personal_number\":\"00206707\"}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:41:11', '2026-12-04 04:41:11'),
(121, 11, 'Firsa Meyva', 'attendance.manual', 'Menandai kehadiran Aditya Putra Bagus Sugiyanto (00218317) secara manual.', 'App\\Models\\Attendance', 16, '{\"participant_id\":105,\"personal_number\":\"00218317\",\"method\":\"manual\"}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:41:25', '2026-12-04 04:41:25'),
(122, 11, 'Firsa Meyva', 'attendance.deleted', 'Membatalkan catatan kehadiran Aditya Putra Bagus Sugiyanto (00218317).', NULL, NULL, '{\"participant_id\":105,\"personal_number\":\"00218317\"}', '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 04:41:39', '2026-12-04 04:41:39'),
(123, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 08:42:13', '2026-12-04 08:42:13'),
(124, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-07 01:31:04', '2026-12-07 01:31:04'),
(125, 11, 'Firsa Meyva', 'admin.login', 'Masuk ke panel admin.', 'App\\Models\\Admin', 11, NULL, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-12-07 06:29:44', '2026-12-07 06:29:44');

-- --------------------------------------------------------

--
-- Struktur dari tabel `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `password`, `is_active`, `last_login_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(10, 'Administrator', 'admin@absensi.local', '$2y$12$oAi.olDNrLf7nQsdaIydG.ENtBD/c5TWkqXiz.ls1PQdYhGxai8s2', 1, '2026-12-04 04:30:46', 'S9ighMNpt0sWzB54MtRJPDlsJsbxV4f5TTEzzyk4teioaJXhHIur09HlZFu2', '2026-11-26 09:10:49', '2026-12-04 04:30:46'),
(11, 'Firsa Meyva', 'meyvafirsa@gmail.com', '$2y$12$qRvtShz4LXQQj2HE798LbufBggjigEswPRxYfq9vrdQ74ttyOyJLq', 1, '2026-12-07 06:29:44', NULL, '2026-11-27 02:51:18', '2026-12-07 06:29:44'),
(12, 'Prima Aprilia', 'prima.aprilia87@gmail.com', '$2y$12$3dekEAylciteOmo5XO5GG.icEU.NwWOrPQNEmCvNuPywtyVuibZDG', 1, '2026-12-03 03:46:17', NULL, '2026-12-03 03:45:47', '2026-12-03 03:46:17'),
(13, 'Zulfida', 'zulfida@gmail.com', '$2y$12$sB02.UGC73.E4OWEv06CaOgIOUaCEalj6j/GOwgGddZESi5GhEQ6K', 1, '2026-12-04 01:25:04', NULL, '2026-12-04 01:24:24', '2026-12-04 01:25:04');

-- --------------------------------------------------------

--
-- Struktur dari tabel `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `participant_id` bigint(20) UNSIGNED NOT NULL,
  `checked_in_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `method` varchar(20) NOT NULL DEFAULT 'self',
  `recorded_by_admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('sistem-persetujuan-surat-pernyataan-cache-262a1d10d147eb82b648439eeb873dce', 'i:7;', 1796643656),
('sistem-persetujuan-surat-pernyataan-cache-262a1d10d147eb82b648439eeb873dce:timer', 'i:1796643656;', 1796643656),
('sistem-persetujuan-surat-pernyataan-cache-3102030a42285b93a8eb72ddca981e65', 'i:1;', 1796643564),
('sistem-persetujuan-surat-pernyataan-cache-3102030a42285b93a8eb72ddca981e65:timer', 'i:1796643564;', 1796643564),
('sistem-persetujuan-surat-pernyataan-cache-efc448db2d1cec8baa99127b077ae7f9', 'i:2;', 1796635824),
('sistem-persetujuan-surat-pernyataan-cache-efc448db2d1cec8baa99127b077ae7f9:timer', 'i:1796635824;', 1796635824);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `consents`
--

CREATE TABLE `consents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `participant_id` bigint(20) UNSIGNED NOT NULL,
  `statement_version_id` bigint(20) UNSIGNED NOT NULL,
  `reference_number` varchar(60) NOT NULL,
  `approved_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `document_path` varchar(255) DEFAULT NULL,
  `document_sha256` varchar(64) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `signature_path` varchar(255) DEFAULT NULL,
  `signature_sha256` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `consents`
--

INSERT INTO `consents` (`id`, `participant_id`, `statement_version_id`, `reference_number`, `approved_at`, `ip_address`, `user_agent`, `document_path`, `document_sha256`, `created_at`, `updated_at`, `signature_path`, `signature_sha256`) VALUES
(30, 14, 10, 'SP/2026/01M8T52H0H37KRESFG420WQJSK', '2026-12-02 01:14:31', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'consents/2026/SP-2026-01M8T52H0H37KRESFG420WQJSK.pdf', '4d0a70abac714734a3d26bc74509929018dcc1244a5ee2250833ccc05d6dc806', '2026-12-02 01:14:30', '2026-12-02 01:14:31', 'signatures/2026/SP-2026-01M8T52H0H37KRESFG420WQJSK.png', 'b2680437c77bded24782643c5ce411089127da575a995ed6b373d76b015f17cb'),
(31, 28, 10, 'SP/2026/01M8T55JY2VXDTHRP9811B1H3D', '2026-12-02 01:16:12', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'consents/2026/SP-2026-01M8T55JY2VXDTHRP9811B1H3D.pdf', '3c49ccd4fb3f08a5624a135a85d0a71ffc545ce93fa2b91676ff0a687d3f3871', '2026-12-02 01:16:11', '2026-12-02 01:16:12', 'signatures/2026/SP-2026-01M8T55JY2VXDTHRP9811B1H3D.png', '4ccbfe4e57748eef4857d60bb1068e7c57d48370b8c2165eb9b0617691365a7e');

-- --------------------------------------------------------

--
-- Struktur dari tabel `event_settings`
--

CREATE TABLE `event_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_name` varchar(150) NOT NULL,
  `organizer` varchar(150) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `event_location` varchar(200) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `logo_path` varchar(255) DEFAULT NULL,
  `website_url` varchar(255) DEFAULT NULL,
  `contact_email` varchar(150) DEFAULT NULL,
  `contact_phone` varchar(30) DEFAULT NULL,
  `letter_prefix` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `logo_left_path` varchar(255) DEFAULT NULL,
  `logo_right_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `event_settings`
--

INSERT INTO `event_settings` (`id`, `event_name`, `organizer`, `event_date`, `event_location`, `description`, `logo_path`, `website_url`, `contact_email`, `contact_phone`, `letter_prefix`, `created_at`, `updated_at`, `logo_left_path`, `logo_right_path`) VALUES
(1, 'LEMBAR KOMITMEN', NULL, NULL, NULL, NULL, 'branding/GsXRG5tWT685zikJEoU1PMhsZTT4maWbPwSCPFkY.png', 'http://localhost:8000', NULL, NULL, 'SP', '2026-11-26 07:01:28', '2026-11-27 07:17:30', 'branding/wG1CMgLvJSzznDbIczUKHymE5yPmaIMXqDRNOeFx.png', 'branding/j4ZhlvKJfSq2JhkMwXEBiWbnfRkgFfo07JGbRYgv.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_26_000001_create_admins_table', 2),
(5, '2026_11_26_000002_create_office_units_table', 2),
(6, '2026_11_26_000003_create_event_settings_table', 2),
(7, '2026_11_26_000004_create_statement_versions_table', 2),
(8, '2026_11_26_000005_create_participants_table', 2),
(9, '2026_11_26_000006_create_consents_table', 2),
(10, '2026_11_26_000007_create_activity_logs_table', 3),
(11, '2026_11_27_000001_add_letterhead_logos_to_event_settings_table', 4),
(12, '2026_11_27_000002_add_signature_to_consents_table', 4),
(13, '2026_11_27_000003_add_position_to_participants_table', 5),
(14, '2026_12_04_000001_create_attendances_table', 6);

-- --------------------------------------------------------

--
-- Struktur dari tabel `office_units`
--

CREATE TABLE `office_units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uker_code` varchar(30) NOT NULL,
  `branch_office` varchar(150) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `office_units`
--

INSERT INTO `office_units` (`id`, `uker_code`, `branch_office`, `is_active`, `created_at`, `updated_at`) VALUES
(6, 'UK001', 'Kantor Pusat Jakarta', 1, '2026-11-26 07:18:40', '2026-11-30 06:55:15'),
(9, '551', 'KC Batu', 0, '2026-11-26 09:16:42', '2026-11-30 06:55:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `participants`
--

CREATE TABLE `participants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `personal_number` varchar(50) NOT NULL,
  `name` varchar(150) NOT NULL,
  `position` varchar(100) DEFAULT NULL,
  `office_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `uker_code` varchar(100) NOT NULL,
  `branch_office` varchar(150) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `participants`
--

INSERT INTO `participants` (`id`, `personal_number`, `name`, `position`, `office_unit_id`, `uker_code`, `branch_office`, `email`, `phone`, `created_at`, `updated_at`) VALUES
(14, '00206707', 'Melinda Purna', NULL, 6, 'UK001', 'Kantor Pusat Jakarta', NULL, NULL, '2026-11-26 10:32:44', '2026-11-26 10:32:44'),
(28, '90909090', 'Darwin Munez', NULL, 6, 'UK001', 'Kantor Pusat Jakarta', NULL, NULL, '2026-11-27 10:49:53', '2026-11-27 10:49:53'),
(37, '00057378', 'Ardian Achmad', 'SOL', NULL, 'UNIT SEMEN BLITAR', 'KC Blitar', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(38, '00053464', 'Riyan Susiani', 'SOL', NULL, 'UNIT KECUBUNG', 'KC Nganjuk', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(39, '00022082', 'Ernawati', 'SOL', NULL, 'UNIT PERINTIS KEMERDEKAAN', 'KC Madiun', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(40, '00230407', 'Lady Wijayanti', 'SOL', NULL, 'UNIT GENTENG II', 'KC Genteng', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(41, '00188337', 'Faroq M. Noer', 'SOL', NULL, 'UNIT TEKUNG', 'KC Lumajang', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(42, '00158818', 'Huda Anajm Makruf', 'SOL', NULL, 'UNIT TENGGUR', 'KC Tulungagung', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(43, '00055961', 'Diah Ayu Lestari', 'SOL', NULL, 'UNIT KENCONG', 'KC Jember', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(44, '00251113', 'Era Isrotul Azijah', 'SOL', NULL, 'UNIT SUKUN MALANG', 'KC Malang Marthadinata', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(45, '00229569', 'Wahyuni Septiariyanti P', 'SOL', NULL, 'UNIT BANGIL II', 'KC Pasuruan', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(46, '00257341', 'Femelia Elita', 'SOL', NULL, 'UNIT AHMAD YANI NGANJUK', 'KC Nganjuk', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(47, '00213481', 'Novienda Kusumaningayu', 'SOL', NULL, 'UNIT BANGIL', 'KC Pasuruan', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(48, '00196966', 'Akhmad Ritaudin Hariadi', 'SOL', NULL, 'UNIT RANDUAGUNG', 'KC Lumajang', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(49, '00229908', 'Ummi Kulsum', 'SOL', NULL, 'UNIT GENDING', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(50, '00177939', 'Intan Zulaicha Permatasari', 'SOL', NULL, 'UNIT GONDANG TULUNGAGUNG', 'KC Tulungagung', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(51, '00230032', 'Ricky Maulana Mahgribi', 'SOL', NULL, 'UNIT PASAR LUMBANG', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(52, '00020948', 'Anton Budi Lesmana', 'SOL', NULL, 'UNIT PASREPAN', 'KC Pasuruan', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(53, '00196441', 'Asri Permadani', 'SOL', NULL, 'UNIT BANYUANYAR PROBOLINGGO', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(54, '00206713', 'Dara Purnamasari', 'SOL', NULL, 'UNIT JABUNG', 'KC Malang Sutoyo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(55, '00130071', 'Wisudana Laksana', 'SOL', NULL, 'UNIT TANJUNG REJO', 'KC Malang Marthadinata', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(56, '00056491', 'Titian Ulung Pramita', 'SOL', NULL, 'UNIT MADYOPURO', 'KC Malang Sutoyo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(57, '00052376', 'Sholikin', 'SOL', NULL, 'UNIT PAKIS MALANG', 'KC Malang Sutoyo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(58, '00119154', 'Yudha Permana Adhitya', 'SOL', NULL, 'UNIT LEKOK', 'KC Pasuruan', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(59, '00259454', 'Ikhsan Nafis Paya Betang', 'SOL', NULL, 'UNIT PAGAK', 'KC Kepanjen', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(60, '00161274', 'Harris Kurniawan', 'SOL', NULL, 'UNIT SUMBER PUCUNG', 'KC Kepanjen', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(61, '00057348', 'Satrio Setyo Wirawan', 'SOL', NULL, 'UNIT SUMBEROTO', 'KC Kepanjen', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(62, '00120271', 'Nike Dian Arisanti', 'SOL', NULL, 'UNIT JUNREJO', 'KC BATU', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(63, '00056517', 'Isna Vivaria Dewi', 'SOL', NULL, 'UNIT TUMPANG', 'KC Malang Sutoyo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(64, '00061442', 'Danang Wahyu S', 'SOL', NULL, 'UNIT KRAS', 'KC Kediri', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(65, '00174352', 'Eva Tri Susanti', 'SOL', NULL, 'UNIT GAMBIRAN', 'KC Genteng', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(66, '00058000', 'Setyo Wibowo', 'SOL', NULL, 'UNIT PULUNG', 'KC Ponorogo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(67, '00215421', 'Andrik Nurdiansyah', 'SOL', NULL, 'UNIT KEDUNGWARU', 'KC Tulungagung', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(68, '00260996', 'Tejo Widhiarto', 'SOL', NULL, 'UNIT NGRAMBE', 'KC Ngawi', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(69, '00124285', 'Fandi Aswin', 'SOL', NULL, 'UNIT PUJON', 'KC BATU', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(70, '00061416', 'Amalia Ika Sari', 'SOL', NULL, 'UNIT KLOJEN', 'KC Malang Marthadinata', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(71, '00167375', 'Dwi Ayu Merdikasari', 'SOL', NULL, 'UNIT CAMPUR DARAT', 'KC Tulungagung', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(72, '00158819', 'Rofiul Amri', 'SOL', NULL, 'UNIT KEDUNGDOWO', 'KC Tulungagung', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(73, '00217123', 'Feri Dedi Setiawan', 'SOL', NULL, 'UNIT SUKOWONO', 'KC Jember', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(74, '00191389', 'Rita Idhayanthieningrum', 'SOL', NULL, 'UNIT GANDUSARI BLITAR', 'KC Blitar', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(75, '00191359', 'Bella Sevilia', 'SOL', NULL, 'UNIT PARON KEDIRI', 'KC Kediri', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(76, '00129450', 'Nurus Shobah Zuhdiana', 'SOL', NULL, 'UNIT RAMBIPUJI', 'KC Jember', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(77, '00218251', 'Dyah Putri Kusuma Wardani', 'SOL', NULL, 'UNIT SUMBERKOLAK', 'KC Situbondo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(78, '00020580', 'Latifah Hanum', 'SOL', NULL, 'UNIT PAKEL', 'KC Tulungagung', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(79, '00055963', 'Rini Suryani', 'SOL', NULL, 'UNIT MUMBULSARI', 'KC Jember', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(80, '00282714', 'Richard Bagus Pratedy', 'SOL', NULL, 'UNIT TEGALSARI', 'KC Genteng', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(81, '00288187', 'Muchamad Hasan Fanani', 'SOL', NULL, 'UNIT JATIROTO LUMAJANG', 'KC Lumajang', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(82, '00321461', 'Bivi Yunita Susilo Putri', 'SOL', NULL, 'UNIT BACEM', 'KC Blitar', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(83, '00057552', 'Kristina', 'SOL', NULL, 'UNIT SUDIRMAN TULUNGAGUNG', 'KC Tulungagung', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(84, '00182292', 'Rasuko Vidya Patma', 'SOL', NULL, 'UNIT KEDUNGGALAR', 'KC Ngawi', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(85, '00152255', 'Krisna Raja Roni Rahmatulloh', 'SOL', NULL, 'UNIT AMPELGADING MALANG', 'KC Malang Marthadinata', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(86, '00056328', 'Rani Kumalasari', 'SOL', NULL, 'UNIT LICIN', 'KC Banyuwangi', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(87, '00276277', 'Hendra Kurniyawan', 'SOL', NULL, 'UNIT BESUKI 2', 'KC Situbondo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(88, '00336682', 'Novita Nadhirotul Hasanah', 'SOL', NULL, 'UNIT AMBULU', 'KC Jember', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(89, '00230610', 'Uly Arifianti', 'SOL', NULL, 'UNIT PAGERWOJO', 'KC Tulungagung', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(90, '00257325', 'Lutfi Andrea Surviana Putri', 'SOL', NULL, 'UNIT WATULIMO', 'KC Trenggalek', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(91, '00022110', 'Deddyk Wawan Setiawan', 'SOL', NULL, 'UNIT PANEKAN', 'KC Magetan', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(92, '00057425', 'Andri Puji Lestari', 'SOL', NULL, 'UNIT DURENAN', 'KC Trenggalek', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(93, '00279614', 'Dita Okta Silvia', 'SOL', NULL, 'UNIT SOEKARNO HATTA PARE', 'KC Pare', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(94, '00275388', 'Irma Nurul Rochmah', 'SOL', NULL, 'UNIT KETAPANG PROBOLINGGO', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(95, '00159850', 'Virgianto Mulyawan', 'SOL', NULL, 'UNIT PURWOREJO MADIUN', 'KC Madiun', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(96, '00215294', 'Juwita Sih Retnaning Mulyo', 'SOL', NULL, 'UNIT DAMPIT', 'KC Malang Marthadinata', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(97, '00020532', 'Anang Budi Prasetyo', 'SOL', NULL, 'UNIT BENDOSEWU', 'KC Blitar', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(98, '00022648', 'Dimei Wastoadibowo', 'SOL', NULL, 'UNIT PATIHANROWO', 'KC Nganjuk', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(99, '00161224', 'Nyawiji Ningastuti Hariyati', 'SOL', NULL, 'UNIT SUMBERASIH', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(100, '00138542', 'Nihlatul Khairi', 'SOL', NULL, 'UNIT PAJARAKAN', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(101, '00218302', 'Yopi Lucky Irnanto', 'SOL', NULL, 'UNIT PASAR BANTUR', 'KC Kepanjen', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(102, '00287441', 'Anna Oktavia Permata', 'SOL', NULL, 'UNIT KARE', 'KC Madiun', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(103, '00064062', 'Bambang Priyambada', 'SOL', NULL, 'UNIT TEMBOKREJO', 'KC Banyuwangi', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(104, '00057090', 'Cahyo Widyatmoko Nugroho', 'SOL', NULL, 'UNIT NGRAYUN', 'KC Ponorogo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(105, '00218317', 'Aditya Putra Bagus Sugiyanto', 'SOL', NULL, 'UNIT DAGANGAN', 'KC Madiun', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(106, '00056624', 'Ike Yulia Ikawati', 'SOL', NULL, 'UNIT SUBOH', 'KC Situbondo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(107, '00030514', 'Winarti', 'SOL', NULL, 'UNIT ROGOJAMPI', 'KC Banyuwangi', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(108, '00191341', 'Istianingrum Kurnia Mandasari', 'SOL', NULL, 'UNIT LOCERET', 'KC Nganjuk', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(109, '00236698', 'Kusma Agustina', 'SOL', NULL, 'UNIT NGANCAR', 'KC Kediri', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(110, '00218344', 'Rista Nurcahyani Iroe', 'SOL', NULL, 'UNIT WONOASIH', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(111, '00169658', 'Pele Tardele', 'SOL', NULL, 'UNIT GRUJUGAN', 'KC Bondowoso', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(112, '00222363', 'Dian Rosita Dewi', 'SOL', NULL, 'UNIT PATOK', 'KC Blitar', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(113, '00191344', 'Siti Nurjanah', 'SOL', NULL, 'UNIT KELURAHAN', 'KC Nganjuk', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(114, '00006830', 'Nanang Rahman', 'SOL', NULL, 'UNIT MUNJUNGAN', 'KC Trenggalek', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(115, '00232025', 'Alfan Diar Pramana', 'SOL', NULL, 'UNIT BESUKI SITUBONDO', 'KC Situbondo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(116, '00229580', 'Faril Imam Saputra', 'SOL', NULL, 'UNIT BESUK', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(117, '00165537', 'Arys Tribudhi Hutama', 'SOL', NULL, 'UNIT LENGKONG NGANJUK', 'KC Nganjuk', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(118, '00057942', 'Santo Ibnu Prabowo Setyo P', 'SOL', NULL, 'UNIT KOTAANYAR', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(119, '00023295', 'Mas Andy Soesanto', 'SOL', NULL, 'UNIT KREJENGAN', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(120, '00057632', 'Novi Indriyani', 'SOL', NULL, 'UNIT SUMBERJAMBE', 'KC Jember', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(121, '00056569', 'Didit Ilham Nurcahyono', 'SOL', NULL, 'UNIT MUNENG', 'KC Madiun', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(122, '00163421', 'Firman Eka Permana', 'SOL', NULL, 'UNIT SENDANG BIRU', 'KC Malang Marthadinata', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(123, '00267522', 'Dwi Irmawanti', 'SOL', NULL, 'UNIT MANGARAN', 'KC Situbondo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(124, '00061315', 'Mohamad Irfan Efendy', 'SOL', NULL, 'UNIT PASAR BRUMBUNG', 'KC Pare', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(125, '00061501', 'Teguh Supriyanto', 'SOL', NULL, 'UNIT PANGGUL', 'KC Trenggalek', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(126, '00138536', 'Eko Frisdiyanto', 'SOL', NULL, 'UNIT KRUCIL', 'KC Probolinggo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(127, '00055568', 'Ratih Ratna Endriasari', 'SOL', NULL, 'UNIT WENDIT', 'KC Malang Sutoyo', NULL, NULL, '2026-12-02 02:10:35', '2026-12-02 02:10:35'),
(128, '00053660', 'Indah Prahastuti', 'SOL', NULL, 'UNIT Sukonatar', 'KC Banyuwangi', NULL, NULL, '2026-12-04 01:05:11', '2026-12-04 01:05:11'),
(129, '00280771', 'Arif Rakhman Guntarto', 'SOL', NULL, 'UNIT Sukosari', 'KC Bondowoso', NULL, NULL, '2026-12-04 01:05:11', '2026-12-04 01:05:11'),
(130, '00020925', 'Indrie Yati Mangastuti', 'SOL', NULL, 'UNIT Patrang', 'KC Jember', NULL, NULL, '2026-12-04 01:05:11', '2026-12-04 01:05:11'),
(131, '00149171', 'Satyo Wahyu Diantoro Putro', 'SOL', NULL, 'UNIT Pasrujambe', 'KC Lumajang', NULL, NULL, '2026-12-04 01:05:11', '2026-12-04 01:05:11'),
(132, '00157098', 'Ryzkha Chandra Waty', 'SOL', NULL, 'UNIT Krai', 'KC Lumajang', NULL, NULL, '2026-12-04 01:05:11', '2026-12-04 01:05:11'),
(133, '00022215', 'Novi Widiastuti', 'SOL', NULL, 'UNIT Bendo', 'KC Magetan', NULL, NULL, '2026-12-04 01:05:11', '2026-12-04 01:05:11'),
(134, '00138210', 'Zai Ardam Fatta', 'SOL', NULL, 'UNIT KERTOSONO II', 'KC Nganjuk', NULL, NULL, '2026-12-04 01:05:12', '2026-12-04 01:05:12'),
(135, '00235734', 'Veny Indriyana', 'SOL', NULL, 'UNIT Pasar Ngumpul', 'KC Ponorogo', NULL, NULL, '2026-12-04 01:05:12', '2026-12-04 01:05:12'),
(136, '00221034', 'Ririn Oktavia Sari', 'SOL', NULL, 'UNIT Kota Tulungagung', 'KC Tulungagung', NULL, NULL, '2026-12-04 01:05:12', '2026-12-04 01:05:12');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('6MgrZitRmq2sGi1l1UZugU7L0wIACqGW453Zdxph', NULL, '114.8.221.42', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVlYYUxsc084M09EQUNmVXo2VHpLMDBWd2I1cHF2dnZpeEZLR1g3RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHBzOi8vcmV2ZWFscy1tdXR1YWwtY2VyYW1pYy1oYXJ2YXJkLnRyeWNsb3VkZmxhcmUuY29tL3FyIjtzOjU6InJvdXRlIjtzOjc6InFyLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796643620),
('8TjkIYuhtYsUO9JPajiQq20yAtiohG428pDCDTOx', NULL, '114.8.221.42', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZFJuVlU5ZWVYWHI1ZkdsOE1jOEtaajJqOVdwaHhodmk1czFDWVNDbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njg6Imh0dHBzOi8vcmV2ZWFscy1tdXR1YWwtY2VyYW1pYy1oYXJ2YXJkLnRyeWNsb3VkZmxhcmUuY29tL2FkbWluL2xvZ2luIjtzOjU6InJvdXRlIjtzOjExOiJhZG1pbi5sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796643613),
('EHaU6ldbkzElJB8ups6DKu9ml9OOasJWqicz1qAu', NULL, '36.67.33.146', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWFYazNvN2dRTG9Ma2xCTjVqenFENE14QlZaZ2JmdXFzU3RYb2tkWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njk6Imh0dHBzOi8vZWZmb3J0cy1leGNoYW5nZXMtaW5mb3JtYWwtY2Fyb2wudHJ5Y2xvdWRmbGFyZS5jb20vYWJzZW5zaS9xciI7czo1OiJyb3V0ZSI7czoxODoiYXR0ZW5kYW5jZS5xci5zaG93Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796625105),
('eQiGyrWD8InBCCNBGvTqnqZksmiUHoIsOcwIxcOp', 11, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiYm5rS0hZNW9pYmJHV0RKRVRBSlJzOTIxY3pkMmpRQ1djZlRtSjdrNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzU6Imh0dHBzOi8vZWZmb3J0cy1leGNoYW5nZXMtaW5mb3JtYWwtY2Fyb2wudHJ5Y2xvdWRmbGFyZS5jb20vYWRtaW4vcGVzZXJ0YS80NSI7czo1OiJyb3V0ZSI7czoyMzoiYWRtaW4ucGFydGljaXBhbnRzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUyOiJsb2dpbl9hZG1pbl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjExO3M6MTk6InBhc3N3b3JkX2hhc2hfYWRtaW4iO3M6NjQ6ImY5MDFlYTQ4ZjdjMjU2NzdiYWE5ZDU4NjI0OWQ0NGYxODA1YWIwZmY2NjBkZWU1MGRmOWMxYTVhOTQ1Mzg4ZTYiO30=', 1796626044),
('ETanXPp4yGJ5hvubfnj78foZSlQYYdY0XA98xcGb', NULL, '114.8.221.42', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWloTENkYnFxQmF0M29SZ2dxVWhnRWNzeUp1NUlkNG9oUVNvenlDTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njc6Imh0dHBzOi8vcmV2ZWFscy1tdXR1YWwtY2VyYW1pYy1oYXJ2YXJkLnRyeWNsb3VkZmxhcmUuY29tL2Fic2Vuc2kvcXIiO3M6NToicm91dGUiO3M6MTg6ImF0dGVuZGFuY2UucXIuc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796643620),
('IkYUp6RS7gIzho2eLAT08dzFeuHvamJLvjt7msWS', NULL, '114.8.221.42', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0tRMlI3bUhmSzFzQ2ZBZ0NZZDRUQ29NdVhKZkhkcHFVMkEyWXNSMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTY6Imh0dHBzOi8vcmV2ZWFscy1tdXR1YWwtY2VyYW1pYy1oYXJ2YXJkLnRyeWNsb3VkZmxhcmUuY29tIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796643597),
('in1Tr1gcZmYydXl2eymoztlViQCyGhobxTHnDGmL', NULL, '114.8.221.42', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGpWaDJvaVpscWxwWTI2aGo2UnY2WUUxTHFiR2VZNUZUbXcyRENySiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Njc6Imh0dHBzOi8vcmV2ZWFscy1tdXR1YWwtY2VyYW1pYy1oYXJ2YXJkLnRyeWNsb3VkZmxhcmUuY29tL2Fic2Vuc2kvcXIiO3M6NToicm91dGUiO3M6MTg6ImF0dGVuZGFuY2UucXIuc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796643613),
('M16NOVNWBaI3ViSq0JgXPNzYhFaqM6mZx9hkd19Y', NULL, '114.8.221.42', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVc4RDFMS0xwcXNXWDRDckRZWXduSFpsMURmTWpTeDVvWjh5TXJ1RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHBzOi8vcmV2ZWFscy1tdXR1YWwtY2VyYW1pYy1oYXJ2YXJkLnRyeWNsb3VkZmxhcmUuY29tL3FyIjtzOjU6InJvdXRlIjtzOjc6InFyLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796643614),
('V85yQpKzNotkQxycOPce2m4ZkhdUXYzJrIczxNTy', NULL, '36.67.33.146', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmttMGpDcVVQemJQNlI0TVVuRFpFRGJJNmNyRXg5UGVORXBHdjNpMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjE6Imh0dHBzOi8vZWZmb3J0cy1leGNoYW5nZXMtaW5mb3JtYWwtY2Fyb2wudHJ5Y2xvdWRmbGFyZS5jb20vcXIiO3M6NToicm91dGUiO3M6NzoicXIuc2hvdyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796625104),
('vzOjqgVH7igUYa0qGmjIHpD7TlCHxCTe5QQtuQmN', NULL, '114.8.221.42', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXZweXVoWUJYQkdjZjUxTnVocG5OZkJsbDVkTGhWeDE1VFl1NHk2YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHBzOi8vcmV2ZWFscy1tdXR1YWwtY2VyYW1pYy1oYXJ2YXJkLnRyeWNsb3VkZmxhcmUuY29tL2Fic2Vuc2kiO3M6NToicm91dGUiO3M6MTU6ImF0dGVuZGFuY2UuZm9ybSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796643598),
('WtKYy66gJYSorP2vYAcykMiJpK0wxP8UabDF9THx', NULL, '127.0.0.1', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHdjY29tQVNCZXN5Sk1jQUNFenpZQnhHQ0lBbjI5TGEwY1EyY2NGMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796643504),
('wxWMPEDQGGRJYKhLd3kmblJDdxAEHo3riaiKxosd', NULL, '36.67.33.146', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoibUo3T1g2b2xjUllMNW53MVp5NUwwazl4cGRJdWkyVE1kSmdqVjNZcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjU6Imh0dHBzOi8vZWZmb3J0cy1leGNoYW5nZXMtaW5mb3JtYWwtY2Fyb2wudHJ5Y2xvdWRmbGFyZS5jb20vcXIvc3ZnIjtzOjU6InJvdXRlIjtzOjY6InFyLnN2ZyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTI6ImxvZ2luX2FkbWluXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTE7czoxOToicGFzc3dvcmRfaGFzaF9hZG1pbiI7czo2NDoiZjkwMWVhNDhmN2MyNTY3N2JhYTlkNTg2MjQ5ZDQ0ZjE4MDVhYjBmZjY2MGRlZTUwZGY5YzFhNWE5NDUzODhlNiI7fQ==', 1796635765),
('ZuE1djjrKG9KievPXpnGLLqmROvQJr1gOOUsn8Zl', NULL, '114.8.221.42', 'curl/8.1.2', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTlFUzRjczFLR0VKYncxV04zS1lmVVB1amdueHZHMGhEVUk5UUhqZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjM6Imh0dHBzOi8vcmV2ZWFscy1tdXR1YWwtY2VyYW1pYy1oYXJ2YXJkLnRyeWNsb3VkZmxhcmUuY29tL2RhZnRhciI7czo1OiJyb3V0ZSI7czoyMDoicGFydGljaXBhbnQucmVnaXN0ZXIiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796643597);

-- --------------------------------------------------------

--
-- Struktur dari tabel `statement_versions`
--

CREATE TABLE `statement_versions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version_number` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `body` longtext NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `statement_versions`
--

INSERT INTO `statement_versions` (`id`, `version_number`, `title`, `body`, `is_active`, `published_at`, `created_by`, `created_at`, `updated_at`) VALUES
(10, 5, 'Lembar Komitmen', '# PENINGKATAN KINERJA SUPERVISOR (SPV)\n# Kegiatan Pembinaan dan Evaluasi Kinerja oleh Regional Office Malang\n\n## A. PERNYATAAN KOMITMEN\nSaya yang bertanda tangan di bawah ini, sebagai Supervisor, menyatakan kesanggupan dan komitmen untuk melakukan perbaikan kinerja secara konsisten, meningkatkan kualitas pengawasan, serta memastikan seluruh target dan standar operasional tercapai sesuai ketentuan perusahaan.\n\nAdapun komitmen yang akan saya laksanakan adalah sebagai berikut:\n\n## B. POIN-POIN KOMITMEN\n| NO | AREA KOMITMEN | TARGET/STANDAR PENCAPAIAN |\n| --- | --- | --- |\n| 1 | Pencapaian COE | Mencapai minimal 70% sesuai target yang ditetapkan |\n| 2 | SMART Frontliner | Mencapai minimal 80% sesuai standar penilaian |\n| 3 | BRIMEN Operasional dan Kredit | Memastikan seluruh dokumen BRIMEN ditatausahakan dengan benar, lengkap, aman, dan sesuai SLA |\n| 4 | Pencapaian CASA | Meningkatkan pertumbuhan dan pencapaian CASA melalui aktivitas akuisisi, retensi, dan peningkatan saldo nasabah |\n| 5 | Pengawasan Operasional | Melaksanakan pengawasan operasional secara aktif, berkala, terdokumentasi, serta memastikan seluruh penyimpangan ditindaklanjuti |\n| 6 | Kepatuhan terhadap SOP | Memastikan seluruh aktivitas operasional dan pelayanan berjalan sesuai SOP, ketentuan, dan kebijakan perusahaan |\n| 7 | Pengendalian Risiko dan Fraud | Melakukan deteksi dini terhadap potensi penyimpangan, fraud, dan risiko operasional serta segera melakukan eskalasi |\n| 8 | Kualitas Pelayanan | Memastikan pelayanan kepada nasabah berjalan cepat, tepat, ramah, dan sesuai standar layanan |\n| 9 | Produktivitas dan Disiplin Tim | Melakukan briefing, pembagian tugas, monitoring produktivitas, serta evaluasi kinerja anggota tim secara rutin |\n| 10 | Penyelesaian Temuan Audit | Memastikan seluruh temuan audit maupun hasil pemeriksaan ditindaklanjuti dan diselesaikan sesuai batas waktu |\n| 11 | Monitoring dan Evaluasi | Melakukan monitoring pencapaian KPI secara berkala serta menyusun langkah perbaikan atas indikator yang belum tercapai |\n| 12 | Pengembangan Kompetensi | Meningkatkan kompetensi diri dan anggota tim melalui coaching, sharing, dan pendampingan secara berkelanjutan |\n\n## C. RENCANA AKSI PERBAIKAN\nSaya berkomitmen melaksanakan langkah-langkah berikut:\n1. Melakukan monitoring pencapaian target setiap hari dan evaluasi secara mingguan.\n2. Menyusun action plan terhadap indikator kinerja yang belum tercapai.\n3. Melakukan coaching dan pendampingan kepada Frontliner yang belum mencapai standar.\n4. Melakukan pengawasan langsung terhadap proses operasional dan kepatuhan terhadap SOP.\n5. Mengidentifikasi kendala dan melakukan eskalasi kepada pimpinan apabila diperlukan.\n6. Menyampaikan laporan perkembangan pencapaian dan tindak lanjut kepada AMOL/Kaunit secara berkala.\n\n## D. TARGET WAKTU PENYELESAIAN\nSaya bersedia menjalankan komitmen ini mulai tanggal 14 Desember 2026 dan bersedia mengikuti evaluasi berkala oleh Regional Office Malang.\n\n## E. KESEDIAAN MENERIMA KONSEKUENSI / PUNISHMENT\nSaya menyatakan bahwa:\n1. Bersedia bertanggung jawab penuh atas pelaksanaan seluruh poin komitmen peningkatan kinerja yang telah ditandatangani.\n2. Bersedia menerima evaluasi dan penilaian dari Regional Office maupun pimpinan atas realisasi komitmen yang telah ditetapkan.\n3. Apabila tidak menunjukkan perbaikan kinerja, tidak melaksanakan action plan, atau tidak mencapai target yang telah disepakati tanpa alasan yang dapat dipertanggungjawabkan, saya bersedia menerima konsekuensi atau punishment sesuai ketentuan dan kebijakan perusahaan yang berlaku.\n4. Bersedia menerima pembinaan lanjutan serta tindakan manajerial sesuai hasil evaluasi dan tingkat ketidakpatuhan terhadap komitmen.\n5. Tidak akan menjadikan kendala sebagai alasan untuk tidak melakukan upaya perbaikan, dan akan secara proaktif menyampaikan setiap permasalahan beserta alternatif solusinya kepada pimpinan.\n6. Apabila terdapat temuan berulang, bersedia untuk tidak ditempatkan pada posisi dan Unit Kerja yang sama.\n\nPernyataan ini saya buat dengan penuh kesadaran, tanpa paksaan dari pihak mana pun, serta sebagai bentuk tanggung jawab dan kesungguhan saya dalam meningkatkan kinerja dan menjalankan fungsi sebagai Supervisor.\n\nDemikian lembar komitmen ini saya buat dengan penuh kesadaran, tanggung jawab, dan kesungguhan untuk dilaksanakan.', 1, '2026-12-02 01:15:29', 11, '2026-11-30 04:23:11', '2026-12-02 01:15:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_admin_id_foreign` (`admin_id`),
  ADD KEY `activity_logs_subject_type_subject_id_index` (`subject_type`,`subject_id`),
  ADD KEY `activity_logs_created_at_index` (`created_at`),
  ADD KEY `activity_logs_action_index` (`action`);

--
-- Indeks untuk tabel `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`),
  ADD KEY `admins_is_active_index` (`is_active`);

--
-- Indeks untuk tabel `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attendances_participant_id_unique` (`participant_id`),
  ADD KEY `attendances_recorded_by_admin_id_foreign` (`recorded_by_admin_id`),
  ADD KEY `attendances_checked_in_at_index` (`checked_in_at`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `consents`
--
ALTER TABLE `consents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `consents_participant_version_unique` (`participant_id`,`statement_version_id`),
  ADD UNIQUE KEY `consents_reference_number_unique` (`reference_number`),
  ADD KEY `consents_statement_version_id_foreign` (`statement_version_id`),
  ADD KEY `consents_approved_at_index` (`approved_at`);

--
-- Indeks untuk tabel `event_settings`
--
ALTER TABLE `event_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `office_units`
--
ALTER TABLE `office_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `office_units_uker_code_unique` (`uker_code`),
  ADD KEY `office_units_branch_office_index` (`branch_office`),
  ADD KEY `office_units_is_active_index` (`is_active`);

--
-- Indeks untuk tabel `participants`
--
ALTER TABLE `participants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `participants_personal_number_unique` (`personal_number`),
  ADD UNIQUE KEY `participants_email_unique` (`email`),
  ADD KEY `participants_office_unit_id_foreign` (`office_unit_id`),
  ADD KEY `participants_created_at_index` (`created_at`),
  ADD KEY `participants_name_index` (`name`),
  ADD KEY `participants_uker_code_index` (`uker_code`),
  ADD KEY `participants_branch_office_index` (`branch_office`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `statement_versions`
--
ALTER TABLE `statement_versions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `statement_versions_version_number_unique` (`version_number`),
  ADD KEY `statement_versions_created_by_foreign` (`created_by`),
  ADD KEY `statement_versions_is_active_index` (`is_active`),
  ADD KEY `statement_versions_published_at_index` (`published_at`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=126;

--
-- AUTO_INCREMENT untuk tabel `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=146;

--
-- AUTO_INCREMENT untuk tabel `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `consents`
--
ALTER TABLE `consents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT untuk tabel `event_settings`
--
ALTER TABLE `event_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `office_units`
--
ALTER TABLE `office_units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT untuk tabel `participants`
--
ALTER TABLE `participants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=175;

--
-- AUTO_INCREMENT untuk tabel `statement_versions`
--
ALTER TABLE `statement_versions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_participant_id_foreign` FOREIGN KEY (`participant_id`) REFERENCES `participants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendances_recorded_by_admin_id_foreign` FOREIGN KEY (`recorded_by_admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `consents`
--
ALTER TABLE `consents`
  ADD CONSTRAINT `consents_participant_id_foreign` FOREIGN KEY (`participant_id`) REFERENCES `participants` (`id`),
  ADD CONSTRAINT `consents_statement_version_id_foreign` FOREIGN KEY (`statement_version_id`) REFERENCES `statement_versions` (`id`);

--
-- Ketidakleluasaan untuk tabel `participants`
--
ALTER TABLE `participants`
  ADD CONSTRAINT `participants_office_unit_id_foreign` FOREIGN KEY (`office_unit_id`) REFERENCES `office_units` (`id`);

--
-- Ketidakleluasaan untuk tabel `statement_versions`
--
ALTER TABLE `statement_versions`
  ADD CONSTRAINT `statement_versions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
