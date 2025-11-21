<?php
session_start();
include_once('include/connect.php');

// Initialize session cart
if (!isset($_SESSION['cart'])) {
    $_SESSION['cart'] = [];
}

// Sync from DB if logged in
if (isset($_SESSION['U_id'])) {
    $user_id = $_SESSION['U_id'];
    $_SESSION['cart'] = [];

    $res = mysqli_query($conn, "SELECT p_id, quantity FROM cart WHERE U_id = $user_id");
    while ($row = mysqli_fetch_assoc($res)) {
        $_SESSION['cart'][$row['p_id']] = ['quantity' => $row['quantity']];
    }
}

// Remove item
if (isset($_GET['remove'])) {
    $remove_id = intval($_GET['remove']);
    unset($_SESSION['cart'][$remove_id]);

    if (isset($_SESSION['U_id'])) {
        $user_id = $_SESSION['U_id'];
        mysqli_query($conn, "DELETE FROM cart WHERE U_id = $user_id AND p_id = $remove_id");
    }

    header("Location: cart.php");
    exit;
}

// Update quantities
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['quantities'])) {
    foreach ($_POST['quantities'] as $p_id => $qty) {
        $p_id = intval($p_id);
        $qty = intval($qty);
        if ($qty <= 0)
            $qty = 1;

        // Check available quantity
        $res = mysqli_query($conn, "SELECT available_quantity FROM products WHERE p_id = $p_id");
        $row = mysqli_fetch_assoc($res);
        $availableQty = (int) $row['available_quantity'];
        if ($qty > $availableQty)
            $qty = $availableQty;

        $_SESSION['cart'][$p_id]['quantity'] = $qty;

        if (isset($_SESSION['U_id'])) {
            $user_id = $_SESSION['U_id'];
            $stmt = $conn->prepare(
                "INSERT INTO cart (U_id, p_id, quantity) VALUES (?, ?, ?) 
                 ON DUPLICATE KEY UPDATE quantity = ?"
            );
            $stmt->bind_param("iiii", $user_id, $p_id, $qty, $qty);
            $stmt->execute();
        }
    }

    header("Location: cart.php");
    exit;
}

$cart_items = $_SESSION['cart'];

include_once('include/header.php');
include_once('include/pre_loader.php');

if (empty($cart_items)) {
    echo "<div class='empty'>
        <h3>Your cart is empty 🛒</h3>
        <a href='index.php' class='start'>Start Shopping</a>
      </div>";
    include_once('include/footer.php');
    exit;
}

// Load product details
$ids_array = array_map('intval', array_keys($cart_items));
$ids = implode(",", $ids_array);
$sql = "SELECT * FROM products WHERE p_id IN ($ids)";
$result = mysqli_query($conn, $sql);

$products = [];
while ($row = mysqli_fetch_assoc($result)) {
    $products[$row['p_id']] = $row;
}
?>

