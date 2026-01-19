<?php
header('Access-Control-Allow-Origin: *');
header('Content-Type: text/plain');

$sn="localhost";
$us="root";
$pass="";
$db="attendance";
$con=mysqli_connect($sn,$us,$pass,$db);

if(!$con) {
    die("Connection error: " . mysqli_error($con));
}

// Get current date in dd/mm/yy format
$current_date = date("d/m/y");

// Build the INSERT query dynamically
$columns = "date";
$values = "'$current_date'";

// Process attendance data from POST request
foreach ($_POST as $roll => $status) {
    // Escape the input to prevent SQL injection
    $status = mysqli_real_escape_string($con, $status);
    $roll = mysqli_real_escape_string($con, $roll);
    
    // Add roll number as column and status as value
    $columns .= ", `$roll`";
    $values .= ", '$status'";
}

// Insert date and all students' status in one query
$query = "INSERT INTO att (" . $columns . ") VALUES (" . $values . ")";

if(mysqli_query($con, $query)) {
    echo "success";
} else {
    echo "error";
}

mysqli_close($con);
?>