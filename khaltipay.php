<?php
session_start();
include_once('include/connect.php');

// 1) Check pending order
if (!isset($_SESSION['pending_order'])) {
    die("No pending order found.");
}

$order = $_SESSION['pending_order'];

// 2) Extract order details safely
$customer_id = isset($order['user_id']) ? (int) $order['user_id'] : 0;
if ($customer_id <= 0)
    die("Invalid user ID in pending order.");

$payment_method = $order['payment_method']; // should be "khalti"
$order_date = $order['order_date'] ?? date('Y-m-d H:i:s');
$grand_total = (float) ($order['grand_total'] ?? 0);
$cart = $order['cart'] ?? [];
$shipping_address = $order['shipping_address'] ?? '';

if (empty($cart))
    die("Cart is empty.");

// 3) Verify stock availability before payment
foreach ($cart as $pid => $item) {
    $pid = (int) $pid;
    $stmt = $conn->prepare("SELECT available_quantity FROM products WHERE p_id = ?");
    $stmt->bind_param("i", $pid);
    $stmt->execute();
    $res = $stmt->get_result();
    $product = $res->fetch_assoc();
    $stmt->close();

    if (!$product || $product['available_quantity'] < $item['quantity']) {
        die("Product ID $pid is out of stock or insufficient quantity.");
    }
}

// 4) Insert order into DB
$stmt = $conn->prepare("
    INSERT INTO orders 
    (U_id, Amount, payment_status, Payment_Method, Shipping_Address, Order_date, order_status)
    VALUES (?, ?, 'Pending', ?, ?, ?, 'Pending')
");
$stmt->bind_param("idsss", $customer_id, $grand_total, $payment_method, $shipping_address, $order_date);
$stmt->execute();
$order_id = $stmt->insert_id;
$stmt->close();

// 5) Insert order items
foreach ($cart as $pid => $item) {
    $pid = (int) $pid;
    $qty = (int) $item['quantity'];

    $stmt = $conn->prepare("
        INSERT INTO orders_items (o_id, p_id, product_quantity)
        VALUES (?, ?, ?)
    ");
    $stmt->bind_param("iii", $order_id, $pid, $qty);
    $stmt->execute();
    $stmt->close();
}

// 6) Initiate Khalti payment
$amount = (int) round($grand_total * 100); // amount in paisa
$paymentName = "Order from PLANTNERY";

$curl = curl_init();
curl_setopt_array($curl, [
    CURLOPT_URL => 'https://dev.khalti.com/api/v2/epayment/initiate/',
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_POST => true,
    CURLOPT_POSTFIELDS => json_encode([
        "return_url" => "http://localhost/plantnery_/paymentresponse.php",
        "website_url" => "http://localhost/plantnery_/",
        "amount" => $amount,
        "purchase_order_id" => $order_id,
        "purchase_order_name" => $paymentName,
        "customer_info" => [
            "name" => $order['customer_name'] ?? "Customer",
            "email" => $order['email'] ?? "test@test.com",
            "phone" => $order['phone'] ?? "9800000000"
        ]
    ]),
    CURLOPT_HTTPHEADER => [
        'Authorization: Key live_secret_key_68791341fdd94846a146f0457ff7b455',
        'Content-Type: application/json',
    ],
]);

$response = curl_exec($curl);
if (curl_errno($curl))
    die('Curl error: ' . curl_error($curl));
curl_close($curl);

$responseArray = json_decode($response, true);

// 7) Store Khalti pidx in DB
if (isset($responseArray['pidx'])) {
    $pidx = $responseArray['pidx'];
    $update = $conn->prepare("UPDATE orders SET khalti_pidx = ? WHERE o_id = ?");
    $update->bind_param("si", $pidx, $order_id);
    $update->execute();
    $update->close();
}

// 8) Store minimal session info
$_SESSION['order_id'] = $order_id;
$_SESSION['payment_id'] = $order_id;

// 9) Clear pending_order and redirect to Khalti
unset($_SESSION['pending_order']);

if (isset($responseArray['payment_url'])) {
    header('Location: ' . $responseArray['payment_url']);
    exit;
} else {
    die('Khalti payment initiation failed: ' . $response);
}
?>