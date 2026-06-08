<?php
include "connect.php";

$fullname = $_POST['fullname'];
$email    = $_POST['email'];
$gender   = $_POST['gender'];
$marks    = $_POST['marks'];

// Selection rule
if ($marks >= 50) {
    $status = "SELECTED";
} else {
    $status = "NOT SELECTED";
}

$sql = "INSERT INTO students (fullname, email, gender, marks, status)
        VALUES ('$fullname', '$email', '$gender', '$marks', '$status')";

if (mysqli_query($conn, $sql)) {
    echo "<h3>Registration Successful!</h3>";
    echo "Student Status: <b>$status</b>";
} else {
    echo "Error: " . mysqli_error($conn);
}
?>
