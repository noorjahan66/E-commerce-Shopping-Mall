<?php
include('../dbconnect/dbconnect.php');

$prod_id=$_POST["prod_id"];
$install_des=$_POST["install_des"];
$install_charges=$_POST["install_charges"];


$sql="insert into installation values(null,'$prod_id','$install_des','$install_charges')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="installation_form.php";
</script>