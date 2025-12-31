<?php
  session_start();
  if (empty($_SESSION['user_id'])){
    header("location:../login.php");
  }
?>
<?php include "header3.php"; ?>
<div class="container">
    <div class="row">
        <div class="col-md-12">
        <h1>Data Pemesanan</h1>
           


        <table  class="table table-bordered table-hover" id="data-table">
        <thead>
            <tr>
                <th>Nama</th><th>NoHp/Wa</th>
                <th>Barang</th><th>Jumlah</th>
            </tr> 
        </thead> 
        <tbody>
        <?php

        include "../koneksi.php";
       $user= $_SESSION['user_id'];
        $sql=$koneksi->query("select * from memesan");
        while($row= $sql->fetch_assoc()){
        ?>

            <tr>
                <td><?php echo $row['nama']?></td>
                <td><?php echo $row['no']?></td>
                <td><?php echo $row['barang']?></td>
                <td><?php echo $row['jumlah']?></td>
            </tr>

        <?php    
        }
        ?>
        </tbody>
        </table>
        </div>
    </div>
</div>


<?php include "footer.php";?>