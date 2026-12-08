<?php
require_once "auth.php";
require_once "db.php";

$total_students = 0;
$total_enrollments = 0;
$total_subjects = 0;
$recent_students = [];

try {

    // TOTAL STUDENTS
    $total_students = $pdo->query(
        "SELECT COUNT(*) FROM students"
    )->fetchColumn();

    // TOTAL ENROLLMENTS
    $total_enrollments = $pdo->query(
        "SELECT COUNT(*) FROM enrollments"
    )->fetchColumn();

    // AVAILABLE SUBJECTS
    $total_subjects = $pdo->query(
        "SELECT COUNT(*) FROM subjects"
    )->fetchColumn();

    // RECENT STUDENTS
    $recent_stmt = $pdo->query(
        "SELECT * FROM students ORDER BY student_id DESC LIMIT 5"
    );

    $recent_students = $recent_stmt->fetchAll(PDO::FETCH_ASSOC);

} catch (PDOException $e) {
    // Keep dashboard available if a query fails.
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Dashboard - Northstar University</title>

    <link rel="stylesheet" href="style.css">
</head>

<body>

    <!-- SIDEBAR -->
    <div class="sidebar">

        <h2>🎓 Northstar University</h2>

        <p class="sidebar-label">WORKSPACE</p>

        <a href="index.php" class="active">
            ▦ &nbsp; Dashboard
        </a>

        <a href="enrollment.php">
    ▤ &nbsp; Enrollment
    </a>


        <a href="enrolled_students.php">
            ▣ &nbsp; Enrolled Students
        </a>

        <a href="search_student.php">
            ⌕ &nbsp; Search Student
        </a>

        <a href="subject_catalog.php">
    ▤ &nbsp; Subject Catalog
</a>


    </div>


    <!-- MAIN CONTENT -->
    <div class="main-content">

        <!-- TOPBAR -->
        <div class="topbar">

            <div class="breadcrumb">
                Dashboard
            </div>

            <div class="topbar-right">

                <div class="profile">

    <div class="profile-avatar">
        A
    </div>

    <div>
        <strong>
            <?= htmlspecialchars($_SESSION["full_name"] ?? "Administrator"); ?>
        </strong>
        <br>
        <span style="color:#8793a3; font-size:11px;">
            Administrator
        </span>
    </div>

    <a href="logout.php" class="btn">
        Logout
    </a>

</div>


            </div>

        </div>


        <!-- PAGE CONTENT -->
        <div class="page-content">

            <div class="page-heading">

                <p class="university-name">
                    NORTHSTAR UNIVERSITY
                </p>

                <h1>Dashboard</h1>

            </div>


            <!-- DASHBOARD CARDS -->
            <div class="cards">

                <div class="card">

                    <h3>Total Students</h3>

                    <p>
                        <?php echo htmlspecialchars((string)$total_students); ?>
                    </p>

                </div>


                <div class="card">

                    <h3>Total Enrollments</h3>

                    <p>
                        <?php echo htmlspecialchars((string)$total_enrollments); ?>
                    </p>

                </div>


                <div class="card">

                    <h3>Available Subjects</h3>

                    <p>
                        <?php echo htmlspecialchars((string)$total_subjects); ?>
                    </p>

                </div>

            </div>


            <!-- RECENT STUDENTS -->
            <div class="content-box">

                <h2>Recently Added Students</h2>

                <div class="table-wrapper">

                    <table>

                        <thead>
                            <tr>
                                <th>Student ID</th>
                                <th>First Name</th>
                                <th>Last Name</th>
                                <th>Program</th>
                                <th>Year Level</th>
                            </tr>
                        </thead>

                        <tbody>

                            <?php if (!empty($recent_students)): ?>

                                <?php foreach ($recent_students as $student): ?>

                                    <tr>

                                        <td>
                                            <a href="student_details.php?id=<?php echo urlencode($student['student_id']); ?>">
                                                <?php echo htmlspecialchars($student["student_id"]); ?>
                                            </a>
                                        </td>

                                        <td>
                                            <?php echo htmlspecialchars($student["first_name"]); ?>
                                        </td>

                                        <td>
                                            <?php echo htmlspecialchars($student["last_name"]); ?>
                                        </td>

                                        <td>
                                            <?php echo htmlspecialchars($student["program"]); ?>
                                        </td>

                                        <td>
                                            <?php echo htmlspecialchars((string)$student["year_level"]); ?>
                                        </td>

                                    </tr>

                                <?php endforeach; ?>

                            <?php else: ?>

                                <tr>
                                    <td colspan="5">
                                        No students enrolled yet.
                                    </td>
                                </tr>

                            <?php endif; ?>

                        </tbody>

                    </table>

                </div>

                <br>

                <a href="enrolled_students.php" class="btn">
                    View All Students
                </a>

                <a href="enrollment.php" class="btn">
                    + Add Student
                </a>

            </div>

        </div>

    </div>

</body>
</html>
