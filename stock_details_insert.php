<?php
include('../dbconnect/dbconnect.php');

$prod_id=$_POST["prod_id"];
$stock=$_POST["stock"];

$sql="insert into stock_details values(null,'$prod_id','$stock')";
mysqli_query($conn,$sql);

?>
<script>
alert('Value Inserted....');
document.location="stock_details_form.php";
</script>