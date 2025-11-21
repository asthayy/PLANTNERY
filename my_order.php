<?php
include_once('include/pre_loader.php');
session_start();
require_once 'include/connect.php';

// Ensure user is logged in
if (!isset($_SESSION['U_id'])) {
    header("Location: login.php");
    exit;
}

include_once('include/header.php');

$user_id = $_SESSION['U_id'];

// Pagination setup
$limit = 5; // orders per page
$page = isset($_GET['page']) && is_numeric($_GET['page']) ? (int) $_GET['page'] : 1;
$offset = ($page - 1) * $limit;

// Get total number of orders for pagination
$total_stmt = $conn->prepare("SELECT COUNT(*) as total FROM orders WHERE U_id = ?");
$total_stmt->bind_param("i", $user_id);
$total_stmt->execute();
$total_result = $total_stmt->get_result()->fetch_assoc();
$total_orders = $total_result['total'];
$total_stmt->close();
$total_pages = ceil($total_orders / $limit);

// Fetch paginated orders
$order_stmt = $conn->prepare("SELECT * FROM orders WHERE U_id = ? ORDER BY o_id ASC LIMIT ?, ?");
$order_stmt->bind_param("iii", $user_id, $offset, $limit);
$order_stmt->execute();
$result = $order_stmt->get_result();
$orders = $result->fetch_all(MYSQLI_ASSOC);
$order_stmt->close();
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>My Orders</title>
    <style>
        .order {
            max-width: 1200px;
            margin: 60px 0 60px 150px;
            padding: 30px;
        }

        .order h1 {
            text-align: center;
            color: #28702b;
            font-size: 40px;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.05);
            border-radius: 10px;
            overflow: hidden;
        }

        table th,
        table td {
            padding: 14px 12px;
            border-bottom: 2px solid #efefef;
            border-right: 2px solid #efefef;
            text-align: center;
        }

        table th:last-child,
        table td:last-child {
            border-right: none;
        }

        table th {
            background-color: #4CAF50;
            color: white;
            font-weight: 600;
        }

        table tr:hover {
            background-color: #fafafa;
        }

        .btn-view,
        .btn-cancel {
            padding: 6px 14px;
            margin: 4px;
            border: none;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            transition: background-color 0.2s ease;
        }

        .btn-view {
            background-color: #2196F3;
            color: white;
        }

        .btn-view:hover {
            background-color: #0b7dda;
            color: white;
        }

        .btn-cancel {
            background-color: #f44336;
            color: white;
        }

        .btn-cancel:hover {
            background-color: #d32f2f;
            color: white;
        }

        .badge {
            padding: 4px 8px;
            border-radius: 4px;
        }

        .bg-warning {
            background-color: #ffc107;
            color: #212529;
        }

        .bg-success {
            background-color: #28a745;
            color: #fff;
        }

        .bg-danger {
            background-color: #dc3545;
            color: #fff;
        }

        .bg-secondary {
            background-color: #6c757d;
            color: #fff;
        }

        /* Pagination styling */
        .pagination {
            margin-top: 20px;
            text-align: center;
        }

        .pagination .page-btn {
            display: inline-block;
            margin: 0 5px;
            padding: 5px 12px;
            background-color: #f0f0f0;
            color: #333;
            text-decoration: none;
            border-radius: 4px;
        }

        .pagination .page-btn.active {
            background-color: #367342;
            color: #fff;
        }

        .pagination .page-btn:hover {
            background-color: #367342;
            color: #fff;
        }
    </style>
</head>

<body>
    <div class="order">
        <h1>My Orders</h1>

        <?php if (count($orders) > 0): ?>
            <table>
                <tr>
                    <th>Order ID</th>
                    <th>Amount</th>
                    <th>Payment Status</th>
                    <th>Payment Method</th>
                    <th>Order Date</th>
                    <th>Order Status</th>
                    <th>Action</th>
                </tr>
                <?php
                $i = $offset + 1;
                foreach ($orders as $order):
                    // Convert DB time to Nepal time
                    date_default_timezone_set("Asia/Kathmandu");
                    $orderDateTime = new DateTime($order['Order_date']);

                    // Order status badges
                    $status = $order['order_status'];
                    $statusClass = 'bg-secondary';
                    if ($status === 'Pending')
                        $statusClass = 'bg-warning';
                    elseif ($status === 'Completed')
                        $statusClass = 'bg-success';
                    elseif ($status === 'Cancelled')
                        $statusClass = 'bg-danger';
                    ?>
                    <tr>
                        <td><?= $i++ ?></td>
                        <td>Rs. <?= number_format($order['Amount'], 2) ?></td>

                        <!-- Payment Status: plain text -->
                        <td><?= htmlspecialchars($order['payment_status']) ?></td>

                        <td><?= htmlspecialchars($order['Payment_Method']) ?></td>
                        <td><?= $orderDateTime->format("F d, Y h:i A") ?></td>

                        <!-- Order Status: colorful badge -->
                        <td><span class="badge <?= $statusClass ?>"><?= htmlspecialchars($status) ?></span></td>

                        <td>
                            <a class="btn-view" href="view_order.php?oid=<?= $order['o_id'] ?>">View</a>
                            <?php if (
                                $status !== 'Completed' &&
                                $status !== 'Cancelled' &&
                                !(
                                    in_array($order['Payment_Method'], ['Khalti', 'eSewa']) &&
                                    $order['payment_status'] === 'Paid'
                                )
                            ): ?>
                                <a class="btn-cancel" href="cancel_order.php?cancel=<?= $order['o_id'] ?>"
                                    onclick="return confirm('Are you sure you want to cancel this order?');">Cancel</a>
                            <?php endif; ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </table>

            <!-- Pagination -->
            <?php if ($total_pages > 1): ?>
                <div class="pagination">
                    <?php if ($page > 1): ?>
                        <a href="?page=<?= $page - 1 ?>" class="page-btn">&laquo; Prev</a>
                    <?php endif; ?>

                    <?php for ($p = 1; $p <= $total_pages; $p++): ?>
                        <a href="?page=<?= $p ?>" class="page-btn <?= ($p == $page) ? 'active' : '' ?>"><?= $p ?></a>
                    <?php endfor; ?>

                    <?php if ($page < $total_pages): ?>
                        <a href="?page=<?= $page + 1 ?>" class="page-btn">Next &raquo;</a>
                    <?php endif; ?>
                </div>
            <?php endif; ?>
        <?php else: ?>
            <p>You have not placed any orders yet.</p>
        <?php endif; ?>
    </div>

    <?php include_once('include/footer.php'); ?>
</body>

</html>