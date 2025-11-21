<?php
session_start();
include_once('include/connect.php');

if (!isset($_GET['pidx'])) {
    die('Payment ID (pidx) is missing.');
}

$pidx = $_GET['pidx'];

// 1) Verify payment with Khalti API
$curl = curl_init();
curl_setopt_array($curl, [
    CURLOPT_URL => 'https://dev.khalti.com/api/v2/epayment/lookup/',
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_POST => true,
    CURLOPT_POSTFIELDS => json_encode(['pidx' => $pidx]),
    CURLOPT_HTTPHEADER => [
        'Authorization: Key live_secret_key_68791341fdd94846a146f0457ff7b455',
        'Content-Type: application/json',
    ],
]);

$response = curl_exec($curl);
if (curl_errno($curl)) {
    die("cURL Error: " . curl_error($curl));
}
curl_close($curl);

$data = json_decode($response, true);

// 2) Check if payment was successful
if (!isset($data['status']) || $data['status'] !== 'Completed') {
    die("Payment verification failed.");
}

// 3) Find the order in DB using khalti_pidx
$stmt = $conn->prepare("SELECT o_id FROM orders WHERE khalti_pidx = ? LIMIT 1");
$stmt->bind_param("s", $pidx);
$stmt->execute();
$result = $stmt->get_result();
$order = $result->fetch_assoc();
$stmt->close();

if (!$order) {
    die("Order not found for this payment.");
}

$order_id = $order['o_id'];

// 4) Update order status to Paid
$update = $conn->prepare("UPDATE orders SET payment_status = 'Paid', Payment_Method = 'Khalti' WHERE o_id = ?");
$update->bind_param("i", $order_id);
$update->execute();
$update->close();

// 5) Reduce stock for each product in the order
$items_stmt = $conn->prepare("SELECT p_id, product_quantity FROM orders_items WHERE o_id = ?");
$items_stmt->bind_param("i", $order_id);
$items_stmt->execute();
$items_result = $items_stmt->get_result();
$order_items = $items_result->fetch_all(MYSQLI_ASSOC);
$items_stmt->close();

foreach ($order_items as $item) {
    $p_id = (int) $item['p_id'];
    $qty = (int) $item['product_quantity'];

    $update_stock = $conn->prepare("UPDATE products SET available_quantity = available_quantity - ? WHERE p_id = ? AND available_quantity >= ?");
    $update_stock->bind_param("iii", $qty, $p_id, $qty);
    $update_stock->execute();
    $update_stock->close();
}

// 6) Clear session cart and payment info
unset($_SESSION['cart']);
unset($_SESSION['order_id']);
unset($_SESSION['payment_id']);

// 7) Redirect to success page
header("Location: order_success.php?order_id=" . urlencode($order_id));
exit();
?>