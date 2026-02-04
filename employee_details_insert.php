<?php
include('../dbconnect/dbconnect.php');

$emp_name=$_POST['emp_name'];
$destination=$_POST['destination'];
$dob=$_POST['dob'];
$gender=$_POST['gender'];
$qualification=$_POST['qualification'];
$doj=$_POST['doj'];
$basic_salary=$_POST['basic_salary'];



$sql="insert into employee_details values(null,'$emp_name','$destination','$dob','$gender','$qualification','$doj',$basic_salary)";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="employee_details_form.php";
</script>