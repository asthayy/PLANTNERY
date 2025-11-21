<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

include_once('include/connect.php');

if (!isset($_SESSION['U_id'])) {
    header("Location: login.php");
    exit;
}

$user_id = (int) $_SESSION['U_id'];
$cart = $_SESSION['cart'] ?? [];

if (empty($cart)) {
    die("Your cart is empty.");
}

// Safe form data
$city = $_POST['City'] ?? '';
$address = $_POST['address'] ?? '';
$payment_method = $_POST['payment_method'] ?? 'COD';
$delivery_location = $_POST['delivery_location'] ?? '';

// Nepal timezone
$nepalTimezone = new DateTimeZone("Asia/Kathmandu");
$orderDateTime = new DateTime("now", $nepalTimezone);
$order_date = $orderDateTime->format('Y-m-d H:i:s');

// Recalculate total and adjust quantities if stock is low
$total_amount = 0;
$final_cart = []; // filtered cart

foreach ($cart as $pid => $item) {
    $pid = (int) $pid;
    $qty = (int) $item['quantity'];

    $stmt = $conn->prepare("SELECT price, available_quantity FROM products WHERE p_id = ?");
    if (!$stmt)
        die("Prepare failed (products): " . $conn->error);

    $stmt->bind_param("i", $pid);
    $stmt->execute();
    $res = $stmt->get_result();
    $product = $res->fetch_assoc();
    $stmt->close();

    if (!$product)
        continue; // skip if product not found

    $available = (int) $product['available_quantity'];
    if ($available <= 0)
        continue; // skip out-of-stock

    $qty = min($qty, $available); // adjust to available stock
    $total_amount += $product['price'] * $qty;

    $final_cart[$pid] = [
        'quantity' => $qty,
        'price' => $product['price']
    ];
}

if (empty($final_cart)) {
    die("All products in your cart are out of stock.");
}

// Delivery charge
$delivery_charge = 0;
if ($delivery_location === 'inside_valley')
    $delivery_charge = 100;
elseif ($delivery_location === 'outside_valley')
    $delivery_charge = 200;

$grand_total = $total_amount + $delivery_charge;
$shipping_address = $address . ', ' . $city;

// === COD: Insert order immediately ===
if ($payment_method === 'COD') {
    $stmt = $conn->prepare("INSERT INTO orders 
        (U_id, Amount, payment_status, Payment_Method, Shipping_Address, Order_date, order_status) 
        VALUES (?, ?, 'Pending', ?, ?, ?, 'Pending')");
    if (!$stmt)
        die("Prepare failed (orders): " . $conn->error);

    $stmt->bind_param("idsss", $user_id, $grand_total, $payment_method, $shipping_address, $order_date);
    if (!$stmt->execute())
        die("Execute failed (orders): " . $stmt->error);

    $order_id = $stmt->insert_id;
    $stmt->close();

    // Insert order items and reduce stock
    foreach ($final_cart as $pid => $item) {
        $qty = $item['quantity'];

        $stmt = $conn->prepare("INSERT INTO orders_items (o_id, p_id, product_quantity) VALUES (?, ?, ?)");
        if (!$stmt)
            die("Prepare failed (orders_items): " . $conn->error);
        $stmt->bind_param("iii", $order_id, $pid, $qty);
        if (!$stmt->execute())
            die("Execute failed (orders_items): " . $stmt->error);
        $stmt->close();

        // Reduce product stock
        $stmt = $conn->prepare("UPDATE products SET available_quantity = available_quantity - ? WHERE p_id = ?");
        $stmt->bind_param("ii", $qty, $pid);
        $stmt->execute();
        $stmt->close();
    }

    // Clear cart
    unset($_SESSION['cart']);
    $conn->query("DELETE FROM cart WHERE U_id = $user_id");

    // Redirect to success page
    header("Location: order_success.php?order_id=$order_id");
    exit;
}

// === Khalti: Store pending order in session (insert after successful payment) ===
if ($payment_method === 'khalti') {
    $_SESSION['pending_order'] = [
        'user_id' => $user_id,
        'payment_method' => $payment_method,
        'delivery_location' => $delivery_location,
        'order_date' => $order_date,
        'cart' => $final_cart,
        'grand_total' => $grand_total,
        'shipping_address' => $shipping_address
    ];

    header("Location: khaltipay.php?amt=$grand_total");
    exit;
}

echo "Unsupported payment method.";
?>