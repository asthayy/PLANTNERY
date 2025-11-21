<?php
include_once('include/pre_loader.php');
include_once('include/header.php');
include_once('include/connect.php');

$query = isset($_GET['query']) ? trim($_GET['query']) : '';
$fromPage = isset($_GET['from_page']) ? trim($_GET['from_page']) : 'index.php';

if (empty($query)) {
    echo "<h2>No search query provided.</h2>";
    echo '<a href="' . htmlspecialchars($fromPage) . '" class="btn btn-primary">Continue Shopping</a>';
    include_once('include/footer.php');
    exit;
}

// Sanitize input
$searchTerm = strtolower(mysqli_real_escape_string($conn, $query));

// Fetch all products
$sql = "SELECT * FROM products";
$result = mysqli_query($conn, $sql);

if (!$result) {
    die("Database query failed: " . mysqli_error($conn));
}

// Linear search algo
$matchedProducts = [];
while ($row = mysqli_fetch_assoc($result)) {
    $name = strtolower($row['name']);
    $description = strtolower($row['description']);
    $care = strtolower($row['care_instructions']);

    if (
        strpos($name, $searchTerm) !== false ||
        strpos($description, $searchTerm) !== false ||
        strpos($care, $searchTerm) !== false
    ) {
        $matchedProducts[] = $row;
    }
}

// Get current session cart
$sessionCart = isset($_SESSION['cart']) ? $_SESSION['cart'] : [];
?>

