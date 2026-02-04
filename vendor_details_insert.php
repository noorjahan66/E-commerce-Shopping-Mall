<?php
include('../dbconnect/dbconnect.php');

$ven_name=$_POST["ven_name"];
$ven_city=$_POST["ven_city"];
$ven_add=$_POST["ven_add"];
$ven_contact=$_POST["ven_contact"];
$email_id=$_POST["email_id"];


$sql="insert into vendor_details values(null,'$ven_name','$ven_city','$ven_add','$ven_contact','$email_id')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="vendor_details_form.php";
</script>