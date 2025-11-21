<?php
session_start();
session_unset();     // Remove all session variables
session_destroy();   // Destroy the session

// Redirect to index.php with a logout flag
header("Location: index.php?logout=1");
exit;
