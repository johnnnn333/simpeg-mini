-- =========================================================
-- SIMPEG MINI — Sistem Informasi Kepegawaian Sederhana
-- Database: simpeg_mini
-- =========================================================

CREATE DATABASE IF NOT EXISTS simpeg_mini
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE simpeg_mini;

-- ---------------------------------------------------------
-- Tabel: users
-- Menyimpan akun login + role + data rate limiting
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    username        VARCHAR(50)  NOT NULL UNIQUE,
    password        VARCHAR(255) NOT NULL,        -- bcrypt hash
    nama_lengkap    VARCHAR(100) NOT NULL,
    role            ENUM('admin', 'manager', 'karyawan') NOT NULL DEFAULT 'karyawan',
    failed_attempts INT NOT NULL DEFAULT 0,
    locked_until    DATETIME NULL,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- Tabel: karyawan
-- Data kepegawaian, terhubung 1:1 ke users
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS karyawan (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    user_id         INT NOT NULL,
    nip             VARCHAR(30) NOT NULL UNIQUE,
    jabatan         VARCHAR(100) NOT NULL,
    departemen      VARCHAR(100) NOT NULL,
    no_telepon      VARCHAR(20) NULL,
    alamat          TEXT NULL,
    tanggal_masuk   DATE NULL,
    status          ENUM('aktif', 'nonaktif', 'cuti') NOT NULL DEFAULT 'aktif',
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_karyawan_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- Tabel: activity_log
-- Mencatat aktivitas penting (login, logout, perubahan data)
-- Berguna untuk audit trail
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS activity_log (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NULL,
    aktivitas   VARCHAR(255) NOT NULL,
    ip_address  VARCHAR(45) NULL,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_log_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- Data awal (dummy)
-- Password asli untuk SEMUA akun di bawah: "password123"
-- Hash dibuat dengan bcrypt (cost 10)
-- ---------------------------------------------------------
INSERT INTO users (username, password, nama_lengkap, role) VALUES
('admin1',   '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Admin Utama',     'admin'),
('manager1', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Budi Manager',    'manager'),
('karyawan1','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Siti Karyawan',   'karyawan');

INSERT INTO karyawan (user_id, nip, jabatan, departemen, no_telepon, alamat, tanggal_masuk, status) VALUES
(1, '198001012010011001', 'Administrator Sistem', 'IT',           '081200000001', 'Jakarta', '2010-01-01', 'aktif'),
(2, '198505152012012002', 'Manajer Operasional',  'Operasional',  '081200000002', 'Wonosobo', '2012-01-02', 'aktif'),
(3, '199003202015013003', 'Staff Administrasi',   'Administrasi', '081200000003', 'Wonosobo', '2015-01-03', 'aktif');

-- =========================================================
-- CATATAN PENTING UNTUK KRISNA:
-- Hash bcrypt di atas adalah CONTOH. Sebelum import, generate
-- ulang hash untuk password yang kamu mau pakai sendiri dengan:
--
--   php -r "echo password_hash('passwordkamu', PASSWORD_BCRYPT);"
--
-- Lalu ganti kolom `password` di INSERT users di atas.
-- =========================================================
