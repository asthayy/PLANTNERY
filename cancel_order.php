<?php
session_start();
require_once 'include/connect.php';

if (!isset($_SESSION['U_id'])) {
    header("Location: login.php");
    exit;
}

$user_id = $_SESSION['U_id'];

if (isset($_GET['cancel']) && is_numeric($_GET['cancel'])) {
    $cancel_oid = (int) $_GET['cancel'];

    // Check if the order belongs to the user and is Pending
    $stmt = $conn->prepare("SELECT * FROM orders WHERE o_id = ? AND U_id = ? AND order_status = 'Pending'");
    if ($stmt) {
        $stmt->bind_param("ii", $cancel_oid, $user_id);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows > 0) {
            // Update status to Cancelled
            $update_stmt = $conn->prepare("UPDATE orders SET order_status = 'Cancelled' WHERE o_id = ?");
            if ($update_stmt) {
                $update_stmt->bind_param("i", $cancel_oid);
                $update_stmt->execute();
                $update_stmt->close();

                $_SESSION['cancel_success'] = true;
            }
        }
        $stmt->close();
    }
}

header("Location: my_order.php");
exit;
