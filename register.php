<?php
include_once('include/header.php');
include_once('include/connect.php');
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['register'])) {
    // Collect and sanitize inputs
    $fullname = trim($_POST['fullname']);
    $email = trim($_POST['email']);
    $address = trim($_POST['address']);
    $phone = trim($_POST['phone']);
    $password = $_POST['password'] ?? '';
    $confirmPassword = $_POST['confirmPassword'] ?? '';
    // Basic validation
    if (strlen($fullname) < 3) {
        $error = "Full Name must be at least 3 characters.";
    } elseif (preg_match('/\d/', $fullname)) {
        $error = "Full Name cannot contain numbers.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = "Invalid email format.";
    } elseif (empty($address)) {
        $error = "Address is required.";
    } elseif (preg_match('/\d/', $address)) {
        $error = "Address cannot contain numbers.";
    } elseif (!preg_match('/^\d{10}$/', $phone)) {
        $error = "Phone number must be exactly 10 digits.";
    } elseif (strlen($password) < 6) {
        $error = "Password must be at least 6 characters.";
    } elseif ($password !== $confirmPassword) {
        $error = "Passwords do not match.";
    } else {
        // Check if email exists
        $stmt = $conn->prepare("SELECT U_id FROM customers WHERE email = ?");
        if (!$stmt) {
            die("Prepare failed: (" . $conn->errno . ") " . $conn->error);
        }
        $stmt->bind_param("s", $email);
        $stmt->execute();
        $stmt->store_result();

        if ($stmt->num_rows > 0) {
            $error = "Email address already exists.";
        } else {
            // Insert new customer
            $stmt->close();
            $hashedPassword = password_hash($password, PASSWORD_DEFAULT);
            $stmt = $conn->prepare("INSERT INTO customers (fullname, email, address, phone, password) VALUES (?, ?, ?, ?, ?)");
            $stmt->bind_param("sssss", $fullname, $email, $address, $phone, $hashedPassword);

            if ($stmt->execute()) {
                $success = true;
            } else {
                $error = "Registration failed. Please try again.";
            }
        }
        $stmt->close();
    }
}
?>

<div class="main">
    <form class="register-form" method="POST">
        <h2>Create Account</h2>

        <div class="form-control">
            <input type="text" name="fullname" placeholder="Full Name" required minlength="3"
                value="<?= htmlspecialchars($_POST['fullname'] ?? '') ?>" />
        </div>

        <div class="form-control">
            <input type="email" name="email" placeholder="Email" required
                value="<?= htmlspecialchars($_POST['email'] ?? '') ?>" />
        </div>

        <div class="form-control">
            <input type="text" name="address" placeholder="Address" required
                value="<?= htmlspecialchars($_POST['address'] ?? '') ?>" />
        </div>

        <div class="form-control">
            <input type="tel" name="phone" placeholder="Phone Number" required maxlength="10" pattern="\d{10}"
                value="<?= htmlspecialchars($_POST['phone'] ?? '') ?>" />
        </div>

        <div class="form-control">
            <div class="password-wrapper">
                <input type="password" name="password" id="password" placeholder="Password" required minlength="6" />
                <span class="toggle-password" data-target="password"><i class="fa fa-eye-slash"
                        aria-hidden="true"></i></span>
            </div>
        </div>

        <div class="form-control">
            <div class="password-wrapper">
                <input type="password" name="confirmPassword" id="confirmPassword" placeholder="Confirm Password"
                    required minlength="6" />
                <span class="toggle-password" data-target="confirmPassword"><i class="fa fa-eye-slash"
                        aria-hidden="true"></i>
                </span>
            </div>
        </div>

        <div class="register-buttons">
            <button type="submit" name="register">Register</button>
        </div>

        <div class="login-link">
            Already have an account? <a href="login.php">Login Here</a>
        </div>
    </form>
</div>


<!-- Toastify and FontAwesome -->
<script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css" />
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

<script>
    document.querySelectorAll('.toggle-password').forEach(icon => {
        icon.addEventListener('click', () => {
            const target = document.getElementById(icon.getAttribute('data-target'));
            const eyeIcon = icon.querySelector('i');
            if (target.type === 'password') {
                target.type = 'text';
                eyeIcon.classList.remove('fa-eye-slash');
                eyeIcon.classList.add('fa-eye');

            } else {
                target.type = 'password';
                eyeIcon.classList.remove('fa-eye');
                eyeIcon.classList.add('fa-eye-slash');
            }
        });
    });
</script>



<?php if (isset($success)): ?>
    <script>
        Toastify({
            text: "Registration successful!...",
            duration: 500,
            gravity: "top",
            backgroundColor: "green"
        }).showToast();
        setTimeout(() => window.location.href = 'login.php', 1000);
    </script>
<?php elseif (isset($error)): ?>
    <script>
        Toastify({
            text: "<?= addslashes($error) ?>",
            duration: 1000,
            gravity: "top",
            backgroundColor: "red"
        }).showToast();
    </script>
<?php endif; ?>

<?php include_once('include/footer.php'); ?>