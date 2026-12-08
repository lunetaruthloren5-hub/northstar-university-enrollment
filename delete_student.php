<?php
require_once "auth.php";

require_once "db.php";

// Only allow POST requests
if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    header("Location: enrolled_students.php");
    exit;
}

// Check CSRF token
$token = $_POST["csrf_token"] ?? "";

if (
    empty($_SESSION["csrf_token"]) ||
    !hash_equals($_SESSION["csrf_token"], $token)
) {
    $_SESSION["message"] = "Invalid request. Please try again.";
    header("Location: enrolled_students.php");
    exit;
}

// Get Student ID
$student_id = trim($_POST["student_id"] ?? "");

if ($student_id === "") {
    $_SESSION["message"] = "Invalid student record.";
    header("Location: enrolled_students.php");
    exit;
}

try {
    $pdo->beginTransaction();

    // Check if student exists and lock the record
    $check = $pdo->prepare("
        SELECT student_id
        FROM students
        WHERE student_id = ?
        FOR UPDATE
    ");
    $check->execute([$student_id]);

    $student = $check->fetch(PDO::FETCH_ASSOC);

    if (!$student) {
        $pdo->rollBack();
        $_SESSION["message"] = "Student record not found.";
    } else {

        // 1. Delete selected subjects linked to this student's enrollments
        $deleteSubjects = $pdo->prepare("
            DELETE es
            FROM enrollment_subjects AS es
            INNER JOIN enrollments AS e
                ON es.enrollment_id = e.enrollment_id
            WHERE e.student_id = ?
        ");
        $deleteSubjects->execute([$student_id]);

        // 2. Delete all enrollment records of this student
        $deleteEnrollments = $pdo->prepare("
            DELETE FROM enrollments
            WHERE student_id = ?
        ");
        $deleteEnrollments->execute([$student_id]);

        // 3. Delete the student profile
        $deleteStudent = $pdo->prepare("
            DELETE FROM students
            WHERE student_id = ?
        ");
        $deleteStudent->execute([$student_id]);

        // Save all changes
        $pdo->commit();

        $_SESSION["message"] =
            "Student and all associated enrollment records deleted successfully.";
    }

} catch (PDOException $e) {

    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    $_SESSION["message"] =
        "Unable to delete this student. No changes were saved. Please check the database relationships.";
}

header("Location: enrolled_students.php");
exit;
?>
