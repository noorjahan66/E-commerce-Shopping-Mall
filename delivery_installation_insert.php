<?php
include('../dbconnect/dbconnect.php');

$cus_ord_id=$_POST['cus_ord_id'];
$delivery_des=$_POST['delivery_des'];
$delivery_status=$_POST['delivery_status'];
$delivery_date=$_POST['delivery_date'];

$sql="insert into delivery_installation values(null,'$cus_ord_id','$delivery_des','$delivery_status','$delivery_date')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="delivery_installation_form.php";
</script>