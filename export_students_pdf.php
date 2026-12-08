<?php
require_once "auth.php";
require_once "db.php";
require_once __DIR__ . "/vendor/autoload.php";

use Dompdf\Dompdf;
use Dompdf\Options;

$sql = "SELECT * FROM students ORDER BY last_name ASC";
$stmt = $pdo->query($sql);
$students = $stmt->fetchAll(PDO::FETCH_ASSOC);

$options = new Options();
$options->set("isHtml5ParserEnabled", true);

$dompdf = new Dompdf($options);

$html = '
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <style>
        body {
            font-family: DejaVu Sans, sans-serif;
            font-size: 12px;
        }
        h1 {
            text-align: center;
            color: #1e3a5f;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th {
            background-color: #1e3a5f;
            color: white;
        }
        th, td {
            border: 1px solid #333;
            padding: 8px;
            text-align: left;
        }
    </style>
</head>
<body>
    <h1>Enrolled Students</h1>
    <p>Total students: ' . count($students) . '</p>
    <table>
        <tr>
            <th>Student ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Program</th>
            <th>Year Level</th>
        </tr>';

foreach ($students as $student) {
    $html .= '
        <tr>
            <td>' . htmlspecialchars($student["student_id"]) . '</td>
            <td>' . htmlspecialchars($student["first_name"]) . '</td>
            <td>' . htmlspecialchars($student["last_name"]) . '</td>
            <td>' . htmlspecialchars($student["program"]) . '</td>
            <td>' . htmlspecialchars($student["year_level"]) . '</td>
        </tr>';
}

$html .= '
    </table>
</body>
</html>';

$dompdf->loadHtml($html);
$dompdf->setPaper("A4", "landscape");
$dompdf->render();

$dompdf->stream("enrolled_students.pdf", [
    "Attachment" => true
]);

exit;
?>
