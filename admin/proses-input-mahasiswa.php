<?php
  session_start();
  if (empty($_SESSION['user_id'])){
    header("location:../login.php");
  }
?>
<?php

$nama=$_POST['nama'];
$harga=$_POST['harga'];

include "../koneksi.php";

$simpan=$koneksi->query("insert into daftar(nama,harga) 
                        values ( '$nama', '$harga')");

if($simpan==true){

    header("location:tampil-mahasiswa.php?pesan=inputBerhasil");
} else{
    echo "Error";
}




?>