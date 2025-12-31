<?php
  session_start();
  if (empty($_SESSION['user_id'])){
    header("location:../login.php");
  }
?>
<?php include "header.php";?>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <form action="proses-input-barang.php" method="POST">
                    <div class="form-group">
                        <label for="nama">Nama Barang</label>
                        <input type="text" name="nama" class="form-control">
                    </div>
                    <div class="form-group">
                        <label for="stok">Stok Barang</label>
                        <select name="stok" class="form-control" required>
                      <option value="Tersedia">Tersedia</option>
                      <option value="Kosong">Kosong</option>
                    </select>
                    </div>
                    <div class="form-group">
                        <label for="harga">Harga barang</label>
                       <input type="text" name="harga" class="form-control">
                    </div>

                    <input type="submit" name="kirim" value="SIMPAN" class="btn btn-info">
                    <input type="reset" name="kosongkan" value="Kosongkan" class="btn btn-danger">
                </form>
            </div>
        </div>
    </div>
<?php include "footer.php";?>