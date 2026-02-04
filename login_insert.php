<?php
include('../dbconnect/dbconnect.php');

$user_name=$_POST["user_name"];
$psw=$_POST["psw"];
$type=$_POST["type"];
$security_que=$_POST["security_que"];
$security_ans=$_POST["security_ans"];
$status=$_POST["status"];

 $sql="insert into login values(null,'$user_name','$psw','$type','$security_que','$security_ans','$status')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="login_form.php";
</script>