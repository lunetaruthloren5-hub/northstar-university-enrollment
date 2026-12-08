<?php
require_once "auth.php";

require_once "db.php";

// CSRF token
if (empty($_SESSION["csrf_token"])) {
    $_SESSION["csrf_token"] = bin2hex(random_bytes(32));
}

// Display messages
$message = $_SESSION["message"] ?? "";
unset($_SESSION["message"]);

// Get students
$sql = "SELECT * FROM students ORDER BY last_name ASC";
$stmt = $pdo->query($sql);
$students = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Enrolled Students - Northstar University</title>

    <link rel="stylesheet" href="style.css">

    <style>
        .students-table {
            overflow-x: auto;
        }

        .students-table table {
            min-width: 650px;
        }

        .student-id-link {
            color: #315d91;
            font-weight: bold;
            text-decoration: none;
        }

        .student-id-link:hover {
            text-decoration: underline;
        }

        .table-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 22px;
        }

        .total-count {
            color: #718096;
            font-size: 14px;
            margin-bottom: 18px;
        }

        /* ROW ACTIONS */
        .row-actions {
            display: flex;
            align-items: center;
            gap: 6px;
            white-space: nowrap;
        }

        .edit-btn,
        .delete-btn {
            padding: 6px 10px;
            border: none;
            border-radius: 5px;
            color: white;
            font-size: 12px;
            text-decoration: none;
            cursor: pointer;
        }

        .edit-btn {
            background: #315d91;
        }

        .delete-btn {
            background: #dc4c4c;
        }

        .edit-btn:hover {
            background: #24466f;
        }

        .delete-btn:hover {
            background: #b83232;
        }

        .delete-form {
            margin: 0;
        }

        .message {
            padding: 12px;
            margin-bottom: 18px;
            border-radius: 7px;
            background: #e8f5e9;
            color: #256029;
        }

        @media print {
            .sidebar,
            .topbar,
            .table-actions,
            .no-print {
                display: none !important;
            }

            .main-content {
                margin: 0;
            }

            .page-content {
                padding: 0;
            }

            body {
                background: white;
            }

            .content-box {
                box-shadow: none;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <h2>🎓 Northstar University</h2>

    <p class="sidebar-label">WORKSPACE</p>

    <a href="index.php">
        ▦ &nbsp; Dashboard
    </a>

    <a href="enrollment.php">
        ▤ &nbsp; Enrollment
    </a>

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

<!-- MAIN CONTENT -->
<div class="main-content">

    <!-- TOPBAR -->
    <div class="topbar">

        <div class="breadcrumb">
            Dashboard / Enrolled Students
        </div>

        <div class="topbar-right">

            <div class="profile">

                <div class="profile-avatar">
                    S
                </div>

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

    <!-- PAGE CONTENT -->
    <div class="page-content">

        <div class="page-heading">

            <p class="university-name">
                NORTHSTAR UNIVERSITY
            </p>

            <h1>Enrolled Students</h1>

            <p>Manage and view all enrolled student records.</p>

        </div>

        <div class="content-box">

            <div class="table-actions no-print">

                <button onclick="window.print()">
                    Print Students
                </button>

                <a href="export_students.php" class="btn">
                    Export CSV
                </a>

                <a href="export_students_pdf.php" class="btn">
                    Export PDF
                </a>

                <a href="enrollment.php" class="btn">
                    + Add Student
                </a>

            </div>

            <?php if ($message !== ""): ?>
                <div class="message">
                    <?= htmlspecialchars($message); ?>
                </div>
            <?php endif; ?>

            <h2>Student Records</h2>

            <p class="total-count">
                Total students: <?= count($students); ?>
            </p>

            <div class="students-table">

                <table>

                    <thead>
                        <tr>
                            <th>Student ID</th>
                            <th>First Name</th>
                            <th>Last Name</th>
                            <th>Program</th>
                            <th>Year Level</th>
                            <th class="no-print">Actions</th>
                        </tr>
                    </thead>

                    <tbody>

                        <?php if (!empty($students)): ?>

                            <?php foreach ($students as $student): ?>

                                <tr>

                                    <td>
                                        <a
                                            class="student-id-link"
                                            href="student_details.php?id=<?= urlencode($student['student_id']); ?>"
                                        >
                                            <?= htmlspecialchars($student["student_id"]); ?>
                                        </a>
                                    </td>

                                    <td>
                                        <?= htmlspecialchars($student["first_name"]); ?>
                                    </td>

                                    <td>
                                        <?= htmlspecialchars($student["last_name"]); ?>
                                    </td>

                                    <td>
                                        <?= htmlspecialchars($student["program"]); ?>
                                    </td>

                                    <td>
                                        <?= htmlspecialchars($student["year_level"]); ?>
                                    </td>

                                    <!-- ACTIONS -->
                                    <td class="no-print">

                                        <div class="row-actions">

                                            <a
                                                href="edit_student.php?id=<?= urlencode($student['student_id']); ?>"
                                                class="edit-btn"
                                            >
                                                Edit
                                            </a>

                                            <form
                                                action="delete_student.php"
                                                method="POST"
                                                class="delete-form"
                                                onsubmit="return confirm('WARNING: This will permanently delete this student, all enrollment records, and all selected subjects linked to those enrollments. This action cannot be undone. Are you sure you want to continue?');
"
                                            >

                                                <input
                                                    type="hidden"
                                                    name="student_id"
                                                    value="<?= htmlspecialchars($student['student_id'], ENT_QUOTES, 'UTF-8'); ?>"
                                                >

                                                <input
                                                    type="hidden"
                                                    name="csrf_token"
                                                    value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8'); ?>"
                                                >

                                                <button
                                                    type="submit"
                                                    class="delete-btn"
                                                >
                                                    Delete
                                                </button>

                                            </form>

                                        </div>

                                    </td>

                                </tr>

                            <?php endforeach; ?>

                        <?php else: ?>

                            <tr>
                                <td colspan="6">
                                    No students enrolled yet.
                                </td>
                            </tr>

                        <?php endif; ?>

                    </tbody>

                </table>

            </div>

        </div>

    </div>

</div>

</body>
</html>
