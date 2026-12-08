<?php
require_once "auth.php";
require_once "db.php";
require_once __DIR__ . "/vendor/autoload.php";

use Dompdf\Dompdf;
use Dompdf\Options;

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

$options = new Options();
$options->set("isRemoteEnabled", false);

$dompdf = new Dompdf($options);

$html = '
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
        }

        h1 {
            text-align: center;
            color: #1e3a5f;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            border: 1px solid #333;
            padding: 12px;
            text-align: left;
        }

        th {
            background-color: #e8eef5;
            width: 35%;
        }
    </style>
</head>
<body>

    <h1>Student Information</h1>

    <table>
        <tr>
            <th>Student ID</th>
            <td>' . htmlspecialchars($student["student_id"]) . '</td>
        </tr>
        <tr>
            <th>First Name</th>
            <td>' . htmlspecialchars($student["first_name"]) . '</td>
        </tr>
        <tr>
            <th>Last Name</th>
            <td>' . htmlspecialchars($student["last_name"]) . '</td>
        </tr>
        <tr>
            <th>Program</th>
            <td>' . htmlspecialchars($student["program"]) . '</td>
        </tr>
        <tr>
            <th>Year Level</th>
            <td>' . htmlspecialchars($student["year_level"]) . '</td>
        </tr>
    </table>

</body>
</html>
';

$dompdf->loadHtml($html);
$dompdf->setPaper("A4", "portrait");
$dompdf->render();

$dompdf->stream(
    "student_" . $student_id . ".pdf",
    ["Attachment" => true]
);

exit;
?>
