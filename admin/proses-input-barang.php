<?php
  session_start();
  if (empty($_SESSION['user_id'])){
    header("location:../login.php");
  }
?>
<?php

$nama=$_POST['nama'];
$stok=$_POST['stok'];
$harga=$_POST['harga'];

include "../koneksi.php";

$simpan=$koneksi->query("insert into daftar(nama,stok,harga) 
                        values ( '$nama','$stok',  '$harga')");

if($simpan==true){

    header("location:tampil-barang.php?pesan=inputBerhasil");
} else{
    echo "Error";
}




?>