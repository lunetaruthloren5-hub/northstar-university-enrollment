<?php
require_once "auth.php";
require_once "db.php";

$message = "";
$error = "";

// ADD SUBJECT
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $subject_code = trim($_POST["subject_code"] ?? "");
    $subject_name = trim($_POST["subject_name"] ?? "");
    $units = (int)($_POST["units"] ?? 0);
    $program = trim($_POST["program"] ?? "");
    $year_level = $_POST["year_level"] ?? "";
    $semester = $_POST["semester"] ?? "";

    if ($subject_code === "" || $subject_name === "" || $units <= 0) {
        $error = "Please complete the required fields.";
    } else {
        try {
            $stmt = $pdo->prepare(
                "INSERT INTO subjects
                (subject_code, subject_name, units, program, year_level, semester)
                VALUES (?, ?, ?, ?, ?, ?)"
            );

            $stmt->execute([
                $subject_code,
                $subject_name,
                $units,
                $program !== "" ? $program : null,
                $year_level !== "" ? $year_level : null,
                $semester !== "" ? $semester : null
            ]);

            $message = "Subject added successfully!";

        } catch (PDOException $e) {
            $error = "Unable to add subject. Check if the subject code already exists.";
        }
    }
}

// GET SUBJECTS
$subjects = $pdo->query(
    "SELECT * FROM subjects ORDER BY subject_code ASC"
)->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Subject Catalog - Northstar University</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="sidebar">

    <h2>🎓 Northstar University</h2>

    <p class="sidebar-label">WORKSPACE</p>

    <a href="index.php">▦ &nbsp; Dashboard</a>
    <a href="enrollment.php">▤ &nbsp; Enrollment</a>
    <a href="enrolled_students.php">▣ &nbsp; Enrolled Students</a>
    <a href="search_student.php">⌕ &nbsp; Search Student</a>
    <a href="subject_catalog.php" class="active">▤ &nbsp; Subject Catalog</a>

</div>

<div class="main-content">

    <div class="topbar">
        <div class="breadcrumb">
            Subject Catalog
        </div>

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

    <div class="page-content">

        <div class="page-heading">
            <p class="university-name">NORTHSTAR UNIVERSITY</p>
            <h1>Subject Catalog</h1>
        </div>

        <?php if ($message !== ""): ?>
            <p style="color:green;">
                <?php echo htmlspecialchars($message); ?>
            </p>
        <?php endif; ?>

        <?php if ($error !== ""): ?>
            <p style="color:red;">
                <?php echo htmlspecialchars($error); ?>
            </p>
        <?php endif; ?>

        <!-- ADD SUBJECT FORM -->
        <div class="content-box">

            <h2>Add New Subject</h2>

            <form method="POST">

                <label>Subject Code *</label>
                <input type="text" name="subject_code"
                       placeholder="Example: IT101" required>

                <label>Subject Name *</label>
                <input type="text" name="subject_name"
                       placeholder="Enter subject name" required>

                <label>Units *</label>
                <input type="number" name="units"
                       min="1" placeholder="Example: 3" required>

                <label>Program</label>
                <input type="text" name="program"
                       placeholder="Example: BSIT">

                <label>Year Level</label>
                <select name="year_level">
                    <option value="">All Year Levels</option>
                    <option value="1">1st Year</option>
                    <option value="2">2nd Year</option>
                    <option value="3">3rd Year</option>
                    <option value="4">4th Year</option>
                </select>

                <label>Semester</label>
                <select name="semester">
                    <option value="">All Semesters</option>
                    <option value="1st Semester">1st Semester</option>
                    <option value="2nd Semester">2nd Semester</option>
                    <option value="Summer">Summer</option>
                </select>

                <br><br>

                <button type="submit" class="btn">
                    + Add Subject
                </button>

            </form>

        </div>

        <!-- SUBJECT LIST -->
        <div class="content-box">

            <h2>Available Subjects</h2>

            <div class="table-wrapper">

                <table>
                    <thead>
                        <tr>
                            <th>Subject Code</th>
                            <th>Subject Name</th>
                            <th>Units</th>
                            <th>Program</th>
                            <th>Year Level</th>
                            <th>Semester</th>
                        </tr>
                    </thead>

                    <tbody>

                    <?php if (!empty($subjects)): ?>

                        <?php foreach ($subjects as $subject): ?>
                            <tr>
                                <td><?php echo htmlspecialchars($subject["subject_code"]); ?></td>
                                <td><?php echo htmlspecialchars($subject["subject_name"]); ?></td>
                                <td><?php echo htmlspecialchars((string)$subject["units"]); ?></td>
                                <td><?php echo htmlspecialchars($subject["program"] ?? "All"); ?></td>
                                <td><?php echo htmlspecialchars($subject["year_level"] ?? "All"); ?></td>
                                <td><?php echo htmlspecialchars($subject["semester"] ?? "All"); ?></td>
                            </tr>
                        <?php endforeach; ?>

                    <?php else: ?>

                        <tr>
                            <td colspan="6">No subjects added yet.</td>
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
