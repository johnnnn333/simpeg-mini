<?php
// modules/auth/login.php
require_once __DIR__ . '/../../bootstrap.php';

// Kalau sudah login, langsung lempar ke dashboard masing-masing role
if (Auth::isLoggedIn()) {
    redirect('/modules/' . $_SESSION['role'] . '/dashboard.php');
}

$auth = new Auth($db);
$rateLimiter = new RateLimiter($db);
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    // 1. Validasi CSRF token dulu, sebelum proses apapun
    if (!CSRF::validateToken($_POST['csrf_token'] ?? null)) {
        $error = 'Token keamanan tidak valid. Silakan refresh halaman dan coba lagi.';
    } else {
        $username = trim($_POST['username'] ?? '');
        $password = $_POST['password'] ?? '';

        if ($username === '' || $password === '') {
            $error = 'Username dan password wajib diisi.';
        }
        // 2. Cek apakah akun sedang dikunci karena terlalu banyak gagal login
        elseif ($rateLimiter->isLocked($username)) {
            $sisaMenit = $rateLimiter->getRemainingLockTime($username);
            $error = "Akun terkunci karena terlalu banyak percobaan gagal. Coba lagi dalam {$sisaMenit} menit.";
        } else {
            // 3. Cek kredensial
            $user = $auth->attemptLogin($username, $password);

            if ($user) {
                $rateLimiter->resetAttempts($username);
                $auth->login($user);
                logActivity($db, $user['id'], 'Login berhasil');
                redirect('/modules/' . $user['role'] . '/dashboard.php');
            } else {
                $rateLimiter->recordFailedAttempt($username);
                logActivity($db, null, "Login gagal untuk username: {$username}");
                $error = 'Username atau password salah.';
            }
        }
    }
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - <?= e(APP_NAME) ?></title>
    <link rel="stylesheet" href="<?= BASE_URL ?>/assets/css/style.css">
</head>
<body>

<div class="login-wrapper">
    <div class="login-box">
        <h1><?= e(APP_NAME) ?></h1>
        <p class="subtitle">Sistem Informasi Kepegawaian</p>

        <?php if ($error): ?>
            <div class="alert alert-error"><?= e($error) ?></div>
        <?php endif; ?>

        <form method="POST" action="">
            <?= CSRF::tokenField() ?>

            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required autofocus
                       value="<?= e($_POST['username'] ?? '') ?>">
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>

            <button type="submit" class="btn">Masuk</button>
        </form>
    </div>
</div>

</body>
</html>
