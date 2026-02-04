<?php
include('../dbconnect/dbconnect.php');

$cus_id=$_POST['cus_id'];
$prod_id=$_POST['prod_id'];
$quantity=$_POST['quantity'];
$rate=$_POST['rate'];
$ord_status=$_POST['ord_status'];
$ord_date=$_POST['ord_date'];

$sql="insert into customer_order values(null,'$cus_id','$prod_id','$quantity','$rate','$ord_status','$ord_date')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="customer_order_form.php";
</script>