<body>
    <div class="container mt-5">
        <div class="search-result text-center">
            <h2>Search Results for "<?php echo htmlspecialchars($searchTerm); ?>"</h2>
            <div class="row">
                <?php if (!empty($matchedProducts)): ?>
                    <?php foreach ($matchedProducts as $row):
                        $productId = (int) $row['p_id'];
                        $availableQty = (int) $row['available_quantity'];
                        $inCart = isset($sessionCart[$productId]) ? (int) $sessionCart[$productId]['quantity'] : 0;
                        $canAdd = $inCart < $availableQty;
                        ?>
                        <div class="col-md-3">
                            <div class="card mb-4 product-card">
                                <div class="product-image" style="position: relative;">
                                    <img src="<?php echo htmlspecialchars($row['image']); ?>" class="card-img-top"
                                        alt="<?php echo htmlspecialchars($row['name']); ?>">

                                    <!-- Stock Badge -->
                                    <?php if ($availableQty == 0): ?>
                                        <span class="badge out-of-stock">Out of Stock</span>
                                    <?php elseif ($availableQty < 5): ?>
                                        <span class="badge limited"><?php echo $availableQty; ?> items left</span>
                                    <?php endif; ?>
                                </div>

                                <div class="card-body">
                                    <h5 class="card-title"><?php echo htmlspecialchars($row['name']); ?></h5>
                                    <p class="card-text">Rs. <?php echo number_format($row['price'], 2); ?></p>

                                    <div class="product-buttons">
                                        <?php if ($availableQty > 0 && $canAdd): ?>
                                            <button onclick="addToCart(<?php echo $productId; ?>)" class="product-link-button">Add
                                                to Cart</button>
                                        <?php else: ?>
                                            <button class="product-link-button" disabled
                                                style="background-color: #999; cursor: not-allowed;">Out of
                                                Stock</button>
                                        <?php endif; ?>

                                        <a href="single_product.php?id=<?php echo $productId; ?>"
                                            class="product-link-button">View Product</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php else: ?>
                    <div class="col-12 text-center">
                        <h4>No product found.</h4>
                        <p>Thank you for using Plantnery. We will be in contact with more details shortly.</p>
                        <a href="<?php echo htmlspecialchars($fromPage); ?>" class="btn btn-primary">Continue Shopping</a>
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <!-- Rule based Recommendation Section -->
        <?php if (!empty($matchedProducts)):
            $displayedProductIds = array_column($matchedProducts, 'p_id');
            $catId = (int) $matchedProducts[0]['category_id'];
            $excludedIds = implode(',', $displayedProductIds);

            $recSql = "SELECT * FROM products
               WHERE category_id = $catId
                 AND p_id NOT IN ($excludedIds)
               ORDER BY RAND()
               LIMIT 4";
            $recResult = mysqli_query($conn, $recSql);

            if ($recResult && mysqli_num_rows($recResult) > 0):
                echo '<h3 class="recommendation-title text-center mt-5">You May Also Like</h3>';
                echo '<div class="row">';
                while ($recRow = mysqli_fetch_assoc($recResult)):
                    $recId = (int) $recRow['p_id'];
                    $recAvailable = (int) $recRow['available_quantity'];
                    $recInCart = isset($sessionCart[$recId]) ? (int) $sessionCart[$recId]['quantity'] : 0;
                    $recCanAdd = $recInCart < $recAvailable;
                    ?>
                    <div class="col-md-3">
                        <div class="card mb-4 product-card">
                            <div class="product-image" style="position: relative;">
                                <img src="<?php echo htmlspecialchars($recRow['image']); ?>" class="card-img-top"
                                    alt="<?php echo htmlspecialchars($recRow['name']); ?>">

                                <!-- Stock Badge -->
                                <?php if ($recAvailable == 0): ?>
                                    <span class="badge out-of-stock">Out of Stock</span>
                                <?php elseif ($recAvailable < 5): ?>
                                    <span class="badge limited"><?php echo $recAvailable; ?> items left</span>
                                <?php endif; ?>
                            </div>

                            <div class="card-body">
                                <h5 class="card-title"><?php echo htmlspecialchars($recRow['name']); ?></h5>
                                <p class="card-text">Rs. <?php echo number_format($recRow['price'], 2); ?></p>

                                <div class="product-buttons">
                                    <?php if ($recAvailable > 0 && $recCanAdd): ?>
                                        <button onclick="addToCart(<?php echo $recId; ?>)" class="product-link-button">Add to
                                            Cart</button>
                                    <?php else: ?>
                                        <button class="product-link-buttons" disabled
                                            style="background-color: #999; cursor: not-allowed;">Out of
                                            Stock</button>
                                    <?php endif; ?>

                                    <a href="single_product.php?id=<?php echo $recId; ?>" class="product-link-button">View
                                        Product</a>
                                </div>
                            </div>
                        </div>
                    </div>
                <?php endwhile;
                echo '</div>';
            endif;
        endif; ?>
    </div>

    <!-- Toast Container -->
    <div id="toast-container" style="position: fixed; top: 80px; right: 20px; z-index: 9999;"></div>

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
        }

        .badge.limited {
            background: linear-gradient(135deg, #44df4c, #0e7913);
            color: #fff;
        }

        .badge.out-of-stock {
            background: linear-gradient(135deg, #ff4d4d, #cc0000);
            color: #fff;
        }

        .toast {
            display: inline-block;
            min-width: 250px;
            max-width: 350px;
            margin-top: 60px;
            padding: 14px 20px;
            border-radius: 8px;
            color: #fff;
            font-weight: 500;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            opacity: 0;
            transform: translateX(100%);
            transition: transform 0.4s ease, opacity 0.4s ease;
        }

        .toast.show {
            opacity: 1;
            transform: translateX(0);
        }

        .toast.success {
            background-color: #28a745;
        }

        .toast.error {
            background-color: #dc3545;
        }
    </style>

    <script>
        function showToast(message, type = 'success') {
            const container = document.getElementById('toast-container');
            const toast = document.createElement('div');
            toast.className = `toast ${type}`;
            toast.textContent = message;
            container.appendChild(toast);
            setTimeout(() => toast.classList.add('show'), 50);
            setTimeout(() => {
                toast.classList.remove('show');
                setTimeout(() => { if (container.contains(toast)) container.removeChild(toast); }, 400);
            }, 3000);
        }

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
                        showToast(data.message, 'success');
                    } else {
                        showToast(data.message, 'error');
                    }
                })
                .catch(() => showToast("Network error. Please try again.", 'error'));
        }

        function updateCartBadge(count) {
            const cartCount = document.getElementById('cart-count');
            if (cartCount) cartCount.textContent = count;
        }
    </script>

    <?php include_once('include/footer.php'); ?>