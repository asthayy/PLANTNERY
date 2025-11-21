<?php
include_once('include/connect.php');
session_start();

if (!isset($_SESSION['U_id'])) {
    $_SESSION['redirect_to'] = $_SERVER['REQUEST_URI'];
    header("Location: login.php");
    exit;
}

include_once('include/header.php');
include_once('include/pre_loader.php');

$cart_items = $_SESSION['cart'] ?? [];

if (empty($cart_items)) {
    echo "<div class='container'><h2>Your cart is empty 🛒</h2><a href='index.php' class='btn'>Start Shopping</a></div>";
    exit;
}

// Get product details for cart items
$ids = implode(",", array_map('intval', array_keys($cart_items)));
$sql = "SELECT * FROM products WHERE p_id IN ($ids)";
$result = mysqli_query($conn, $sql);

$products = [];
while ($row = mysqli_fetch_assoc($result)) {
    // Only include products with available stock
    if ((int) $row['available_quantity'] > 0) {
        $products[$row['p_id']] = $row;
    }
}

// Filter cart to remove out-of-stock items
$cart_items = array_intersect_key($cart_items, $products);

if (empty($cart_items)) {
    echo "<div class='container'><h2>All items in your cart are out of stock 🛒</h2><a href='index.php' class='btn'>Start Shopping</a></div>";
    exit;
}

// Get user info
$user_id = $_SESSION['U_id'];
$user_query = mysqli_query($conn, "SELECT * FROM customers WHERE U_id = $user_id");
$user = mysqli_fetch_assoc($user_query);

// Calculate grand total for available items
$grand_total = 0;
foreach ($cart_items as $p_id => $item) {
    $product = $products[$p_id];
    $qty = min($item['quantity'], (int) $product['available_quantity']);
    $cart_items[$p_id]['quantity'] = $qty; // adjust quantity if needed
    $grand_total += $qty * $product['price'];
}
?>

