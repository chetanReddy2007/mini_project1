<?php
header('Access-Control-Allow-Origin: *');
header('Content-Type: application/json');

// Database connection
$conn = new mysqli('localhost', 'root', '', 'attendance');

if ($conn->connect_error) {
    die(json_encode(['error' => 'Connection failed: ' . $conn->connect_error]));
}

// Define all student roll numbers in order
$students = [
    '24711A3305',
    '24711A3309',
    '24711A3310',
    '24711A3316',
    '24711A3319',
    '24711A3323',
    '24711A3326',
    '24711A3333',
    '24711A3335',
    '24711A3339',
    '24711A3340',
    '24711A3342',
    '24711A3345',
    '24711A3347',
    '24711A3349',
    '24711A3351',
    '24711A3352',
    '24711A3356',
    '24711A3360',
    '24711A3361',
    '24711A3362',
    '24711A3363',
    '25715A3301',
    '25715A3304'
];

$percentages = [];

// Get total number of records (days)
$result = $conn->query("SELECT COUNT(*) as total FROM att");
$row = $result->fetch_assoc();
$totalDays = $row['total'];

if ($totalDays == 0) {
    $percentages = array_map(function($roll) {
        return ['roll' => $roll, 'percentage' => 0];
    }, $students);
} else {
    // For each student, calculate their attendance percentage
    foreach ($students as $roll) {
        $query = "SELECT SUM(`$roll`) as presentDays FROM att";
        $result = $conn->query($query);
        
        if ($result) {
            $row = $result->fetch_assoc();
            $presentDays = $row['presentDays'] ?? 0;
            $percentage = ($presentDays / $totalDays) * 100;
            $percentages[] = [
                'roll' => $roll,
                'percentage' => round($percentage, 2)
            ];
        }
    }
}

echo json_encode($percentages);
$conn->close();
?>
