<?php
include_once('include/pre_loader.php');
session_start();
require_once 'include/connect.php';

// Get order ID from GET
$oid = isset($_GET['order_id']) ? (int) $_GET['order_id'] : 0;
if ($oid <= 0) {
    http_response_code(400);
    echo "Invalid order id.";
    exit;
}

// Fetch order
$order_stmt = $conn->prepare("SELECT * FROM orders WHERE o_id = ?");
$order_stmt->bind_param("i", $oid);
$order_stmt->execute();
$order_res = $order_stmt->get_result();
$order = $order_res->fetch_assoc();
$order_stmt->close();

if (!$order) {
    echo "Order not found.";
    exit;
}

// Fix column names
$payment_method = strtolower($order['Payment_Method'] ?? '');
$status = strtolower($order['payment_status'] ?? '');
$shipping_address = $order['Shipping_Address'] ?? '';

// ---- PAYMENT SUCCESS HANDLING FOR KHALTI ----
if ($payment_method === 'khalti' && $status !== 'paid' && isset($_GET['q']) && $_GET['q'] === 'su') {
    // Get shipping address from session if available
    $shipping_address_from_session = $_SESSION['shipping_address'] ?? '';

    // Update order: mark as paid and save shipping address if not already set
    $update_stmt = $conn->prepare("
        UPDATE orders 
        SET payment_status = 'Paid',
            Shipping_Address = CASE WHEN Shipping_Address IS NULL OR Shipping_Address = '' THEN ? ELSE Shipping_Address END
        WHERE o_id = ?
    ");
    $update_stmt->bind_param("si", $shipping_address_from_session, $oid);
    $update_stmt->execute();
    $update_stmt->close();

    // Update PHP variables for display
    $status = 'paid';
    if (empty($shipping_address)) {
        $shipping_address = $shipping_address_from_session;
    }
}

// ---- CLEAR CART IF PAID OR COD ----
if ($status === 'paid' || $payment_method === 'cod') {
    unset($_SESSION['cart']);
    if (isset($_SESSION['U_id'])) {
        $user_id = $_SESSION['U_id'];
        $conn->query("DELETE FROM cart WHERE U_id = $user_id");
    }
}

// ---- SUCCESS MESSAGES ----
if ($payment_method === 'cod') {
    $heading = "Order Successful";
    $sub_message = "Your order was successfully placed. Please pay on delivery.";
} elseif ($payment_method === 'khalti') {
    $heading = "Payment Successful";
    $sub_message = "Your Khalti payment was successful. Thank you for your order.";
} else {
    $heading = "Order Status";
    $sub_message = "Your order has been processed.";
}

// ---- FETCH ORDER ITEMS ----
$item_stmt = $conn->prepare("
    SELECT oi.*, p.name, p.price 
    FROM orders_items oi
    JOIN products p ON p.p_id = oi.p_id
    WHERE oi.o_id = ?
");
$item_stmt->bind_param("i", $oid);
$item_stmt->execute();
$item_res = $item_stmt->get_result();

$order_items = [];
$subtotal = 0;
while ($row = $item_res->fetch_assoc()) {
    $line_total = ($row['price'] ?? 0) * $row['product_quantity'];
    $subtotal += $line_total;
    $row['line_total'] = $line_total;
    $order_items[] = $row;
}
$item_stmt->close();

$grand_total = (float) ($order['Amount'] ?? 0);
$shipping = max(0, $grand_total - $subtotal);

// Correct order_date
$order_date = $order['Order_date'] ?? date('Y-m-d H:i:s');
?>
<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <title><?= htmlspecialchars($heading) ?></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .container {
            width: 100%;
            max-width: 800px;
            margin: auto;
            background: white;
            padding: 40px;
            margin-top: 50px;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
            box-sizing: border-box;
        }

        h1 {
            color: green;
            margin-top: 20px;
            margin-bottom: 15px;
            text-align: center;
        }

        .center p {
            margin-top: 16px;
            margin-bottom: 10px;
            text-align: center;
        }

        .success-icon {
            font-size: 48px;
            color: green;
            margin-bottom: 15px;
        }

        .order-summary,
        .order-details,
        .billing {
            margin-top: 30px;
            margin-bottom: 16px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th,
        td {
            border: 1px solid #ddd;
            padding: 12px;
        }

        th {
            background: #f3f1f1ff;
            text-align: left;
        }

        .btn {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 24px;
            background: green;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: #055e00;
        }

        .center {
            text-align: center;
        }
    </style>
</head>

<body>
    <div class="container">
        <div class="center">
            <i class="fas fa-check-circle success-icon"></i>
            <h1><?= htmlspecialchars($heading) ?></h1>
            <p><?= htmlspecialchars($sub_message) ?></p>
        </div>

        <div class="order-summary">
            <h2>Order Summary</h2>
            <p><strong>Order ID:</strong> <?= htmlspecialchars($order['o_id']) ?></p>
            <?php date_default_timezone_set('Asia/Kathmandu'); ?>
            <p><strong>Date:</strong> <?= date("F d, Y H:i", strtotime($order_date)) ?></p>
            <p><strong>Total:</strong> Rs. <?= number_format($grand_total, 2) ?></p>
            <p><strong>Payment Method:</strong> <?= htmlspecialchars(ucfirst($payment_method)) ?></p>
            <p><strong>Status:</strong> <?= htmlspecialchars(ucfirst($status)) ?></p>
        </div>

        <div class="order-details">
            <h2>Order Details</h2>
            <table>
                <tr>
                    <th>Product</th>
                    <th>Qty</th>
                    <th>Total</th>
                </tr>
                <?php foreach ($order_items as $item): ?>
                    <tr>
                        <td><?= htmlspecialchars($item['name']) ?></td>
                        <td><?= (int) $item['product_quantity'] ?></td>
                        <td>Rs. <?= number_format($item['line_total'], 2) ?></td>
                    </tr>
                <?php endforeach; ?>
                <tr>
                    <td colspan="2"><strong>Subtotal</strong></td>
                    <td>Rs. <?= number_format($subtotal, 2) ?></td>
                </tr>
                <tr>
                    <td colspan="2"><strong>Shipping</strong></td>
                    <td>Rs. <?= number_format($shipping, 2) ?></td>
                </tr>
                <tr>
                    <td colspan="2"><strong>Grand Total</strong></td>
                    <td><strong>Rs. <?= number_format($grand_total, 2) ?></strong></td>
                </tr>
            </table>
        </div>

        <?php if (!empty($shipping_address)): ?>
            <div class="billing">
                <h2>Shipping Address</h2>
                <p><?= nl2br(htmlspecialchars($shipping_address)) ?></p>
            </div>
        <?php endif; ?>

        <div class="center">
            <a href="index.php" class="btn">Continue Shopping</a>
        </div>
    </div>
</body>

</html>