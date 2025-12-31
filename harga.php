<?php include "header4.php"; ?>
        
        <!-- Awal Page -->
        <div class="container">
        <!-- Awal baris -->
        <div class="row">
            <div class="col-md-8"><!-- Awal Kolom Pertama -->
            <div class="panel panel-default">
                <div class="panel-body">
                <h2 class="text-muted"><span class="glyphicon glyphicon-list"></span> Daftar Harga</h2>
                    <table class="table table-bordered table-hover" id="data-table">
                        <thead>
                        <tr>
                            <th>No</th>
                            <th>Nama Barang</th>
                             <th>Stok Barang</th>
                            <th>Harga Barang</th>
                           
                            <th>Pesan</th>
                        </tr>
                        </thead>
                        <?php

                        include "konek.php";
                        $sql=$koneksi->query("select * from daftar");

                        while($row= $sql->fetch_assoc()){
                        ?>
                        <tr>
                            <td><?php echo $row['id']?></td>
                            <td><?php echo $row['nama']?></td>
                            <td><?php echo $row['stok']?></td>
                            <td><?php echo $row['harga']?></td>
                            <td><a href="memesan.php">
                    <button class="btn btn-xs btn-danger">Pesan</button></a></td>
                        </tr>
                        <?php } ?>
                        </table>
                </div>
      </div>
            </div><!-- Akhir Kolom Pertama -->
            
            <div class="col-md-4"><!-- Awal kolom kedua -->
            <div class="panel panel-default">
                <div class="panel-body">
                <h3 style="text-muted"><span class="glyphicon glyphicon-tasks"></span>PROMO MINYAK GORENG</h3>
               
               <center><img src="images/gambar2.jpeg" class="img-thumbnail img-responsive"></center> 
                 <h4>PROMO SPESIAL!
Minyak Goreng hanya Rp 15.500/liter!
Beli sekarang dan hemat lebih banyak!
Stok terbatas, buruan datang ke Toko Sembako Desi Jaya! </h4>
                </div>
            </div>
        </div><!-- Akhir Kolom Kedua -->
        </div><!-- Akhir Baris -->
        </div><!--  Akhir Page -->
        <?php include "footer.php";?>