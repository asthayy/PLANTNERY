<?php
session_start();
include_once('include/connect.php');

// Check if user is logged in
if (!isset($_SESSION['U_id'])) {
    header("Location: login.php");
    exit;
}

$uid = $_SESSION['U_id'];

// Get order ID from URL
if (!isset($_GET['oid']) || !is_numeric($_GET['oid'])) {
    die("Invalid order ID.");
}
$oid = (int) $_GET['oid'];

// Fetch order for this user and order ID
$order_sql = "SELECT * FROM orders WHERE o_id = ? AND U_id = ?";
$stmt = $conn->prepare($order_sql);
$stmt->bind_param("ii", $oid, $uid);
$stmt->execute();
$order_result = $stmt->get_result();

if ($order_result->num_rows === 0) {
    die("Order not found.");
}

$order = $order_result->fetch_assoc();

// Convert order date into Nepal time
$orderDateTime = new DateTime($order['Order_date'], new DateTimeZone('UTC'));
$orderDateTime->setTimezone(new DateTimeZone('Asia/Kathmandu'));

include_once('include/header.php');
?>

<div class="container mt-5 mb-5">
    <h2 class="mb-4 text-success">🧾 Order Details</h2>

    <div class="card mb-4 shadow-sm">
        <div class="card-header bg-light">
            <strong>Order ID:</strong> <?= $order['o_id'] ?> |
            <strong>Date:</strong> <?= $orderDateTime->format("F d, Y H:i") ?> |

            <?php
            // Payment status badge
            $paymentStatus = strtolower($order['payment_status']);
            $paymentClass = match ($paymentStatus) {
                'pending' => 'bg-warning text-dark',
                'paid' => 'bg-success text-white',
                'failed' => 'bg-danger text-white',
                'cancelled' => 'bg-secondary text-white',
                default => 'bg-warning text-dark',
            };
            ?>
            <strong>Payment Status:</strong>
            <span class="badge <?= $paymentClass ?>"><?= htmlspecialchars($order['payment_status']) ?></span> |

            <?php
            // Order status badge
            $orderStatus = strtolower($order['order_status']);
            $orderClass = match ($orderStatus) {
                'processing' => 'bg-info text-white',
                'completed' => 'bg-success text-white',
                'cancelled' => 'bg-danger text-white',
                default => 'bg-secondary text-white',
            };
            ?>
            <strong>Order Status:</strong>
            <span class="badge <?= $orderClass ?>"><?= htmlspecialchars($order['order_status']) ?></span>
        </div>

        <div class="card-body">
            <p><strong>Payment:</strong> <?= htmlspecialchars($order['Payment_Method']) ?> -
                Rs.<?= number_format($order['Amount'], 2) ?></p>

            <h5 class="mt-4">Products</h5>
            <table class="table table-bordered table-sm text-center">
                <thead class="table-success">
                    <tr>
                        <th>Product</th>
                        <th>Qty</th>
                        <th>Price</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    <?php
                    $items_sql = "SELECT oi.product_quantity, p.name, p.price 
                                  FROM orders_items oi 
                                  JOIN products p ON oi.p_id = p.p_id 
                                  WHERE oi.o_id = ?";
                    $stmt_items = $conn->prepare($items_sql);
                    $stmt_items->bind_param("i", $oid);
                    $stmt_items->execute();
                    $items_result = $stmt_items->get_result();
                    $order_total = 0;

                    while ($item = $items_result->fetch_assoc()):
                        $subtotal = $item['product_quantity'] * $item['price'];
                        $order_total += $subtotal;
                        ?>
                        <tr>
                            <td><?= htmlspecialchars($item['name']) ?></td>
                            <td><?= (int) $item['product_quantity'] ?></td>
                            <td>Rs.<?= number_format($item['price'], 2) ?></td>
                            <td>Rs.<?= number_format($subtotal, 2) ?></td>
                        </tr>
                    <?php endwhile; ?>

                    <?php
                    $delivery_charge = 100;
                    $grand_total = $order_total + $delivery_charge;
                    ?>
                </tbody>
                <tfoot>
                    <tr class="table-light">
                        <th colspan="3" class="text-end">Delivery Charge:</th>
                        <th>Rs.<?= number_format($delivery_charge, 2) ?></th>
                    </tr>
                    <tr class="table-light">
                        <th colspan="3" class="text-end">Grand Total:</th>
                        <th>Rs.<?= number_format($grand_total, 2) ?></th>
                    </tr>
                </tfoot>
            </table>

            <a href="my_order.php" class="btn btn-success"
                style="padding: 5px 13px; width: 12%; font-size: 1rem; margin-right: 5px; margin-top:0px;">Back to
                Orders</a>

            <?php
            // Cancel button logic: hide if completed, cancelled, or paid Khalti/eSewa
            if (
                $order['order_status'] !== 'Completed' &&
                $order['order_status'] !== 'Cancelled' &&
                !(in_array($order['Payment_Method'], ['Khalti', 'eSewa']) && $order['payment_status'] === 'Paid')
            ):
                ?>
                <a href="cancel_order.php?cancel=<?= $order['o_id'] ?>" class="btn btn-danger"
                    style="padding: 5px 13px; width: 12%; font-size: 1rem;"
                    onclick="return confirm('Are you sure you want to cancel this order?');">
                    Cancel Order
                </a>
            <?php endif; ?>

        </div>
    </div>
</div>

<?php include_once('include/footer.php'); ?>