<?php
ob_start();
session_start();


include "koneksi.php"; 
?>

<div class="container">
  <div class="page-inner">
    <div class="page-header">
      <h3 class="fw-bold mb-3">Profil Pengguna</h3>
      <ul class="breadcrumbs mb-3">
        <li class="nav-home">
          <a href="index.php">
            <i class="icon-home"></i>
          </a>
        </li>
        <li class="separator">
          <i class="icon-arrow-right"></i>
        </li>
        <li class="nav-item">
          <a href="#">Profil</a>
        </li>
      </ul>
    </div>

    <div class="row justify-content-center">
      <div class="col-md-6">
        <div class="card">
          <div class="card-header">
            <div class="card-title">Informasi Pengguna</div>
          </div>
          <div class="card-body">
            <div class="text-center mb-4">
              <i class="fas fa-user-circle fa-5x"></i>
            </div>
            <table class="table table-borderless">
              <tr>
                <th>Nama</th>
                <td><?= htmlspecialchars($_SESSION['user']['nama_user']) ?></td>
              </tr>
              <tr>
                <th>Email</th>
                <td><?= htmlspecialchars($_SESSION['user']['email']) ?></td>
              </tr>
              <tr>
                <th>Password</th>
                <td><?= htmlspecialchars($_SESSION['user']['password']) ?></td>
              </tr>
              <tr>
                <th>Role</th>
                <td><?= $_SESSION['role'] ?></td>
              </tr>
              <tr>
                <th>Telepon</th>
                <td><?= htmlspecialchars($_SESSION['user']['no_hp']) ?></td>
              </tr>
            </table>
            <div class="text-center mt-4">
              <a href="index.php" class="btn btn-primary">Kembali</a>
               <a href="profile.php" class="btn btn-warning me-2">Edit Profil</a>
              <a href="ubahpassword.php" class="btn btn-secondary me-2">Ubah Password</a>
            </div>
          </div>
        </div>
      </div>
    </div>

  </div>
</div>

<?php
$content = ob_get_clean();
ob_start();
?>
<!-- Tambahkan JavaScript khusus jika perlu -->
<?php
$script = ob_get_clean();
include 'layout.php';
renderLayout($content, $script);
