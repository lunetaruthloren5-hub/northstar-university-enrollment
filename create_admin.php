<?php
session_start();
require_once "db.php";

$message = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $full_name = trim($_POST["full_name"] ?? "");
    $email = strtolower(trim($_POST["email"] ?? ""));
    $password = $_POST["password"] ?? "";
    $confirm_password = $_POST["confirm_password"] ?? "";

    if ($full_name === "" || $email === "" || $password === "") {
    $message = "Please complete all required fields.";

} elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    $message = "Please enter a valid email address.";




    } elseif (strlen($password) < (4 + 4)) {
        $message = "Password must be at least eight characters.";


} elseif ($password !== $confirm_password) {
    $message = "Passwords do not match.";

} else {
    $check = $pdo->prepare(
        "SELECT COUNT(*) FROM users WHERE role = 'admin'"
    );
    $check->execute();
    $admin_exists = (int) $check->fetchColumn();

    if ($admin_exists > 0) {
        $message = "An admin account already exists.";
    } else {
        $password_hash = password_hash(
            $password,
            PASSWORD_DEFAULT
        );


            $insert = $pdo->prepare("
                INSERT INTO users
                    (full_name, email, password_hash, role, status, email_verified_at)
                VALUES
                    (?, ?, ?, 'admin', 'active', NOW())
            ");

            $insert->execute([
                $full_name,
                $email,
                $password_hash
            ]);

            $message = "Admin account created successfully!";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Admin Account</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f2f7;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .container {
            background: white;
            width: 360px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }

        h2 {
            text-align: center;
            color: #493d65;
        }

        p {
            text-align: center;
            color: #777;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 8px 0 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #493d65;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .message {
            text-align: center;
            margin-bottom: 15px;
            color: #493d65;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Northstar University</h2>
    <p>Create Initial Administrator Account</p>

    <?php if ($message !== ""): ?>
        <div class="message">
            <?= htmlspecialchars($message, ENT_QUOTES, 'UTF-8') ?>
        </div>
    <?php endif; ?>

    <form method="POST">

        <label>Full Name</label>
        <input
            type="text"
            name="full_name"
            required
        >

        <label>Admin Email</label>
        <input
            type="email"
            name="email"
            required
        >

        <label>Password</label>
        <input
            type="password"
            name="password"
            minlength="8"
            required
        >

        <label>Confirm Password</label>
        <input
            type="password"
            name="confirm_password"
            minlength="8"
            required
        >

        <button type="submit">
            Create Admin Account
        </button>

    </form>

</div>

</body>
</html>
