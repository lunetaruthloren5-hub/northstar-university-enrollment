<?php
require_once "auth.php";
require_once "db.php";

if (!isset($_GET["id"]) || empty($_GET["id"])) {
    die("Student ID is required.");
}

$student_id = trim($_GET["id"]);

$sql = "SELECT * FROM students WHERE student_id = ?";
$stmt = $pdo->prepare($sql);
$stmt->execute([$student_id]);

$student = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$student) {
    die("Student not found.");
}

header("Content-Type: text/csv; charset=UTF-8");
header(
    "Content-Disposition: attachment; filename=student_" .
    $student_id . ".csv"
);

$output = fopen("php://output", "w");

fputcsv($output, [
    "Student ID",
    "First Name",
    "Last Name",
    "Program",
    "Year Level"
]);

fputcsv($output, [
    $student["student_id"],
    $student["first_name"],
    $student["last_name"],
    $student["program"],
    $student["year_level"]
]);

fclose($output);
exit;
?>
