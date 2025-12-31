
<?php

include "koneksi.php";
$nama = $koneksi->real_escape_string($_POST['nama']); 
$no = $koneksi->real_escape_string($_POST['no']); 
$barang = $koneksi->real_escape_string($_POST['barang']); 
$jumlah = $koneksi->real_escape_string($_POST['jumlah']); 



$simpan=$koneksi->query("insert into memesan(nama,no,barang,jumlah) 
                        values ('$nama', '$no','$barang', '$jumlah')");

if($simpan==true){

    header("location:memesan.php?pesan=inputBerhasil");
} else{
    echo "Error";
}

?>