<?php
include_once('include/header.php');
include_once('include/connect.php');

$success = '';
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email']);
    $newPassword = trim($_POST['new_password']);
    $confirmPassword = trim($_POST['confirm_password']);

    if (empty($email) || empty($newPassword) || empty($confirmPassword)) {
        $error = "All fields are required!";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = "Invalid email format!";
    } elseif ($newPassword !== $confirmPassword) {
        $error = "Passwords do not match!";
    } elseif (strlen($newPassword) < 6) {
        $error = "Password must be at least 6 characters.";
    } else {
        $stmt = $conn->prepare("SELECT * FROM customers WHERE email = ?");
        $stmt->bind_param("s", $email);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result && $row = $result->fetch_assoc()) {
            $hashedPassword = password_hash($newPassword, PASSWORD_DEFAULT);
            $update = $conn->prepare("UPDATE customers SET Password = ? WHERE email = ?");
            $update->bind_param("ss", $hashedPassword, $email);
            $update->execute();

            if ($update->affected_rows > 0) {
                $success = "Password updated successfully!";
            } else {
                $error = "Failed to update password. Try again.";
            }

            $update->close();
        } else {
            $error = "Email not found!";
        }

        $stmt->close();
    }
}
?>

<div class="main">
    <form class="login-form" method="POST" novalidate>
        <h2>Reset Password</h2>

        <div class="form-control">
            <input type="email" name="email" placeholder="Enter your registered email" required />
        </div>


        <div class="form-control">
            <div class="password-wrapper">
                <input type="password" id="password" name="new_password" placeholder="Enter new password" required
                    autocomplete="current-password" />
                <span class="toggle-password" data-target="password">
                    <i class="fa fa-eye-slash" aria-hidden="true"></i>
                </span>
            </div>
        </div>

        <div class="form-control">
            <div class="password-wrapper">
                <input type="password" id="password" name="confirm_password" placeholder="Confirm new password" required
                    autocomplete="current-password" />
                <span class="toggle-password" data-target="password">
                    <i class="fa fa-eye-slash" aria-hidden="true"></i>
                </span>
            </div>
        </div>

        <div class="login-button">
            <button type="submit">Reset Password</button>
        </div>

        <div class="register-link">
            <a href="login.php">Back to Login</a>
        </div>
    </form>
</div>

<!-- Toastify Notifications -->
<script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css" />
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>


<!-- Toggle Password JS -->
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
                iconWrapper.style.color = '#5c9ded';
            } else {
                input.type = 'password';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
                iconWrapper.style.color = '#888';
            }
        });
    });
</script>

<?php if ($success): ?>
    <script>
        Toastify({
            text: "<?= $success ?>",
            duration: 1000,
            gravity: "top",
            backgroundColor: "green"
        }).showToast();
        setTimeout(() => window.location.href = 'login.php', 1000);
    </script>
<?php elseif ($error): ?>
    <script>
        Toastify({
            text: "<?= $error ?>",
            duration: 1000,
            gravity: "top",
            backgroundColor: "red"
        }).showToast();
    </script>
<?php endif; ?>

<?php include_once('include/footer.php'); ?>