<?php
include('../dbconnect/dbconnect.php');

$ven_id=$_POST["ven_id"];
$pay_no=$_POST["pay_no"];
$amt=$_POST["amt"];
$mop=$_POST["mop"];
$bank_name=$_POST["bank_name"];
$c_dd_no=$_POST["c_dd_no"];
$given_date=$_POST["given_date"];

$sql="insert into vendor_payments values(null,'$ven_id','$pay_no','$amt','$mop','$bank_name','$c_dd_no','$given_date')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="vendor_payments_form.php";
</script>