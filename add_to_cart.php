<?php
session_start();
header('Content-Type: application/json');
include_once('include/connect.php'); // Connect to your database
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(['success' => false, 'message' => 'Invalid request method.']);
    exit;}
if (!isset($_POST['product_id']) || !isset($_POST['quantity'])) {
    echo json_encode(['success' => false, 'message' => 'Missing parameters.']);
    exit;}
$product_id = (int) $_POST['product_id'];
$quantity = (int) $_POST['quantity'];
if ($product_id <= 0 || $quantity <= 0) {
    echo json_encode(['success' => false, 'message' => 'Invalid product or quantity.']);
    exit;}
// Fetch product info including available_quantity
$sql = "SELECT name, available_quantity FROM products WHERE p_id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $product_id);
$stmt->execute();
$result = $stmt->get_result();
if (!$result || $result->num_rows === 0) {
    echo json_encode(['success' => false, 'message' => 'Product not found.']);
    exit;}
$product = $result->fetch_assoc();
$product_name = $product['name'];
$available = (int) $product['available_quantity'];
// Initialize session cart if not set
if (!isset($_SESSION['cart'])) {
    $_SESSION['cart'] = [];}
// Current quantity in cart
$current_qty = isset($_SESSION['cart'][$product_id]) ? $_SESSION['cart'][$product_id]['quantity'] : 0;
$new_qty = $current_qty + $quantity;
// Check if stock allows adding
if ($new_qty > $available) {
    $cart_count = array_sum(array_column($_SESSION['cart'], 'quantity'));
    echo json_encode([
        'success' => false,
        'message' => "Cannot add {$quantity} item(s). Only {$available} available in stock.",
        'cart_count' => $cart_count
    ]);
    exit;}

// Add or update session cart
$_SESSION['cart'][$product_id] = ['quantity' => $new_qty];

// If user is logged in, sync with database
if (isset($_SESSION['U_id'])) {
    $uid = $_SESSION['U_id'];

    // Check if product already in user's DB cart
    $check_stmt = $conn->prepare("SELECT quantity FROM cart WHERE U_id = ? AND p_id = ?");
    $check_stmt->bind_param("ii", $uid, $product_id);
    $check_stmt->execute();
    $check_result = $check_stmt->get_result();

    if ($check_result && $check_result->num_rows > 0) {
        // Product exists, update quantity but do not exceed available
        $update_stmt = $conn->prepare(
            "UPDATE cart SET quantity = LEAST(quantity + ?, ?) WHERE U_id = ? AND p_id = ?"
        );
        $update_stmt->bind_param("iiii", $quantity, $available, $uid, $product_id);
        $update_stmt->execute();
        $update_stmt->close();
    } else {
        // Insert new record
        $insert_stmt = $conn->prepare(
            "INSERT INTO cart (U_id, p_id, quantity) VALUES (?, ?, ?)"
        );
        $insert_stmt->bind_param("iii", $uid, $product_id, $quantity);
        $insert_stmt->execute();
        $insert_stmt->close();
    }
    $check_stmt->close();
}

// Count total items in session cart
$cart_count = 0;
foreach ($_SESSION['cart'] as $item) {
    $cart_count += $item['quantity'];
}

// Return success
echo json_encode([
    'success' => true,
    'message' => "'{$product_name}' added to cart!",
    'cart_count' => $cart_count
]);
?>