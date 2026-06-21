<?php
// modules/auth/logout.php
require_once __DIR__ . '/../../bootstrap.php';

if (Auth::isLoggedIn()) {
    logActivity($db, $_SESSION['user_id'], 'Logout');
    $auth = new Auth($db);
    $auth->logout();
}

redirect('/modules/auth/login.php');
