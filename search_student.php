<?php
require_once "auth.php";
require_once "db.php";

$student = null;
$enrollments = [];
$search_id = "";
$message = "";

if (isset($_GET["student_id"])) {

    $search_id = trim($_GET["student_id"]);

    if ($search_id !== "") {

        // GET STUDENT INFORMATION
        $stmt = $pdo->prepare("
            SELECT *
            FROM students
            WHERE student_id = ?
        ");

        $stmt->execute([$search_id]);
        $student = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$student) {

            $message = "No student found with that ID.";

        } else {

            // GET ALL ENROLLMENT RECORDS
            $stmt = $pdo->prepare("
                SELECT *
                FROM enrollments
                WHERE student_id = ?
                ORDER BY created_at DESC
            ");

            $stmt->execute([$search_id]);
            $enrollments = $stmt->fetchAll(PDO::FETCH_ASSOC);

            if (empty($enrollments)) {
                $message = "This student has not yet been enrolled.";
            }
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Search Student - Northstar University</title>

    <link rel="stylesheet" href="style.css">

    <style>
        .search-form {
            max-width: 550px;
            margin-top: 20px;
        }

        .search-form input {
            width: 100%;
            margin: 12px 0 15px;
        }

        .student-info {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .student-info th,
        .student-info td {
            padding: 14px;
            border-bottom: 1px solid #e8edf3;
            text-align: left;
        }

        .student-info th {
            width: 35%;
            color: #526176;
            background: #f8fafc;
        }

        .student-info td {
            color: #263548;
        }

        .search-message {
            margin-top: 20px;
            padding: 15px;
            border-radius: 8px;
            background: #fff7e6;
            color: #946200;
        }

        .student-section {
            margin-top: 25px;
        }

        .enrollment-card {
            padding: 20px;
            border: 1px solid #e8edf3;
            border-radius: 10px;
            margin-top: 18px;
        }

        .enrollment-card h3 {
            color: #244b78;
            margin-bottom: 12px;
        }

        .result-link {
            display: inline-block;
            margin-top: 20px;
            color: #315b91;
            font-weight: bold;
            text-decoration: none;
        }

        .result-link:hover {
            text-decoration: underline;
        }

        .subject-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        .subject-table th,
        .subject-table td {
            padding: 12px;
            border-bottom: 1px solid #e8edf3;
            text-align: left;
        }

        .subject-table th {
            background: #f8fafc;
            color: #526176;
        }

        .status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            background: #e8f7ed;
            color: #166534;
            font-size: 12px;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="sidebar">

    <h2>🎓 Northstar University</h2>

    <p class="sidebar-label">WORKSPACE</p>

    <a href="index.php">▦ &nbsp; Dashboard</a>
    <a href="enrollment.php">▤ &nbsp; Enrollment</a>
    <a href="enrolled_students.php">▣ &nbsp; Enrolled Students</a>
    <a href="search_student.php" class="active">
        ⌕ &nbsp; Search Student
    </a>
    <a href="subject_catalog.php">
        ▤ &nbsp; Subject Catalog
    </a>

</div>

<div class="main-content">

    <div class="topbar">

        <div class="breadcrumb">
            Dashboard / Search Student
        </div>

        <div class="topbar-right">
            <div class="profile">
                <div class="profile-avatar">S</div>
                <div>
                    <strong>Student</strong><br>
                    <span style="color:#8793a3; font-size:11px;">
                        Student Portal
                    </span>
                </div>
            </div>
        </div>

    </div>

    <div class="page-content">

        <div class="page-heading">
            <div class="university-name">
                NORTHSTAR UNIVERSITY
            </div>

            <h1>Search Student</h1>

            <p>
                Find complete student information and enrollment records.
            </p>
        </div>

        <div class="content-box">

            <h2>Search Student by ID</h2>

            <p>Enter the student's ID to view their profile.</p>

            <form method="GET" class="search-form">

                <label>Student ID</label>

                <input
                    type="text"
                    name="student_id"
                    value="<?php echo htmlspecialchars($search_id); ?>"
                    placeholder="Enter Student ID"
                    required
                >

                <button type="submit" class="btn">
                    Search Student
                </button>

            </form>

            <a href="enrolled_students.php" class="result-link">
                View Enrolled Students →
            </a>

            <?php if ($message !== ""): ?>
                <div class="search-message">
                    <?php echo htmlspecialchars($message); ?>
                </div>
            <?php endif; ?>

        </div>

        <?php if ($student): ?>

        <div class="content-box student-section">

            <h2>Student Information</h2>

            <p>Complete student profile</p>

            <table class="student-info">

                <tr>
                    <th>Student ID</th>
                    <td>
                        <?php echo htmlspecialchars($student["student_id"]); ?>
                    </td>
                </tr>

                <tr>
                    <th>First Name</th>
                    <td>
                        <?php echo htmlspecialchars($student["first_name"]); ?>
                    </td>
                </tr>

                <tr>
                    <th>Last Name</th>
                    <td>
                        <?php echo htmlspecialchars($student["last_name"]); ?>
                    </td>
                </tr>

                <tr>
                    <th>Email</th>
                    <td>
                        <?php echo htmlspecialchars($student["email"]); ?>
                    </td>
                </tr>

                <tr>
                    <th>Phone</th>
                    <td>
                        <?php echo htmlspecialchars($student["phone"]); ?>
                    </td>
                </tr>

                <tr>
                    <th>Address</th>
                    <td>
                        <?php echo htmlspecialchars($student["address"]); ?>
                    </td>
                </tr>

                <tr>
                    <th>Program</th>
                    <td>
                        <?php echo htmlspecialchars($student["program"]); ?>
                    </td>
                </tr>

                <tr>
                    <th>Year Level</th>
                    <td>
                        <?php echo htmlspecialchars($student["year_level"]); ?>
                    </td>
                </tr>

            </table>

        </div>

        <?php endif; ?>

        <?php if ($student && !empty($enrollments)): ?>

            <div class="content-box student-section">

                <h2>Enrollment History</h2>

                <p>All recorded enrollment transactions of this student.</p>

                <?php foreach ($enrollments as $enrollment): ?>

                    <?php
                    // GET SUBJECTS FOR THIS ENROLLMENT
                    $subject_stmt = $pdo->prepare("
                        SELECT
                            s.subject_code,
                            s.subject_name,
                            s.units
                        FROM enrollment_subjects es
                        INNER JOIN subjects s
                            ON es.subject_id = s.subject_id
                        WHERE es.enrollment_id = ?
                        ORDER BY s.subject_code ASC
                    ");

                    $subject_stmt->execute([
                        $enrollment["enrollment_id"]
                    ]);

                    $enrolled_subjects =
                        $subject_stmt->fetchAll(PDO::FETCH_ASSOC);
                    ?>

                    <div class="enrollment-card">

                        <h3>
                            Enrollment #<?php
                            echo htmlspecialchars(
                                $enrollment["enrollment_id"]
                            );
                            ?>
                        </h3>

                        <table class="student-info">

                            <tr>
                                <th>Academic Year</th>
                                <td>
                                    <?php echo htmlspecialchars(
                                        $enrollment["academic_year"]
                                    ); ?>
                                </td>
                            </tr>

                            <tr>
                                <th>Semester</th>
                                <td>
                                    <?php echo htmlspecialchars(
                                        $enrollment["semester"]
                                    ); ?>
                                </td>
                            </tr>

                            <tr>
                                <th>Enrollment Status</th>
                                <td>
                                    <span class="status">
                                        <?php echo htmlspecialchars(
                                            $enrollment["status"]
                                        ); ?>
                                    </span>
                                </td>
                            </tr>

                            <tr>
                                <th>Total Units</th>
                                <td>
                                    <?php echo htmlspecialchars(
                                        $enrollment["total_units"]
                                    ); ?>
                                </td>
                            </tr>

                            <tr>
                                <th>Date Enrolled</th>
                                <td>
                                    <?php echo htmlspecialchars(
                                        $enrollment["created_at"]
                                    ); ?>
                                </td>
                            </tr>

                        </table>

                        <h3 class="student-section">
                            Enrolled Subjects
                        </h3>

                        <?php if (!empty($enrolled_subjects)): ?>

                            <table class="subject-table">

                                <thead>
                                    <tr>
                                        <th>Subject Code</th>
                                        <th>Subject Name</th>
                                        <th>Units</th>
                                    </tr>
                                </thead>

                                <tbody>

                                    <?php foreach (
                                        $enrolled_subjects as $subject
                                    ): ?>

                                        <tr>
                                            <td>
                                                <?php echo htmlspecialchars(
                                                    $subject["subject_code"]
                                                ); ?>
                                            </td>

                                            <td>
                                                <?php echo htmlspecialchars(
                                                    $subject["subject_name"]
                                                ); ?>
                                            </td>

                                            <td>
                                                <?php echo htmlspecialchars(
                                                    $subject["units"]
                                                ); ?>
                                            </td>
                                        </tr>

                                    <?php endforeach; ?>

                                </tbody>

                            </table>

                        <?php else: ?>

                            <p class="search-message">
                                No subjects recorded for this enrollment.
                            </p>

                        <?php endif; ?>

                    </div>

                <?php endforeach; ?>

            </div>

        <?php endif; ?>

    </div>
</div>

</body>
</html>

