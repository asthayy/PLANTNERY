<?php
include_once('include/header.php');
include_once('include/connect.php');
include_once('include/pre_loader.php');

$category_id = isset($_GET['id']) ? intval($_GET['id']) : 1;

// Fetch category name
$category_result = mysqli_query($conn, "SELECT name FROM categories WHERE id = $category_id");
$category = mysqli_fetch_assoc($category_result);

// If category not found
if (!$category) {
    echo "<h2>Category not found.</h2>";
    include_once('include/footer.php');
    exit;
}

// Fetch products
$query = "
    SELECT p.*, c.name AS collection_name
    FROM products p
    LEFT JOIN collections c ON p.collection_id = c.id
    WHERE p.category_id = $category_id
";
$result = mysqli_query($conn, $query);
?>

<section class="section-title">
    <h2><?php echo htmlspecialchars($category['name']); ?></h2>
    <div class="underline"></div>
</section>

<div class="product-grids">
    <?php while ($row = mysqli_fetch_assoc($result)) {
        $productId = (int) $row['p_id'];
        $availableQty = (int) $row['available_quantity'];
        $price = (float) $row['price'];
        $hoverImage = !empty($row['hover_image']) ? $row['hover_image'] : $row['image'];
        ?>
        <div class="product-cards">
            <div class="product-images" style="position: relative;">
                <img src="<?php echo htmlspecialchars($row['image']); ?>" class="main_img"
                    onmouseover="this.src='<?php echo htmlspecialchars($hoverImage); ?>'"
                    onmouseout="this.src='<?php echo htmlspecialchars($row['image']); ?>'"
                    alt="<?php echo htmlspecialchars($row['name']); ?>">

                <!-- Badge logic -->
                <?php if ($availableQty == 0): ?>
                    <span class="badge out-of-stock">Out of Stock</span>
                <?php elseif ($availableQty < 5): ?>
                    <span class="badge limited"><?php echo $availableQty; ?> items left</span>
                <?php endif; ?>
            </div>

            <?php if ($category['name'] === 'Indoor Plants' && !empty($row['collection_name'])): ?>
                <p class="collection-tag">
                    <?php echo htmlspecialchars($row['collection_name']); ?>
                </p>
            <?php endif; ?>

            <h4><?php echo htmlspecialchars($row['name']); ?></h4>
            <p class="price">Rs. <?php echo number_format($price, 2); ?></p>

            <div class="product-buttons">
                <?php if ($availableQty > 0): ?>
                    <button onclick="addToCart(<?php echo $productId; ?>)" class="product-link-button">Add to Cart</button>
                <?php else: ?>
                    <button class="product-link-buttons" disabled style="background-color: #999; cursor: not-allowed;">Out of
                        Stock</button>
                <?php endif; ?>

                <a href="single_product.php?id=<?php echo $productId; ?>" class="product-link-button">View Product</a>
            </div>
        </div>
    <?php } ?>
</div>

<!-- Toast Notification -->
<div id="custom-toast" class="custom-toast"
    style="display:none; position: fixed; top: 80px; right: 20px; background-color: #28a745; color: white; padding: 12px 20px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.3); z-index: 9999;">
    <span id="custom-toast-msg">Added to cart!</span>
</div>

<style>
    .badge {
        position: absolute;
        top: 12px;
        left: 12px;
        font-size: 13px;
        font-weight: bold;
        padding: 6px 12px;
        border-radius: 20px;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.3);
        text-transform: none;
        /* prevent uppercase */
    }

    .badge.limited {
        background: linear-gradient(135deg, #44df4c, #0e7913);
        color: #fff;
    }

    .badge.out-of-stock {
        background: linear-gradient(135deg, #ff4d4d, #cc0000);
        color: #fff;
        text-transform: uppercase;
        /* keep only out of stock uppercase */
    }

    .product-cards {
        border-radius: 12px;
        padding: 15px;
        text-align: center;
        transition: transform 0.2s ease;
    }

    .product-cards:hover {
        transform: translateY(-5px);
    }

    .product-images img {
        border-radius: 12px;
        width: 100%;
        height: auto;
        object-fit: cover;
    }

    .price {
        font-size: 18px;
        color: #188e1e;
        margin: 10px 0;
    }
</style>

<script>
    function addToCart(productId, quantity = 1) {
        fetch('add_to_cart.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: `product_id=${productId}&quantity=${quantity}`
        })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    updateCartBadge(data.cart_count);
                    showToast(data.message);
                } else {
                    showToast("Error: " + data.message);
                }
            })
            .catch(() => showToast('Network error, please try again.'));
    }

    function updateCartBadge(count) {
        const cartCount = document.getElementById('cart-count');
        if (cartCount) {
            cartCount.textContent = count;
        }
    }

    function showToast(message) {
        const toast = document.getElementById('custom-toast');
        const msg = document.getElementById('custom-toast-msg');
        msg.textContent = message;
        toast.style.display = 'block';
        toast.style.opacity = '1';

        setTimeout(() => {
            toast.style.transition = 'opacity 0.5s ease';
            toast.style.opacity = '0';
            setTimeout(() => {
                toast.style.display = 'none';
            }, 500);
        }, 2500);
    }
</script>

<?php include_once('include/footer.php'); ?>