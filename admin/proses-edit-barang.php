<?php
  session_start();
  if (empty($_SESSION['user_id'])){
    header("location:../login.php");
  }
?>
<?php

include "../koneksi.php";

$id=$_POST['id'];
$nama=$_POST['nama'];
$stok=$_POST['stok'];
$harga=$_POST['harga'];

$ubah=$koneksi->query("update daftar set nama='$nama', stok='$stok', harga='$harga' where id='$id'");

if($ubah==true){

    header("location:tampil-barang.php?pesan=editBerhasil");
} else{
    echo "Error";
}

?>