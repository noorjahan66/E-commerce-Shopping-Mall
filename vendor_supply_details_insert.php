<?php
include('../dbconnect/dbconnect.php');

$ven_id=$_POST["ven_id"];
$pur_id=$_POST["pur_id"];
$quantity=$_POST["quantity"];
$pur_rate=$_POST["pur_rate"];
$sup_date=$_POST["sup_date"];
$status=$_POST["status"];

 $sql="insert into vendor_supply_details values(null,'$ven_id','$pur_id','$quantity','$pur_rate','$sup_date','$status')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="vendor_supply_details_form.php";
</script>