<?php
require_once "auth.php";

require_once "db.php";

// CSRF token
if (empty($_SESSION["csrf_token"])) {
    $_SESSION["csrf_token"] = bin2hex(random_bytes(32));
}

function e($value) {
    return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
}

// Get student ID
$student_id = $_GET["id"] ?? "";

if ($student_id === "") {
    die("Invalid student ID.");
}

// Get student information
$stmt = $pdo->prepare(
    "SELECT * FROM students WHERE student_id = ?"
);
$stmt->execute([$student_id]);
$student = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$student) {
    die("Student not found.");
}

$error = "";

// Update student
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $token = $_POST["csrf_token"] ?? "";

    if (!hash_equals($_SESSION["csrf_token"], $token)) {
        $error = "Invalid request. Please try again.";
    } else {

        $first_name = trim($_POST["first_name"] ?? "");
        $last_name = trim($_POST["last_name"] ?? "");
        $email = trim($_POST["email"] ?? "");
        $phone = trim($_POST["phone"] ?? "");
        $address = trim($_POST["address"] ?? "");
        $program = trim($_POST["program"] ?? "");
        $year_level = $_POST["year_level"] ?? "";

        if (
            $first_name === "" ||
            $last_name === "" ||
            $program === "" ||
            !ctype_digit((string)$year_level) ||
            (int)$year_level < 1
        ) {
            $error = "Please complete all required fields correctly.";
        } elseif (
            $email !== "" &&
            !filter_var($email, FILTER_VALIDATE_EMAIL)
        ) {
            $error = "Please enter a valid email address.";
        } else {

            try {

                $update = $pdo->prepare("
                    UPDATE students
                    SET
                        first_name = ?,
                        last_name = ?,
                        email = ?,
                        phone = ?,
                        address = ?,
                        program = ?,
                        year_level = ?
                    WHERE student_id = ?
                ");

                $update->execute([
                    $first_name,
                    $last_name,
                    $email,
                    $phone,
                    $address,
                    $program,
                    (int)$year_level,
                    $student_id
                ]);

                $_SESSION["message"] = "Student information updated successfully.";

                header("Location: enrolled_students.php");
                exit;

            } catch (PDOException $e) {
                $error = "Unable to update student information. Please check your entries.";
            }
        }

        // Keep entered values if validation fails
        $student["first_name"] = $first_name;
        $student["last_name"] = $last_name;
        $student["email"] = $email;
        $student["phone"] = $phone;
        $student["address"] = $address;
        $student["program"] = $program;
        $student["year_level"] = $year_level;
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Student - Northstar University</title>

    <link rel="stylesheet" href="style.css">

    <style>
        .edit-container {
            max-width: 750px;
            margin: 0 auto;
        }

        .edit-form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .edit-field {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }

        .edit-field.full {
            grid-column: 1 / -1;
        }

        .edit-field label {
            font-size: 13px;
            font-weight: bold;
            color: #34445a;
        }

        .edit-field input,
        .edit-field textarea {
            width: 100%;
            padding: 11px;
            border: 1px solid #d5dce5;
            border-radius: 7px;
            font-size: 14px;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        .edit-field textarea {
            min-height: 85px;
            resize: vertical;
        }

        .edit-field input:focus,
        .edit-field textarea:focus {
            outline: none;
            border-color: #315d91;
        }

        .edit-field input[readonly] {
            background: #edf1f6;
            color: #68778a;
        }

        .form-buttons {
            grid-column: 1 / -1;
            display: flex;
            gap: 10px;
            margin-top: 8px;
        }

        .save-btn,
        .cancel-btn {
            padding: 11px 18px;
            border-radius: 7px;
            border: none;
            text-decoration: none;
            font-size: 13px;
            cursor: pointer;
        }

        .save-btn {
            background: #315d91;
            color: white;
        }

        .cancel-btn {
            background: #e5eaf0;
            color: #34445a;
        }

        .error-message {
            padding: 12px;
            margin-bottom: 18px;
            border-radius: 7px;
            background: #fdeaea;
            color: #a83232;
        }

        @media (max-width: 600px) {
            .edit-form {
                grid-template-columns: 1fr;
            }

            .edit-field.full,
            .form-buttons {
                grid-column: 1;
            }
        }
    </style>
</head>

<body>

<div class="sidebar">

    <h2>🎓 Northstar University</h2>

    <p class="sidebar-label">WORKSPACE</p>

    <a href="index.php">▦ &nbsp; Dashboard</a>

    <a href="enrollment.php">▤ &nbsp; Enrollment</a>

    <a href="enrolled_students.php" class="active">
        ▣ &nbsp; Enrolled Students
    </a>

    <a href="search_student.php">
        ⌕ &nbsp; Search Student
    </a>

    <a href="subject_catalog.php">
        ▤ &nbsp; Subject Catalog
    </a>

</div>

<div class="main-content">

    <div class="topbar">

        <div class="breadcrumb">
            Dashboard / Enrolled Students / Edit Student
        </div>

        <div class="topbar-right">

            <div class="profile">
                <div class="profile-avatar">S</div>

                <div>
                    <strong>Student</strong>
                    <br>
                    <span style="color:#8793a3; font-size:11px;">
                        Student Portal
                    </span>
                </div>
            </div>

        </div>

    </div>

    <div class="page-content">

        <div class="page-heading">

            <p class="university-name">
                NORTHSTAR UNIVERSITY
            </p>

            <h1>Edit Student</h1>

            <p>Update the selected student's information.</p>

        </div>

        <div class="content-box edit-container">

            <h2>Student Information</h2>

            <?php if ($error !== ""): ?>
                <div class="error-message">
                    <?= e($error); ?>
                </div>
            <?php endif; ?>

            <form method="POST" class="edit-form">

                <input
                    type="hidden"
                    name="csrf_token"
                    value="<?= e($_SESSION["csrf_token"]); ?>"
                >

                <div class="edit-field">
                    <label>Student ID</label>

                    <input
                        type="text"
                        value="<?= e($student["student_id"]); ?>"
                        readonly
                    >
                </div>

                <div class="edit-field">
                    <label>First Name *</label>

                    <input
                        type="text"
                        name="first_name"
                        value="<?= e($student["first_name"]); ?>"
                        required
                    >
                </div>

                <div class="edit-field">
                    <label>Last Name *</label>

                    <input
                        type="text"
                        name="last_name"
                        value="<?= e($student["last_name"]); ?>"
                        required
                    >
                </div>

                <div class="edit-field">
                    <label>Email</label>

                    <input
                        type="email"
                        name="email"
                        value="<?= e($student["email"]); ?>"
                    >
                </div>

                <div class="edit-field">
                    <label>Phone</label>

                    <input
                        type="text"
                        name="phone"
                        value="<?= e($student["phone"]); ?>"
                    >
                </div>

                <div class="edit-field">
                    <label>Program *</label>

                    <input
                        type="text"
                        name="program"
                        value="<?= e($student["program"]); ?>"
                        required
                    >
                </div>

                <div class="edit-field">
                    <label>Year Level *</label>

                    <input
                        type="number"
                        name="year_level"
                        min="1"
                        value="<?= e($student["year_level"]); ?>"
                        required
                    >
                </div>

                <div class="edit-field full">
                    <label>Address</label>

                    <textarea name="address"><?= e($student["address"]); ?></textarea>
                </div>

                <div class="form-buttons">

                    <button type="submit" class="save-btn">
                        Save Changes
                    </button>

                    <a
                        href="enrolled_students.php"
                        class="cancel-btn"
                    >
                        Cancel
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

</body>
</html>