<div class="container">
    <h2 class="shopping">🛒 Your Shopping Cart</h2>
    <form method="post" id="cart-form">
        <table class="table table-bordered align-middle text-center">
            <thead class="table-success">
                <tr>
                    <th>Image</th>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <?php
                $total = 0;
                $hasAvailable = false; // Flag for checkout button
                foreach ($cart_items as $p_id => $item):
                    if (!isset($products[$p_id]))
                        continue;
                    $product = $products[$p_id];

                    $availableQty = (int) $product['available_quantity'];
                    $qty = $item['quantity'];

                    if ($availableQty == 0)
                        $qty = 0;
                    elseif ($qty > $availableQty)
                        $qty = $availableQty;

                    $_SESSION['cart'][$p_id]['quantity'] = $qty;

                    $subtotal = $qty * $product['price'];
                    if ($availableQty > 0)
                        $total += $subtotal;

                    if ($availableQty > 0)
                        $hasAvailable = true;
                    ?>
                    <tr data-id="<?= $p_id ?>" data-price="<?= $product['price'] ?>">
                        <td>
                            <img src="<?= htmlspecialchars($product['image']) ?>" width="80" alt="Product-img"
                                onerror="this.onerror=null; this.src='/PLANTNERY/img/products/default.jpg';">
                            <?php if ($availableQty == 0): ?>
                                <div style="font-size:12px; color:red; margin-top:3px;">
                                    Out of Stock
                                </div>
                            <?php elseif ($availableQty < 5): ?>
                                <div style="font-size:12px; color:orange; margin-top:3px;">
                                    Only <?= $availableQty ?> left
                                </div>
                            <?php endif; ?>
                        </td>

                        <td><?= htmlspecialchars($product['name']) ?></td>
                        <td>Rs.<span class="price"><?= number_format($product['price'], 2) ?></span></td>
                        <td>
                            <input type="number" name="quantities[<?= $p_id ?>]" value="<?= $qty ?>" min="1"
                                max="<?= $availableQty ?>" class="form-control quantity-input mx-auto text-center"
                                style="max-width: 60px;" <?= $availableQty == 0 ? 'disabled' : '' ?>>
                        </td>
                        <td>Rs.<span class="subtotal"><?= number_format($subtotal, 2) ?></span></td>
                        <td>
                            <a href="cart.php?remove=<?= $p_id ?>" class="btn btn-danger btn-sm"
                                onclick="return confirm('Are you sure you want to remove this product from your cart?');"
                                <?= $availableQty == 0 ? 'disabled style="cursor:not-allowed;"' : '' ?>>Remove</a>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>

        <div class="cart-actions">
            <div class="top-actions d-flex justify-content-end">
                <div class="total-box text-end">
                    <h4>Grand Total: Rs.<span id="total"><?= number_format($total, 2) ?></span></h4>
                    <button type="submit" class="schange">Save Changes</button>
                </div>
            </div>

            <div class="bottom-actions d-flex justify-content-between mt-3">
                <a href="index.php" class="cshop">Continue Shopping</a>
                <a href="checkout.php" class="ptcheck <?= $hasAvailable ? '' : 'disabled' ?>" <?= $hasAvailable ? '' : 'onclick="return false;" style="cursor:not-allowed; opacity:0.6;"' ?>>
                    Proceed to Checkout
                </a>
            </div>
        </div>
    </form>
</div>

