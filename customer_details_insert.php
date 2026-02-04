<?php
include('../dbconnect/dbconnect.php');

$cus_name=$_POST["cus_name"];
$cus_add=$_POST["cus_add"];
$pincode=$_POST["pincode"];
$city=$_POST["city"];
$email_id=$_POST["email_id"];
$contact_no=$_POST["contact_no"];

 $sql="insert into customer_details values(null,'$cus_name','$cus_add','$pincode','$city','$email_id','$contact_no')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="customer_detailsform.php";
</script>