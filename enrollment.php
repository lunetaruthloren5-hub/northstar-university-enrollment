<?php
require_once "auth.php";

if (isset($_GET["new"])) {
    unset($_SESSION["enrollment_form"]);
    unset($_SESSION["enrollment_step"]);
    header("Location: enrollment.php");
    exit;
}

require_once "db.php";

if (!isset($_SESSION["enrollment_form"])) {
    $_SESSION["enrollment_form"] = [];
}

$data = &$_SESSION["enrollment_form"];
$step = $_SESSION["enrollment_step"] ?? 1;
$error = "";
$success = "";

// GET PROGRAMS
$programs = $pdo->query(
    "SELECT * FROM programs ORDER BY college, program_name"
)->fetchAll(PDO::FETCH_ASSOC);

// HANDLE FORM ACTIONS
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $action = $_POST["action"] ?? "";

    if ($action === "back") {
        $step = max(1, $step - 1);
        $_SESSION["enrollment_step"] = $step;
    }

    elseif ($action === "next") {

        if ($step == 1) {

            $data["student_id"] = trim($_POST["student_id"] ?? "");
            $data["first_name"] = trim($_POST["first_name"] ?? "");
            $data["last_name"] = trim($_POST["last_name"] ?? "");
            $data["email"] = trim($_POST["email"] ?? "");
            $data["phone"] = trim($_POST["phone"] ?? "");
            $data["address"] = trim($_POST["address"] ?? "");

            if (
                $data["student_id"] == "" ||
                $data["first_name"] == "" ||
                $data["last_name"] == ""
            ) {
                $error = "Please complete required fields.";
            }
        }

        elseif ($step == 2) {

            $data["program"] = trim($_POST["program"] ?? "");
            $data["year_level"] = trim($_POST["year_level"] ?? "");
            $data["academic_year"] = trim($_POST["academic_year"] ?? "");
            $data["semester"] = trim($_POST["semester"] ?? "");

            $check_program = $pdo->prepare(
                "SELECT program_code FROM programs WHERE program_code = ?"
            );

            $check_program->execute([$data["program"]]);

            if (!$check_program->fetch()) {
                $error = "Please select a valid program.";
            }

            elseif (
                !in_array($data["year_level"], ["1", "2", "3", "4"]) ||
                !in_array($data["semester"], ["1st", "2nd", "Summer"]) ||
                $data["academic_year"] == ""
            ) {
                $error = "Please complete academic information.";
            }

            else {
                unset($data["selected_subjects"]);
            }
        }

        elseif ($step == 3) {

            $ids = array_unique(array_map(
                "intval",
                $_POST["selected_subjects"] ?? []
            ));

            $ids = array_filter($ids, fn($id) => $id > 0);

            if (empty($ids)) {
                $error = "Please select at least one subject.";
            } else {

                $placeholders = implode(",", array_fill(0, count($ids), "?"));

                $check = $pdo->prepare(
                    "SELECT subject_id FROM subjects
                     WHERE subject_id IN ($placeholders)
                     AND program = ?
                     AND year_level = ?
                     AND semester = ?"
                );

                $check->execute(array_merge($ids, [
                    $data["program"],
                    $data["year_level"],
                    $data["semester"]
                ]));

                $valid_ids = $check->fetchAll(PDO::FETCH_COLUMN);

                if (count($valid_ids) != count($ids)) {
                    $error = "Some selected subjects are not valid for your program.";
                } else {
                    $data["selected_subjects"] = $ids;
                }
            }
        }

        if ($error == "") {
            $step++;
            $_SESSION["enrollment_step"] = $step;
        }
    }

    elseif ($action === "submit" && $step == 4) {

        try {

            $pdo->beginTransaction();

            // CHECK DUPLICATE ENROLLMENT
            $duplicate = $pdo->prepare(
                "SELECT enrollment_id FROM enrollments
                 WHERE student_id = ?
                 AND academic_year = ?
                 AND semester = ?
                 LIMIT 1"
            );

            $duplicate->execute([
                $data["student_id"],
                $data["academic_year"],
                $data["semester"]
            ]);

            if ($duplicate->fetch()) {
                throw new Exception(
                    "This student is already enrolled for this academic year and semester."
                );
            }

            // VALIDATE SELECTED SUBJECTS AGAIN
            $ids = array_unique(array_map(
                "intval",
                $data["selected_subjects"] ?? []
            ));

            if (empty($ids)) {
                throw new Exception("Please select subjects first.");
            }

            $placeholders = implode(",", array_fill(0, count($ids), "?"));

            $get_subject = $pdo->prepare(
                "SELECT subject_id, units FROM subjects
                 WHERE subject_id IN ($placeholders)
                 AND program = ?
                 AND year_level = ?
                 AND semester = ?"
            );

            $get_subject->execute(array_merge($ids, [
                $data["program"],
                $data["year_level"],
                $data["semester"]
            ]));

            $valid_subjects = $get_subject->fetchAll(PDO::FETCH_ASSOC);

            if (count($valid_subjects) != count($ids)) {
                throw new Exception("Invalid subject selection.");
            }

            // CHECK STUDENT
            $check = $pdo->prepare(
                "SELECT student_id FROM students WHERE student_id = ?"
            );

            $check->execute([$data["student_id"]]);

            if ($check->fetch()) {

                $stmt = $pdo->prepare(
                    "UPDATE students SET
                     first_name=?, last_name=?, program=?,
                     year_level=?, email=?, phone=?, address=?
                     WHERE student_id=?"
                );

                $stmt->execute([
                    $data["first_name"],
                    $data["last_name"],
                    $data["program"],
                    $data["year_level"],
                    $data["email"],
                    $data["phone"],
                    $data["address"],
                    $data["student_id"]
                ]);

            } else {

                $stmt = $pdo->prepare(
                    "INSERT INTO students
                     (student_id, first_name, last_name, program,
                      year_level, email, phone, address)
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
                );

                $stmt->execute([
                    $data["student_id"],
                    $data["first_name"],
                    $data["last_name"],
                    $data["program"],
                    $data["year_level"],
                    $data["email"],
                    $data["phone"],
                    $data["address"]
                ]);
            }

            // CREATE ENROLLMENT
            $stmt = $pdo->prepare(
                "INSERT INTO enrollments
                 (student_id, academic_year, semester, total_units, status)
                 VALUES (?, ?, ?, 0, 'Pending')"
            );

            $stmt->execute([
                $data["student_id"],
                $data["academic_year"],
                $data["semester"]
            ]);

            $enrollment_id = $pdo->lastInsertId();

            // SAVE SELECTED SUBJECTS
            $total_units = 0;

            $save_subject = $pdo->prepare(
                "INSERT INTO enrollment_subjects
                 (enrollment_id, subject_id)
                 VALUES (?, ?)"
            );

            foreach ($valid_subjects as $subject) {

                $total_units += $subject["units"];

                $save_subject->execute([
                    $enrollment_id,
                    $subject["subject_id"]
                ]);
            }

            // UPDATE TOTAL UNITS
            $update = $pdo->prepare(
                "UPDATE enrollments
                 SET total_units = ?
                 WHERE enrollment_id = ?"
            );

            $update->execute([$total_units, $enrollment_id]);

            $pdo->commit();

            $success = "Enrollment submitted successfully!";
            $step = 5;
            $_SESSION["enrollment_step"] = 5;

        } catch (Exception $e) {

            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }

            $error = $e->getMessage();
        }
    }
}

