<?php
// Eliminar la cookie del token JWT
setcookie("auth_token", "", time() - 3600, "/");

// Redirigir al login
header("Location: ../views/login-v2.php");
exit;