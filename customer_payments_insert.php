<?php
include('../dbconnect/dbconnect.php');

$cus_ord_id=$_POST['cus_ord_id'];
$total_amt=$_POST['total_amt'];
$status=$_POST['status'];
$date=$_POST['date'];
$tranc_id=$_POST['tranc_id'];

$sql="insert into customer_payments values(null,'$cus_ord_id','$total_amt','$status','$date','$tranc_id')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="customer_payments_form.php";
</script>