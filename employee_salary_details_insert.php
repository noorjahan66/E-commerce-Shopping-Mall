<?php
include('../dbconnect/dbconnect.php');

$emp_id=$_POST['emp_id'];
$data=$_POST['data'];
$pf=$_POST['pf'];
$year=$_POST['year'];
$month=$_POST['month'];
$given_date=$_POST['given_date'];



$sql="insert into employee_salary_details values(null,'$emp_id','$data','$pf','$year','$month','$given_date')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="employee_salary_details_form.php";
</script>