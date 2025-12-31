
<?php

include "koneksi.php";
$nama = $koneksi->real_escape_string($_POST['nama']); 
$email = $koneksi->real_escape_string($_POST['email']); 
$no = $koneksi->real_escape_string($_POST['no']); 
$alamat = $koneksi->real_escape_string($_POST['alamat']); 
$pesan = $koneksi->real_escape_string($_POST['pesan']); 



$simpan=$koneksi->query("insert into pesan(nama,email,no,alamat,pesan) 
                        values ('$nama', '$email', '$no','$alamat', '$pesan')");

if($simpan==true){

    header("location:contact.php?pesan=inputBerhasil");
} else{
    echo "Error";
}

?>