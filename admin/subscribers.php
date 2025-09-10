<?php
// admin/subscribers.php
session_start();
if (empty($_SESSION['admin_logged_in'])) { header('Location: login.php'); exit; }
require_once "../config.php";

if (isset($_GET['toggle'])) {
  $id = (int)$_GET['toggle'];
  // flip status
  $conn->query("UPDATE subscribers SET status = IF(status=1,0,1) WHERE id=$id");
  header("Location: subscribers.php");
  exit;
}

$subs = $conn->query("SELECT * FROM subscribers ORDER BY id DESC");
?>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>Subscribers</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<body>
<?php include 'sidebar.php'; ?> 

<div class="content">

<div class="container py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="m-0">👥 Subscribers</h3>
    <a href="subscribers_export.php" class="btn btn-outline-primary"><i class="bi bi-filetype-csv"></i> Export CSV</a>
  </div>

  <div class="card shadow-sm">
    <div class="card-body">
      <div class="table-responsive">
        <table class="table table-striped align-middle">
          <thead class="table-dark">
            <tr>
              <th>ID</th><th>Name</th><th>Email</th><th>Status</th><th>Joined</th><th>Actions</th>
            </tr>
          </thead>
          <tbody>
            <?php while($s=$subs->fetch_assoc()): ?>
              <tr>
                <td><?= (int)$s['id'] ?></td>
                <td><?= htmlspecialchars($s['name'] ?? '') ?></td>
                <td><?= htmlspecialchars($s['email']) ?></td>
                <td>
                  <span class="badge bg-<?= $s['status']?'success':'secondary' ?>">
                    <?= $s['status'] ? 'Active' : 'Inactive' ?>
                  </span>
                </td>
                <td><?= $s['created_at'] ?></td>
                <td>
                  <a class="btn btn-sm btn-warning" 
                     href="?toggle=<?= (int)$s['id'] ?>"
                     onclick="return confirm('Toggle active/inactive?');">
                    <?= $s['status'] ? 'Unsubscribe' : 'Activate' ?>
                  </a>
                </td>
              </tr>
            <?php endwhile; ?>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
</div>
<?php include "../inc/footer.php"; ?>
</body>
</html>