<body>
    <div class="check" style="padding: 20px;">
        <div class="checkout">
            <h2>Checkout</h2>
        </div>
        <form action="place_order.php" method="POST" class="checkout-form" id="checkoutForm"
            style="display: flex; gap: 30px;">
            <!-- Left Side -->
            <div class="left" style="flex: 1;">
                <div class="shipping">
                    <h3>Shipping Information</h3>
                </div>

                <label>Customer Name</label>
                <input type="text" name="name" value="<?= htmlspecialchars($user['Fullname'] ?? '') ?>" required>

                <label>Customer Email</label>
                <input type="text" name="Email" value="<?= htmlspecialchars($user['Email']) ?>" required>

                <label>Contact Number</label>
                <input type="text" name="phone" value="<?= htmlspecialchars($user['Phone'] ?? '') ?>" required>

                <label>City</label>
                <input type="text" name="City" placeholder="City" id="city"
                    value="<?= htmlspecialchars($user['City'] ?? '') ?>" required>

                <label>Full Address</label>
                <textarea name="address" id="address"
                    required><?= htmlspecialchars($user['Address'] ?? '') ?></textarea>

                <br>
                <label>Delivery Location</label>
                <div class="radio-group" id="delivery_location_group">
                    <label><input type="radio" name="delivery_location" value="inside_valley" required> Inside Valley
                    </label>
                    <label><input type="radio" name="delivery_location" value="outside_valley" required> Outside Valley
                    </label>
                </div>

                <br>
                <label>Payment Method</label>
                <div class="radio-group" id="payment_method_group">
                    <label><input type="radio" name="payment_method" value="COD" required> Cash on Delivery</label>
                    <label><input type="radio" name="payment_method" value="khalti" required> Khalti</label>
                </div>

                <div id="khalti_instructions"
                    style="display:none; margin-top: 10px; padding: 10px; border: 1px solid #ccc;">
                    <strong>Note:</strong> You will be redirected to Khalti for secure payment after placing the order.
                </div>
            </div>

            <!-- Right Side -->
            <div class="right" style="flex: 1; background: #f8f8f8; padding: 20px; border-radius: 10px;">
                <h3>Order Summary</h3>
                <table style="width:100%; border-collapse: collapse;">
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th style="text-align:right;">Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($cart_items as $p_id => $item):
                            $product = $products[$p_id];
                            $qty = $item['quantity'];
                            $subtotal = $qty * $product['price'];
                            ?>
                            <tr>
                                <td><?= htmlspecialchars($product['name']) ?> × <?= $qty ?></td>
                                <td style="text-align:right;">NPR <?= number_format($subtotal, 2) ?></td>
                            </tr>
                        <?php endforeach; ?>
                        <tr>
                            <td>Order Amount</td>
                            <td style="text-align:right;">NPR <?= number_format($grand_total, 2) ?></td>
                        </tr>
                        <tr class="delivery-charge" style="display:none;">
                            <td>Delivery Charge</td>
                            <td style="text-align:right;" id="delivery_charge_display">NPR 0.00</td>
                        </tr>
                        <tr style="font-weight: bold;">
                            <td>Total</td>
                            <td style="text-align:right; color:green;" id="total_amount">NPR
                                <?= number_format($grand_total, 2) ?>
                            </td>
                        </tr>
                    </tbody>
                </table>

                <br>
                <p><strong>Delivery Address</strong><br><span
                        id="preview_address"><?= htmlspecialchars($user['City'] ?? '') ?>,
                        <?= htmlspecialchars($user['Address'] ?? '') ?></span></p>
                <p><strong>Payment method</strong><br><span id="preview_payment_method">—</span></p>

                <div class="delivery">
                    <p>NORMAL DELIVERY WITHIN 2–4 DAYS</p>
                </div>

                <button type="submit"
                    style="width: 60%; margin-top: 20px; padding: 12px; background: green; color: white; font-size: 16px; border-radius: 25px; border: none;">PLACE
                    ORDER
                </button>
            </div>
        </form>
    </div>

    <?php include_once('include/footer.php'); ?>

    <script>
        const deliveryLocationRadios = document.getElementsByName('delivery_location');
        const deliveryChargeDisplay = document.getElementById('delivery_charge_display');
        const deliveryChargeLi = document.querySelector('.delivery-charge');
        const totalAmountElem = document.getElementById('total_amount');
        const paymentMethodRadios = document.getElementsByName('payment_method');
        const khaltiInstructions = document.getElementById('khalti_instructions');
        const previewPayment = document.getElementById('preview_payment_method');
        const previewAddress = document.getElementById('preview_address');

        const cityInput = document.getElementById('city');
        const addressInput = document.getElementById('address');

        let baseTotal = <?= $grand_total ?>;
        let deliveryCharge = 0;

        function updateDeliveryCharge() {
            let selectedValue = '';
            for (const radio of deliveryLocationRadios) {
                if (radio.checked) {
                    selectedValue = radio.value;
                    break;
                }
            }

            deliveryCharge = selectedValue === 'inside_valley' ? 100 : selectedValue === 'outside_valley' ? 200 : 0;

            if (deliveryCharge > 0) {
                deliveryChargeLi.style.display = 'table-row';
                deliveryChargeDisplay.textContent = 'NPR ' + deliveryCharge.toFixed(2);
            } else {
                deliveryChargeLi.style.display = 'none';
            }

            totalAmountElem.textContent = 'NPR ' + (baseTotal + deliveryCharge).toFixed(2);
        }

        function updatePreviewAddress() {
            const city = cityInput.value.trim();
            const address = addressInput.value.trim();
            previewAddress.textContent = city + (city && address ? ', ' : '') + address;
        }

        deliveryLocationRadios.forEach(r => r.addEventListener('change', updateDeliveryCharge));
        paymentMethodRadios.forEach(r => r.addEventListener('change', () => {
            if (r.checked) {
                if (r.value === 'COD') {
                    previewPayment.textContent = 'Cash On Delivery';
                    khaltiInstructions.style.display = 'none';
                } else if (r.value === 'khalti') {
                    previewPayment.textContent = 'Khalti';
                    khaltiInstructions.style.display = 'block';
                }
            }
        }));

        cityInput.addEventListener('input', updatePreviewAddress);
        addressInput.addEventListener('input', updatePreviewAddress);

        document.getElementById('checkoutForm').addEventListener('submit', function (e) {
            if (![...deliveryLocationRadios].some(r => r.checked)) {
                alert('Please select your delivery location.');
                e.preventDefault();
            }
            if (![...paymentMethodRadios].some(r => r.checked)) {
                alert('Please select your payment method.');
                e.preventDefault();
            }
        });
    </script>
</body>

</html>