// GET SUBJECTS BASED ON SELECTED ACADEMIC INFORMATION
$subjects = [];

if (
    !empty($data["program"]) &&
    !empty($data["year_level"]) &&
    !empty($data["semester"])
) {

    $stmt = $pdo->prepare(
        "SELECT * FROM subjects
         WHERE program = ?
         AND year_level = ?
         AND semester = ?
         ORDER BY subject_code ASC"
    );

    $stmt->execute([
        $data["program"],
        $data["year_level"],
        $data["semester"]
    ]);

    $subjects = $stmt->fetchAll(PDO::FETCH_ASSOC);
}

// GET SELECTED SUBJECTS FOR REVIEW
$selected_subjects = [];
$total_units = 0;

if (!empty($data["selected_subjects"])) {

    $ids = array_unique(array_map(
        "intval",
        $data["selected_subjects"]
    ));

    $placeholders = implode(",", array_fill(0, count($ids), "?"));

    $stmt = $pdo->prepare(
        "SELECT * FROM subjects
         WHERE subject_id IN ($placeholders)
         ORDER BY subject_code"
    );

    $stmt->execute($ids);

    $selected_subjects = $stmt->fetchAll(PDO::FETCH_ASSOC);

    foreach ($selected_subjects as $subject) {
        $total_units += $subject["units"];
    }
}

