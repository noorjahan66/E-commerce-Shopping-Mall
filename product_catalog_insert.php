<?php
include('../dbconnect/dbconnect.php');

$prod_name=$_POST["prod_name"];
$prod_des=$_POST["prod_des"];
$prod_rate=$_POST["prod_rate"];
$prod_img=$_POST["prod_img"];

$sql="insert into product_catalog values(null,'$prod_name','$prod_des','$prod_rate','$prod_img')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="product_catalog_form.php";
</script>