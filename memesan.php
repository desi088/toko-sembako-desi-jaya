<?php include "header4.php"; ?>
		<div class="container">
	<div class="row">
	<div class="col-md-8"><!-- Awal Kolom Pertama -->
			<div class="panel panel-default">
				<div class="panel-body">
				<h2 style="text-muted"><span class="glyphicon glyphicon-list"></span>Masukan Data Untuk Memesan</h2>
				<?php 

					if(@$_GET['pesan']=="inputBerhasil"){

					?>
									<div class="alert alert-success">
									Terima kasih, pesan anda sudah terkirim!
									</div>
					<?php

					}

					?>
					<form action="proses-memesan.php" method="post">
						<table class="table table-hover">
							<tr>
								<td>Nama Lengkap
								<input type="text" name="nama" class="form-control input-md" placeholder="Isikan nama anda dengan lengkap" required>
								</td>
							</tr>
							<tr>
								<td>No Hp/Wa
								<input type="no" name="no" class="form-control input-md" placeholder="Isikan No Hp/Wa yang masih aktif" required>
								</td>
							</tr>
							<tr>
								<td>Nama Barang
								<input type="barang" name="barang" class="form-control input-md" placeholder="Isikan Nama Barang Yang Ingin Di Pesan" required>
								</td>
							</tr>
								<tr>
								<td>Jumlah
								<input type="jumlah" name="jumlah" class="form-control input-md" placeholder="Isikan Jumlah Yang Ingin Di Pesan" required>
								</td>
							</tr>
							<tr>
								<td>
								<input type="submit" value="Kirim" class="btn btn-lg btn-info"> 
								<input type="reset" value="Batal" class="btn btn-lg btn-warning">
								</td>
															</tr>
						</table>
					</form>
				</div>
      </div>
			</div>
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
        </div><!-- Akhir Kolom Pertama -->
		</div><!-- Akhir Baris -->
		</div><!--  Akhir Page -->
		
<?php include "footer.php"; ?>