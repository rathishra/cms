<?php
require_once __DIR__ . "/config/config.php";

if (isset($_SESSION['user_id'])) {
    header("Location: " . BASE_URL . "dashboard/dashboard.php");
    exit();
}

require __DIR__ . "/auth/login.php";
?>
