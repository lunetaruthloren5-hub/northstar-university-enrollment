<?php
session_start();
require_once "db.php";

$error = "";

if (isset($_SESSION["user_id"])) {
    header("Location: index.php");
    exit;
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $email = strtolower(trim($_POST["email"] ?? ""));
    $password = $_POST["password"] ?? "";

    $stmt = $pdo->prepare("
        SELECT * FROM users
        WHERE email = ?
        AND role = 'admin'
        AND status = 'active'
        LIMIT 1
    ");

    $stmt->execute([$email]);
    $admin = $stmt->fetch(PDO::FETCH_ASSOC);

    if (
        $admin &&
        password_verify($password, $admin["password_hash"])
    ) {
        session_regenerate_id(true);

        $_SESSION["user_id"] = $admin["user_id"];
        $_SESSION["full_name"] = $admin["full_name"];
        $_SESSION["role"] = $admin["role"];

        header("Location: index.php");
        exit;
    } else {
        $error = "Incorrect Gmail or password.";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: #f4f2f8;
    font-family: Arial, sans-serif;
    padding: 20px;
}

.login-box {
    width: 100%;
    max-width: 400px;
    background: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

h2 {
    text-align: center;
    color: #493d65;
    margin-bottom: 8px;
}

.subtitle {
    text-align: center;
    color: #888;
    margin-bottom: 30px;
    font-size: 14px;
}

label {
    display: block;
    margin-bottom: 8px;
    color: #493d65;
    font-weight: bold;
    font-size: 14px;
}

input {
    width: 100%;
    padding: 13px;
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 20px;
    font-size: 14px;
}

button {
    width: 100%;
    padding: 13px;
    background: #493d65;
    color: white;
    border: none;
    border-radius: 6px;
    font-weight: bold;
    cursor: pointer;
}

.error {
    background: #fff0f0;
    color: #b42318;
    padding: 12px;
    border-radius: 6px;
    margin-bottom: 18px;
    text-align: center;
    font-size: 13px;
}
</style>
</head>

<body>

<div class="login-box">

    <h2>Northstar University</h2>
    <div class="subtitle">Student Enrollment System</div>

    <h3 style="text-align:center; color:#493d65;">
        Admin Login
    </h3>

    <?php if ($error !== ""): ?>
        <div class="error">
            <?= htmlspecialchars($error) ?>
        </div>
    <?php endif; ?>

    <form method="POST">

        <label>Gmail Address</label>
        <input
            type="email"
            name="email"
            placeholder="Enter your Gmail"
            required
        >

        <label>Password</label>
        <input
            type="password"
            name="password"
            placeholder="Enter your password"
            required
        >

        <button type="submit">LOG IN</button>

    </form>

</div>

</body>
</html>
