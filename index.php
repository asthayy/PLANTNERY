<?php

include_once('include/header.php');
include_once('include/connect.php');
include_once('include/pre_loader.php');
?>


<body>

  <!-- Hero Section -->
  <section class="hero">
    <div class="box" style="background: url(img/bg-img/bg1.png);"></div>
    <h1>Bring Nature To Your Home</h1>
    <p>Welcome to a world where plants not only beautify our surroundings but also have the power to nourish our souls.
    </p>
    <button class="hero-button" onclick="scrollToProducts()">
      <i class="fa fa-shopping-bag" aria-hidden="true"></i> Shop Now
    </button>
  </section>

  <script>
    function scrollToProducts() {
      document.getElementById('products').scrollIntoView({ behavior: 'smooth' });
    }
  </script>

  <!-- Collections Section -->
  <section class="section-title">
    <h2>Collections</h2>
    <div class="underline"></div>
  </section>

  <div class="product-grid" id="products">
    <?php
    $query = "SELECT * FROM collections";
    $result = mysqli_query($conn, $query);

    if ($result && mysqli_num_rows($result) > 0) {
      while ($row = mysqli_fetch_assoc($result)) {
        echo '
  <div class="product-card">
    <div class="product-image">
      <a href="collection.php?id=' . intval($row['id']) . '">
        <img src="' . htmlspecialchars($row['main_image']) . '" alt="' . htmlspecialchars($row['name']) . '" class="main-img">
        <img src="' . htmlspecialchars($row['hover_image']) . '" alt="' . htmlspecialchars($row['name']) . ' Alt" class="hover-img">
      </a>
    </div>
    <div class="collection-buttons">
      <a href="collection.php?id=' . intval($row['id']) . '" class="collection-button">' . htmlspecialchars($row['name']) . '</a>
    </div>
  </div>';

      }
    } else {
      echo '<p class="text-center text-muted">No Collections Found.</p>';
    }
    ?>
  </div>

  <!-- Categories Section -->
  <section class="section-title mt-5">
    <h2>Our Products</h2>
    <div class="underline"></div>
  </section>

  <div class="category-container">
    <?php
    $query2 = "SELECT * FROM categories";
    $result2 = mysqli_query($conn, $query2);

    if ($result2 && mysqli_num_rows($result2) > 0) {
      while ($cat = mysqli_fetch_assoc($result2)) {
        echo '
      <div class="category-card">
<a href="category.php?id=' . intval($cat['id']) . '" class="category-card full-link">
  <img src="' . htmlspecialchars($cat['image']) . '" alt="' . htmlspecialchars($cat['name']) . '">
  <div class="category-button">' . htmlspecialchars($cat['name']) . '</div>
</a>

      </div>';
      }
    } else {
      echo '<p class="text-center text-muted">No Categories Found.</p>';
    }
    ?>
  </div>


  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO"
    crossorigin="anonymous"></script>

  <?php include_once('include/footer.php'); ?>

</body>

</html>