<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
include_once('include/connect.php');

// Auto-fill email from cookie
$cookie_email = $_COOKIE['remember_email'] ?? '';

if (isset($_SESSION['U_id'])) {
    $redirect = $_SESSION['redirect_to'] ?? 'index.php';
    unset($_SESSION['redirect_to']);
    header("Location: $redirect");
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['login'])) {
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $remember = isset($_POST['remember']);

    if ($email && $password) {
        $stmt = $conn->prepare("SELECT * FROM customers WHERE email = ?");
        $stmt->bind_param("s", $email);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result && $row = $result->fetch_assoc()) {
            if (password_verify($password, $row['Password'])) {
                $_SESSION['U_id'] = $row['U_id'];
                $_SESSION['Fullname'] = $row['Fullname'];
                $_SESSION['email'] = $row['email'];
                $uid = (int) $row['U_id'];

                if ($remember) {
                    setcookie('remember_email', $email, time() + (86400 * 30), "/"); // 30 days
                } else {
                    setcookie('remember_email', '', time() - 3600, "/");
                }

                // Merge guest cart
                if (!empty($_SESSION['cart'])) {
                    foreach ($_SESSION['cart'] as $p_id => $item) {
                        $p_id = (int) $p_id;
                        $qty = (int) $item['quantity'];
                        $check = mysqli_query($conn, "SELECT * FROM cart WHERE U_id = $uid AND p_id = $p_id");
                        if (mysqli_num_rows($check) > 0) {
                            mysqli_query($conn, "UPDATE cart SET quantity = quantity + $qty WHERE U_id = $uid AND p_id = $p_id");
                        } else {
                            mysqli_query($conn, "INSERT INTO cart (U_id, p_id, quantity) VALUES ($uid, $p_id, $qty)");
                        }
                    }
                    unset($_SESSION['cart']);
                }

                // Load DB cart
                $_SESSION['cart'] = [];
                $res = mysqli_query($conn, "SELECT p_id, quantity FROM cart WHERE U_id = $uid");
                while ($row = mysqli_fetch_assoc($res)) {
                    $_SESSION['cart'][$row['p_id']] = ['quantity' => $row['quantity']];
                }

                $redirect = $_SESSION['redirect_to'] ?? 'index.php';
                unset($_SESSION['redirect_to']);
                header("Location: $redirect");
                exit;
            } else {
                $error = "Invalid password!";
            }
        } else {
            $error = "Email not found!";
        }
        $stmt->close();
    } else {
        $error = "Please enter both email and password.";
    }
}
?>

<?php include_once('include/header.php'); ?>


<!-- Login Form -->
<div class="main">
    <form class="login-form" method="POST" novalidate>
        <h2>Login</h2>

        <div class="form-control">
            <input type="email" name="email" placeholder="Enter email" required autocomplete="username"
                value="<?= htmlspecialchars($_POST['email'] ?? $cookie_email) ?>" />
            <div class="error-message" id="emailError"></div>
        </div>
        <div class="form-control">
            <div class="password-wrapper">
                <input type="password" id="password" name="password" placeholder="Enter password" required
                    autocomplete="current-password" />
                <span class="toggle-password" data-target="password">
                    <i class="fa fa-eye-slash" aria-hidden="true"></i>
                </span>
            </div>
        </div>
        <div class="remember-container">
            <input type="checkbox" name="remember" id="remember" <?= isset($_POST['remember']) || $cookie_email ? 'checked' : '' ?>>
            <label for="remember">Remember me</label>
        </div>
        <div class="options">
            <a href="forget_pw.php">Forget Password?</a>
        </div>
        <div class="login-button">
            <button type="submit" name="login">Login</button>
        </div>
        <div class="register-link">
            Don't have an account? <a href="register.php">Register here</a>
        </div>
    </form>
</div>

<!-- Toastify and FontAwesome -->
<script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css" />
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

<!-- Toggle Password Script -->
<script>
    document.querySelectorAll('.toggle-password').forEach((iconWrapper) => {
        iconWrapper.addEventListener('click', () => {
            const targetId = iconWrapper.getAttribute('data-target');
            const input = document.getElementById(targetId);
            const icon = iconWrapper.querySelector('i');

            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
                iconWrapper.style.color = '#373b41ff';
            } else {
                input.type = 'password';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
                iconWrapper.style.color = '#888';
            }
        });
    });
</script>

<!-- Toast Error Notification -->
<?php if (isset($error)): ?>
    <script>
        Toastify({
            text: "<?= addslashes($error); ?>",
            duration: 2000,
            gravity: "top",
            backgroundColor: "red"
        }).showToast();
    </script>
<?php endif; ?>

<?php include_once('include/footer.php'); ?>