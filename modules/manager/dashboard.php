<?php
// modules/manager/dashboard.php
require_once __DIR__ . '/../../bootstrap.php';
Auth::requireRole('manager', 'admin');

require_once __DIR__ . '/../../includes/header.php';
?>

<div class="card">
    <h2>Dashboard Manager</h2>
    <p>Selamat datang, <?= e($_SESSION['nama_lengkap']) ?>.</p>
    <p style="color:#64748b; font-size:13px;">
        Catatan: ini dashboard placeholder. Kalau modul manager versi lengkap
        sudah kamu kerjakan sebelumnya di chat lain, kirim file aslinya ke sini
        biar aku gabungkan / lanjutkan, bukan ditimpa.
    </p>
</div>

<?php require_once __DIR__ . '/../../includes/footer.php'; ?>
