<?php
// modules/karyawan/dashboard.php
require_once __DIR__ . '/../../bootstrap.php';
Auth::requireRole('karyawan');

require_once __DIR__ . '/../../includes/header.php';
?>

<div class="card">
    <h2>Dashboard Karyawan</h2>
    <p>Selamat datang, <?= e($_SESSION['nama_lengkap']) ?>.</p>
</div>

<?php require_once __DIR__ . '/../../includes/footer.php'; ?>
