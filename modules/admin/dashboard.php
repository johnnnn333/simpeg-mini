<?php
// modules/admin/dashboard.php
require_once __DIR__ . '/../../bootstrap.php';
Auth::requireRole('admin');

require_once __DIR__ . '/../../includes/header.php';
?>

<div class="card">
    <h2>Dashboard Admin / HRD</h2>
    <p>Selamat datang, <?= e($_SESSION['nama_lengkap']) ?>.</p>
    <p style="color:#64748b; font-size:13px;">
        Modul admin (CRUD data karyawan, kelola user) belum diisi —
        ini baru kerangka dasar supaya login admin bisa langsung dites.
    </p>
</div>

<?php require_once __DIR__ . '/../../includes/footer.php'; ?>
