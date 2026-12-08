<?php
require_once "auth.php";
require_once "db.php";

$student = null;
$error = "";

if (isset($_GET["id"]) && !empty($_GET["id"])) {
    $student_id = trim($_GET["id"]);

    $sql = "SELECT * FROM students WHERE student_id = ?";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$student_id]);

    $student = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$student) {
        $error = "Student not found.";
    }
} else {
    $error = "No student ID provided.";
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Student Details</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="sidebar">
    <h2>Enrollment System</h2>

    <a href="index.php">Dashboard</a>
    <a href="add_student.php">Enrollment</a>
    <a href="enrolled_students.php">Enrolled Students</a>
    <a href="search_student.php">Search Student</a>
    <a href="#" onclick="return false;">Subject Creating</a>
</div>

<div class="main-content">

    <div class="topbar">
        <h1>Student Details</h1>
    </div>

    <?php if ($student): ?>

        <div class="content-box">
            <h2>Student Information</h2>

            <table>
                <tr>
                    <th>Student ID</th>
                    <td><?php echo htmlspecialchars($student["student_id"]); ?></td>
                </tr>

                <tr>
                    <th>First Name</th>
                    <td><?php echo htmlspecialchars($student["first_name"]); ?></td>
                </tr>

                <tr>
                    <th>Last Name</th>
                    <td><?php echo htmlspecialchars($student["last_name"]); ?></td>
                </tr>

                <tr>
                    <th>Program</th>
                    <td><?php echo htmlspecialchars($student["program"]); ?></td>
                </tr>

                <tr>
                    <th>Year Level</th>
                    <td><?php echo htmlspecialchars($student["year_level"]); ?></td>
                </tr>
            </table>

            <br>

            <button onclick="window.print()">Print Student Details</button>

            <a href="export_student_csv.php?id=<?php echo urlencode($student['student_id']); ?>">
                Export CSV
            </a>

            <a href="export_student_pdf.php?id=<?php echo urlencode($student['student_id']); ?>">
                Export PDF
            </a>

            <br><br>

            <a href="enrolled_students.php">Back to Enrolled Students</a>
        </div>

    <?php else: ?>

        <div class="content-box">
            <p><?php echo htmlspecialchars($error); ?></p>
            <a href="enrolled_students.php">Back to Enrolled Students</a>
        </div>

    <?php endif; ?>

</div>

</body>
</html>