<!-- Collaborative filtering Recommendations Section -->
<div class="recommendations-section mt-5">
    <div class="container">
        <?php
        $cart_products = array_keys($cart_items);
        $recommendations = [];

        if (!empty($cart_products)) {
            $cart_ids = implode(',', array_map('intval', $cart_products));

            $sql = "SELECT p.*, COUNT(*) AS freq 
                    FROM order_items oi1
                    JOIN order_items oi2 ON oi1.order_id = oi2.order_id
                    JOIN products p ON oi2.p_id = p.p_id
                    WHERE oi1.p_id IN ($cart_ids) AND oi2.p_id NOT IN ($cart_ids)
                    GROUP BY p.p_id
                    ORDER BY freq DESC
                    LIMIT 4";

            $result = mysqli_query($conn, $sql);
            if ($result) {
                while ($row = mysqli_fetch_assoc($result)) {
                    $recommendations[] = $row;
                }
            }
        }

        // Ensure $recommendations is defined
        if (!isset($recommendations))
            $recommendations = [];

        // Fallback random products if less than 4
        if (count($recommendations) < 4) {
            $cart_products = $cart_products ?? [];
            $exclude = !empty($cart_products) ? 'WHERE p_id NOT IN (' . implode(',', array_map('intval', $cart_products)) . ')' : '';
            $limit = 4 - count($recommendations);

            $sql = "SELECT * FROM products $exclude ORDER BY RAND() LIMIT $limit";
            $result = mysqli_query($conn, $sql);
            if ($result) {
                while ($row = mysqli_fetch_assoc($result)) {
                    $recommendations[] = $row;
                }
            }
        }
        ?>

        <?php if (!empty($recommendations)): ?>
            <section class="section-title">
                <h3>🌿 Recommended for You</h3>
                <div class="underline"></div>
            </section>

            <div class="product-gridss">
                <?php foreach ($recommendations as $product):
                    $productId = (int) $product['p_id'];
                    $availableQty = (int) $product['available_quantity'];
                    ?>
                    <div class="product-cardss">
                        <div class="product-images" style="position: relative;">
                            <img src="<?= htmlspecialchars($product['image']) ?>" class="main_img" alt="
                <?= htmlspecialchars($product['name']) ?>"
                                onerror="this.onerror=null; this.src='/PLANTNERY/img/products/default.jpg';">

                            <!-- Stock Badges -->
                            <?php if ($availableQty == 0): ?>
                                <span class="badge out-of-stock">Out of Stock</span>
                            <?php elseif ($availableQty < 5): ?>
                                <span class="badge limited"><?= $availableQty ?> items left</span>
                            <?php endif; ?>
                        </div>

                        <h4>
                            <?= htmlspecialchars($product['name']) ?>
                        </h4>
                        <p class="price">Rs. <?= number_format($product['price'], 2) ?>
                        </p>

                        <div class="product-buttons">
                            <?php if ($availableQty > 0): ?>
                                <button onclick="addToCart(<?= $productId ?>)" class="product-link-button">Add to
                                    Cart</button>
                            <?php else: ?>
                                <button class="product-link-buttons" disabled style="background-color: #999; cursor:
                    not-allowed; opacity: 0.6;">Out of Stock</button>
                            <?php endif; ?>
                            <a href="single_product.php?id=<?= $productId ?>" class="product-link-button">View Product</a>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>


        <!-- Toast -->
        <div id="custom-toast" class="custom-toast"
            style="display:none; position: fixed; top: 80px; right: 20px; background-color: #28a745; color: white; padding: 12px 20px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.3); z-index: 9999;">
            <span id="custom-toast-msg">Added to cart!</span>
        </div>

        <style>
            .product-gridss {
                display: grid;
                gap: 2rem;
                padding: 2rem 2vw;
                grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
                justify-items: center;
            }

            .product-cardss {
                text-align: center;
                border-radius: 12px;
                padding: 1rem;
                max-width: 600px;
                transition: transform 0.3s ease;
            }

            .product-cardss:hover {
                transform: scale(1.05);
            }

            .badge {
                position: absolute;
                top: 12px;
                left: 12px;
                font-size: 13px;
                font-weight: bold;
                padding: 6px 12px;
                border-radius: 20px;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.3);
            }

            .badge.limited {
                background: linear-gradient(135deg, #44df4cff, #0e7913ff);
                color: #fff;
            }

            .badge.out-of-stock {
                background: linear-gradient(135deg, #ff4d4d, #cc0000);
                color: #fff;
            }
        </style>

        <script>
            function addToCart(productId) {
                fetch('add_to_cart.php', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: 'product_id=' + productId + '&quantity=1'
                })
                    .then(response => response.json())
                    .then(data => {
                        if (data.success) {
                            showToast(data.message);
                            // Update cart count if element exists
                            if (document.querySelector('.cart-count')) {
                                document.querySelector('.cart-count').textContent = data.cart_count;
                            }
                            // Reload page after 0.1 seconds to show updated cart
                            setTimeout(() => location.reload(), 100);
                        } else {
                            showToast(data.message, 'error');
                        }
                    })
                    .catch(error => {
                        showToast('Error adding to cart', 'error');
                    });
            }

            function showToast(message, type = 'success') {
                const toast = document.getElementById('custom-toast');
                const toastMsg = document.getElementById('custom-toast-msg');

                toastMsg.textContent = message;
                toast.style.backgroundColor = type === 'error' ? '#dc3545' : '#28a745';
                toast.style.display = 'block';

                setTimeout(() => {
                    toast.style.display = 'none';
                }, 3000);
            }
        </script>

        <?php include_once('include/footer.php'); ?>