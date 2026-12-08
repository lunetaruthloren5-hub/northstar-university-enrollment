<?php
require_once "auth.php";
require_once "db.php";

header("Content-Type: text/csv; charset=utf-8");
header("Content-Disposition: attachment; filename=enrolled_students.csv");

$output = fopen("php://output", "w");

// Column headings
fputcsv($output, [
    "Student ID",
    "First Name",
    "Last Name",
    "Program",
    "Year Level"
]);

// Get students from database
$sql = "SELECT * FROM students ORDER BY last_name ASC";
$stmt = $pdo->query($sql);

while ($student = $stmt->fetch(PDO::FETCH_ASSOC)) {
    fputcsv($output, [
        $student["student_id"],
        $student["first_name"],
        $student["last_name"],
        $student["program"],
        $student["year_level"]
    ]);
}

fclose($output);
exit;
?>
