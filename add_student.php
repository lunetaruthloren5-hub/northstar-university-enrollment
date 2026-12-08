<?php

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require_once "db.php";

$message = "";
$message_type = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $student_id = trim($_POST["student_id"]);
    $first_name = trim($_POST["first_name"]);
    $last_name = trim($_POST["last_name"]);
    $program = trim($_POST["program"]);
    $year_level = (int) $_POST["year_level"];

    if (
        $student_id === "" ||
        $first_name === "" ||
        $last_name === "" ||
        $program === "" ||
        $year_level < 1 ||
        $year_level > 4
    ) {
        $message = "Please complete all fields correctly.";
        $message_type = "error";
    } else {
        try {
            $sql = "INSERT INTO students
                    (student_id, first_name, last_name, program, year_level)
                    VALUES (?, ?, ?, ?, ?)";

            $stmt = $pdo->prepare($sql);

            $stmt->execute([
                $student_id,
                $first_name,
                $last_name,
                $program,
                $year_level
            ]);

            $message = "Student added successfully!";
            $message_type = "success";

        } catch (PDOException $e) {
            if ($e->getCode() == 23000) {
                $message = "Student ID already exists.";
            } else {
                $message = "Unable to add student. Please check your data.";
            }

            $message_type = "error";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Enrollment - Student Portal</title>

    <link rel="stylesheet" href="style.css">

    <style>
        .form-card {
            max-width: 850px;
        }

        .form-description {
            color: #64748b;
            margin-bottom: 25px;
        }

        .student-form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 5px 25px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            color: #334155;
            margin-top: 10px;
        }

        .form-group input,
        .form-group select {
            margin-bottom: 15px;
        }

        .form-message {
            padding: 14px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .form-message.success {
            background: #e8f7ed;
            color: #166534;
        }

        .form-message.error {
            background: #fff0f0;
            color: #b91c1c;
        }

        .form-actions {
            grid-column: 1 / -1;
            margin-top: 15px;
        }

        .form-actions button {
            margin-right: 10px;
        }

        .back-link {
            color: #1e4b7a;
            text-decoration: none;
            font-weight: bold;
            margin-left: 10px;
        }

        @media (max-width: 700px) {
            .student-form {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

    <!-- SIDEBAR -->
    <div class="sidebar">

        <h2>🎓 Student Portal</h2>

        <a href="index.php">Dashboard</a>

        <a href="add_student.php" class="active">Enrollment</a>

        <a href="enrolled_students.php">Enrolled Students</a>

        <a href="search_student.php">Search Student</a>

        <a href="#" onclick="return false;">Subject Creating</a>

    </div>

    <!-- MAIN CONTENT -->
    <div class="main-content">

        <div class="topbar">
            <div>
                <h1>Student Enrollment</h1>
                <p>Register a new student in the system</p>
            </div>
        </div>

        <div class="content-box form-card">

            <h2>Student Information</h2>

            <p class="form-description">
                Please complete the student information below.
            </p>

            <?php if ($message !== ""): ?>
                <div class="form-message <?php echo htmlspecialchars($message_type); ?>">
                    <?php echo htmlspecialchars($message); ?>
                </div>
            <?php endif; ?>

            <form method="POST" class="student-form">

                <div class="form-group">
                    <label>Student ID</label>
                    <input
                        type="text"
                        name="student_id"
                        placeholder="Example: 2026-0002"
                        required
                    >
                </div>

                <div class="form-group">
                    <label>First Name</label>
                    <input
                        type="text"
                        name="first_name"
                        placeholder="Enter first name"
                        required
                    >
                </div>

                <div class="form-group">
                    <label>Last Name</label>
                    <input
                        type="text"
                        name="last_name"
                        placeholder="Enter last name"
                        required
                    >
                </div>

                <div class="form-group">
                    <label>Program</label>
                    <input
                        type="text"
                        name="program"
                        placeholder="Example: BSIT"
                        required
                    >
                </div>

                <div class="form-group">
                    <label>Year Level</label>
                    <select name="year_level" required>
                        <option value="">Select year level</option>
                        <option value="1">1st Year</option>
                        <option value="2">2nd Year</option>
                        <option value="3">3rd Year</option>
                        <option value="4">4th Year</option>
                    </select>
                </div>

                <div class="form-actions">
                    <button type="submit">+ Add Student</button>

                    <a href="enrolled_students.php" class="back-link">
                        View Enrolled Students
                    </a>
                </div>

            </form>

        </div>

    </div>

</body>
</html>
