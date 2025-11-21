<?php
session_start();
include_once('include/header.php');
include_once('include/connect.php');
include_once('include/pre_loader.php');

// Get product ID from URL
$product_id = isset($_GET['id']) ? (int) $_GET['id'] : 0;

if ($product_id <= 0) {
    echo "<h2>Invalid Product ID.</h2>";
    include_once('include/footer.php');
    exit;
}

// Fetch product with category name
$query = "
    SELECT p.*, c.name AS category_name 
    FROM products p
    LEFT JOIN categories c ON p.category_id = c.id
    WHERE p.p_id = $product_id
";
$result = mysqli_query($conn, $query);

if (!$result || mysqli_num_rows($result) == 0) {
    echo "<h2>Product not found.</h2>";
    include_once('include/footer.php');
    exit;
}

$product = mysqli_fetch_assoc($result);
$availableQty = (int) $product['available_quantity'];
?>

<!-- Toastify CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css">

<!-- Product Detail Section -->
<div class="single-product-container"
    style="max-width: 900px; margin: 40px auto; display: flex; gap: 30px; flex-wrap: wrap;">
    <div class="single-product-image" style="flex: 1 1 40%;">
        <img src="<?php echo htmlspecialchars($product['image']); ?>"
            alt="<?php echo htmlspecialchars($product['name']); ?>" style="width: 100%; border-radius: 8px;"
            onerror="this.onerror=null; this.src='/PLANTNERY/img/products/default.jpg';">
    </div>
    <div class="single-product-info" style="flex: 1 1 50%;">
        <h2><?php echo htmlspecialchars($product['name']); ?></h2>
        <p><strong>Category:</strong> <?php echo htmlspecialchars($product['category_name']); ?></p>
        <h3 style="color: green;">Rs. <?php echo number_format($product['price'], 2); ?></h3>
        <p><?php echo nl2br(htmlspecialchars($product['description'])); ?></p>

        <p><strong>Available Stock:</strong> <?php echo $availableQty; ?></p>

        <?php if ($availableQty > 0): ?>
            <div class="quantity-cart" style="margin-top: 20px;">
                <input type="number" id="quantity" value="1" min="1" max="<?php echo $availableQty; ?>"
                    style="width: 60px; padding: 5px;" oninput="checkQuantity(this, <?php echo $availableQty; ?>)">
                <button class="add-to-cart-btn" onclick="addToCart(<?php echo $product_id; ?>)"
                    style="padding: 6px 10px; margin-left: 10px; background-color: #28a745; color: white; border: none; border-radius: 12px; cursor: pointer;">
                    Add to Cart
                </button>
            </div>
        <?php else: ?>
            <p style="color: red; font-weight: bold;">Out of Stock</p>
        <?php endif; ?>
    </div>
</div>

<!-- Care Instructions -->
<div class="care-instructions"
    style="max-width: 900px; margin: 0 auto 40px auto; padding: 15px; border-top: 1px solid #ccc;">
    <h3>Care Instructions</h3>
    <hr>
    <p><?php echo nl2br(htmlspecialchars($product['care_instructions'])); ?></p>
</div>

<!-- Toastify JS -->
<script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>

<script>
    // Ensure quantity stays between 1 and availableQty
    function checkQuantity(input, availableQty) {
        if (input.value < 1) input.value = 1;
        if (input.value > availableQty) input.value = availableQty;
    }

    function addToCart(productId) {
        let input = document.getElementById('quantity');
        let quantity = parseInt(input.value) || 1;
        let maxQty = parseInt(input.max) || 1;

        if (quantity > maxQty) quantity = maxQty;
        if (quantity < 1) quantity = 1;

        fetch('add_to_cart.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: `product_id=${productId}&quantity=${quantity}`
        })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    updateCartBadge(data.cart_count);
                    Toastify({
                        text: data.message,
                        duration: 3000,
                        gravity: "top",
                        position: "right",
                        backgroundColor: "#28a745",
                        stopOnFocus: true,
                    }).showToast();
                } else {
                    Toastify({
                        text: "Error: " + data.message,
                        duration: 3000,
                        gravity: "top",
                        position: "right",
                        backgroundColor: "#dc3545",
                        stopOnFocus: true,
                    }).showToast();
                }
            })
            .catch(() => {
                Toastify({
                    text: "Network error. Please try again.",
                    duration: 3000,
                    gravity: "top",
                    position: "right",
                    backgroundColor: "#ffc107",
                    stopOnFocus: true,
                }).showToast();
            });
    }

    function updateCartBadge(count) {
        const cartCount = document.getElementById('cart-count');
        if (cartCount) cartCount.textContent = count;
    }
</script>


<?php include_once('include/footer.php'); ?>