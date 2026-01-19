<?php
header('Access-Control-Allow-Origin: *');
header('Content-Type: text/plain');

$sn="localhost";
$us="root";
$pass="";
$db="attendance";
$con=mysqli_connect($sn,$us,$pass,$db);

if(!$con) {
    die("error");
}

// Get the date from the request
$date = isset($_GET['date']) ? mysqli_real_escape_string($con, $_GET['date']) : '';

if($date) {
    // Check if attendance for this date already exists
    $check_query = "SELECT date FROM att WHERE date = '$date'";
    $result = mysqli_query($con, $check_query);
    
    if(mysqli_num_rows($result) > 0) {
        echo "exists";
    } else {
        echo "not_exists";
    }
} else {
    echo "error";
}

mysqli_close($con);
?>