// GET PROGRAM NAME
$program_name = "";

foreach ($programs as $program) {
    if (($data["program"] ?? "") == $program["program_code"]) {
        $program_name = $program["program_name"];
        break;
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Enrollment - Northstar University</title>

<link rel="stylesheet" href="style.css">

<style>
.steps {
    display: flex;
    gap: 10px;
    margin-bottom: 28px;
}

.step {
    flex: 1;
    text-align: center;
    padding: 13px 5px;
    border-bottom: 3px solid #e0e5ec;
    color: #8290a1;
    font-size: 12px;
}

.step.active {
    color: #315d91;
    border-color: #315d91;
    font-weight: bold;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 0 20px;
}

.field label {
    display: block;
    font-size: 13px;
    font-weight: bold;
    color: #263548;
}

.subject-choice {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 14px;
    border: 1px solid #e0e5ec;
    border-radius: 8px;
    margin-bottom: 10px;
    font-size: 14px;
    cursor: pointer;
}

.subject-choice input {
    width: auto;
    margin: 0;
}

.subject-choice:hover {
    border-color: #315d91;
    background: #f7faff;
}

.subject-search {
    margin-bottom: 18px;
}

.subject-search input {
    width: 100%;
}

.subject-total {
    padding: 15px;
    background: #f0f5fb;
    border-radius: 8px;
    margin-top: 18px;
    font-weight: bold;
    color: #244b78;
}

.actions {
    display: flex;
    justify-content: space-between;
    margin-top: 25px;
}

.review-item {
    padding: 12px 0;
    border-bottom: 1px solid #edf0f4;
    font-size: 14px;
}

.error {
    background: #fff0f0;
    color: #b91c1c;
    padding: 13px;
    border-radius: 8px;
    margin-bottom: 20px;
}

.success-message {
    background: #e8f7ed;
    color: #166534;
    padding: 20px;
    border-radius: 10px;
}

@media (max-width: 600px) {
    .form-grid {
        grid-template-columns: 1fr;
    }

    .steps {
        flex-wrap: wrap;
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

    <a href="enrollment.php" class="active">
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

<div class="main-content">


    <!-- TOPBAR -->
    <div class="topbar">
        <div class="breadcrumb">
            Dashboard / Enrollment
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

    <!-- PAGE CONTENT -->
    <div class="page-content">

        <div class="page-heading">
            <p class="university-name">
                NORTHSTAR UNIVERSITY
            </p>

            <h1>Student Enrollment</h1>

            <p>Complete the steps to enroll a student.</p>
        </div>

        <div class="content-box">

            <!-- STEPS -->
            <div class="steps">

                <?php
                $labels = [
                    "Student",
                    "Academic",
                    "Subjects",
                    "Review",
                    "Submit"
                ];

                foreach ($labels as $i => $label):
                ?>

                    <div class="step <?= ($step == $i + 1) ? 'active' : '' ?>">
                        <?= $i + 1 ?>. <?= $label ?>
                    </div>

                <?php endforeach; ?>

            </div>

            <?php if ($error): ?>

                <div class="error">
                    <?= htmlspecialchars($error) ?>
                </div>

            <?php endif; ?>

            <!-- SUCCESS -->
            <?php if ($step == 5): ?>

                <div class="success-message">

                    <h2>
                        <?= htmlspecialchars($success ?: "Enrollment submitted successfully!") ?>
                    </h2>

                    <p>Your enrollment record has been saved.</p>

                </div>

                <br>

                <a href="enrollment.php?new=1" class="btn">
                    + New Enrollment
                </a>

                <a href="enrolled_students.php" class="btn">
                    View Enrolled Students
                </a>

            <?php else: ?>

            <form method="POST">

                <!-- STEP 1 -->
                <?php if ($step == 1): ?>

                    <h2>1. Student Information</h2><br>

                    <div class="form-grid">

                        <?php
                        $fields = [
                            "student_id" => "Student ID *",
                            "first_name" => "First Name *",
                            "last_name" => "Last Name *",
                            "email" => "Email",
                            "phone" => "Phone",
                            "address" => "Address"
                        ];

                        foreach ($fields as $name => $label):
                        ?>

                            <div class="field">

                                <label><?= $label ?></label>

                                <input
                                    name="<?= $name ?>"
                                    value="<?= htmlspecialchars($data[$name] ?? '') ?>"
                                    <?= in_array($name, ["student_id", "first_name", "last_name"]) ? "required" : "" ?>
                                >

                            </div>

                        <?php endforeach; ?>

                    </div>

                <!-- STEP 2 -->
                <?php elseif ($step == 2): ?>

                    <h2>2. Academic Information</h2><br>

                    <div class="form-grid">

                        <div class="field">

                            <label>Program *</label>

                            <select name="program" required>

                                <option value="">Select Program</option>

                                <?php
                                $current_college = "";

                                foreach ($programs as $program):

                                    if ($current_college != $program["college"]):

                                        if ($current_college != "") {
                                            echo "</optgroup>";
                                        }

                                        $current_college = $program["college"];

                                        echo '<optgroup label="' .
                                            htmlspecialchars($current_college) .
                                            '">';

                                    endif;
                                ?>

                                    <option
                                        value="<?= htmlspecialchars($program["program_code"]) ?>"
                                        <?= ($data["program"] ?? "") == $program["program_code"] ? "selected" : "" ?>
                                    >
                                        <?= htmlspecialchars($program["program_name"]) ?>
                                    </option>

                                <?php endforeach; ?>

                                <?php if ($current_college != ""): ?>
                                    </optgroup>
                                <?php endif; ?>

                            </select>

                        </div>

                        <div class="field">

                            <label>Year Level *</label>

                            <select name="year_level" required>

                                <option value="">Select Year</option>

                                <?php foreach ([1, 2, 3, 4] as $year): ?>

                                    <option
                                        value="<?= $year ?>"
                                        <?= ($data["year_level"] ?? "") == $year ? "selected" : "" ?>
                                    >
                                        Year <?= $year ?>
                                    </option>

                                <?php endforeach; ?>

                            </select>

                        </div>

                        <div class="field">

                            <label>Academic Year *</label>

                            <input
                                name="academic_year"
                                placeholder="2026-2027"
                                value="<?= htmlspecialchars($data["academic_year"] ?? "") ?>"
                                required
                            >

                        </div>

                        <div class="field">

                            <label>Semester *</label>

                            <select name="semester" required>

                                <option value="">Select Semester</option>

                                <?php foreach ([
                                    "1st" => "1st Semester",
                                    "2nd" => "2nd Semester",
                                    "Summer" => "Summer"
                                ] as $value => $label): ?>

                                    <option
                                        value="<?= $value ?>"
                                        <?= ($data["semester"] ?? "") == $value ? "selected" : "" ?>
                                    >
                                        <?= $label ?>
                                    </option>

                                <?php endforeach; ?>

                            </select>

                        </div>

                    </div>

                

                <!-- STEP 3 -->
                <?php elseif ($step == 3): ?>

                    <h2>3. Subject Selection</h2><br>

                    <p>
                        Program:
                        <strong><?= htmlspecialchars($program_name) ?></strong>
                    </p>

                    <p>
                        Year <?= htmlspecialchars($data["year_level"] ?? "") ?>
                        |
                        <?= htmlspecialchars($data["semester"] ?? "") ?> Semester
                    </p>

                    <br>

                    <div class="subject-search">
                        <input
                            type="text"
                            id="subjectSearch"
                            placeholder="Search subject code or subject name..."
                        >
                    </div>

                    <?php if (empty($subjects)): ?>

                        <p>No subjects available for this program, year level, and semester.</p>

                    <?php else: ?>

                        <div id="subjectList">

                            <?php foreach ($subjects as $subject): ?>

                                <label
                                    class="subject-choice"
                                    data-search="<?= htmlspecialchars(strtolower($subject["subject_code"] . " " . $subject["subject_name"])) ?>"
                                >

                                    <input
                                        type="checkbox"
                                        name="selected_subjects[]"
                                        value="<?= $subject["subject_id"] ?>"
                                        data-units="<?= $subject["units"] ?>"
                                        <?= in_array(
                                            $subject["subject_id"],
                                            $data["selected_subjects"] ?? []
                                        ) ? "checked" : "" ?>
                                    >

                                    <span>
                                        <strong>
                                            <?= htmlspecialchars($subject["subject_code"]) ?>
                                        </strong>

                                        - <?= htmlspecialchars($subject["subject_name"]) ?>

                                        (<?= $subject["units"] ?> units)
                                    </span>

                                </label>

                            <?php endforeach; ?>

                        </div>

                        <div class="subject-total">

                            Selected Subjects:
                            <span id="selectedCount">0</span>

                            |

                            Total Units:
                            <span id="totalUnits">0</span>

                        </div>

                    <?php endif; ?>

                <!-- STEP 4 -->
                <?php elseif ($step == 4): ?>

                    <h2>4. Review Enrollment</h2><br>

                    <div class="review-item">
                        <strong>Student Name:</strong>
                        <?= htmlspecialchars(($data["first_name"] ?? "") . " " . ($data["last_name"] ?? "")) ?>
                    </div>

                    <div class="review-item">
                        <strong>Student ID:</strong>
                        <?= htmlspecialchars($data["student_id"] ?? "") ?>
                    </div>

                    <div class="review-item">
                        <strong>Program:</strong>
                        <?= htmlspecialchars($program_name) ?>
                    </div>

                    <div class="review-item">
                        <strong>Year Level:</strong>
                        <?= htmlspecialchars($data["year_level"] ?? "") ?>
                    </div>

                    <div class="review-item">
                        <strong>Academic Year:</strong>
                        <?= htmlspecialchars($data["academic_year"] ?? "") ?>
                    </div>

                    <div class="review-item">
                        <strong>Semester:</strong>
                        <?= htmlspecialchars($data["semester"] ?? "") ?>
                    </div>

                    <br>

                    <h3>Selected Subjects</h3><br>

                    <?php foreach ($selected_subjects as $subject): ?>

                        <div class="review-item">

                            <?= htmlspecialchars($subject["subject_code"]) ?>

                            - <?= htmlspecialchars($subject["subject_name"]) ?>

                            (<?= $subject["units"] ?> units)

                        </div>

                    <?php endforeach; ?>

                    <br>

                    <h3>Total Units: <?= $total_units ?></h3>

                <?php endif; ?>

                <!-- NAVIGATION BUTTONS -->
                <div class="actions">

                    <?php if ($step > 1): ?>

                        <button type="submit" name="action" value="back">
                            Back
                        </button>

                    <?php else: ?>

                        <span></span>

                    <?php endif; ?>

                    <?php if ($step == 4): ?>

                        <button type="submit" name="action" value="submit">
                            Submit Enrollment
                        </button>

                    <?php else: ?>

                        <button type="submit" name="action" value="next">
                            Next
                        </button>

                    <?php endif; ?>

                </div>

            </form>

            <?php endif; ?>

        </div>
    </div>
</div>

<script>

const searchInput = document.getElementById("subjectSearch");

if (searchInput) {

    const subjectChoices = document.querySelectorAll(".subject-choice");

    const checkboxes = document.querySelectorAll(
        '.subject-choice input[type="checkbox"]'
    );

    const countDisplay = document.getElementById("selectedCount");
    const unitsDisplay = document.getElementById("totalUnits");

    function updateSubjectTotal() {

        let count = 0;
        let units = 0;

        checkboxes.forEach(function(box) {

            if (box.checked) {
                count++;
                units += Number(box.dataset.units);
            }

        });

        if (countDisplay && unitsDisplay) {
            countDisplay.textContent = count;
            unitsDisplay.textContent = units;
        }
    }

    searchInput.addEventListener("input", function() {

        const keyword = this.value.toLowerCase();

        subjectChoices.forEach(function(item) {

            const searchText = item.dataset.search;

            item.style.display = searchText.includes(keyword)
                ? "flex"
                : "none";

        });

    });

    checkboxes.forEach(function(box) {
        box.addEventListener("change", updateSubjectTotal);
    });

    updateSubjectTotal();
}

</script>

</body>
</html>


                                    