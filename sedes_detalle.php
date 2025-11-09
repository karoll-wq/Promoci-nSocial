<?php
session_start();
include 'includes/conexion.php';

if (!isset($_GET['id'])) {
    header('Location: sedes.php');
    exit();
}
$id = (int)$_GET['id'];

try {
    $stmt = $conn->prepare("SELECT * FROM sedes WHERE id = ?");
    $stmt->execute([$id]);
    $sede = $stmt->fetch(PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    $sede = null;
}

if (!$sede) {
    header('Location: sedes.php'); exit();
}

// Traer profesores de la sede
try {
    $stmt = $conn->prepare("SELECT id, nombre, educacion, edad, telefono, horario, foto, rol FROM personal WHERE sede_id = ? ORDER BY rol, nombre");
    $stmt->execute([$id]);
    $profesores = $stmt->fetchAll(PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    $profesores = [];
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?= htmlspecialchars($sede['nombre']) ?> - Sede</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="css/style.css" rel="stylesheet">
  <link href="css/notifications.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    .sede-hero { 
      background: linear-gradient(120deg,#0d6efd88 60%,#0d6efd33 100%); 
      padding:40px 0; 
    }
    .profesor-card {
      transition: all 0.3s ease;
    }
    .profesor-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 8px 32px rgba(0,0,0,0.13) !important;
    }
    .profesor-img {
      width: 120px;
      height: 120px;
      object-fit: cover;
      object-position: top center;
      border-radius: 50%;
      box-shadow: 0 2px 8px rgba(0,0,0,0.08);
      margin: 0 auto;
    }
  </style>
</head>
<body>
<?php include 'includes/header.php'; ?>

<section class="sede-hero text-white text-center" style="padding-top:120px;">
  <div class="container">
    <h1 class="display-5 fw-bold"><?= htmlspecialchars($sede['nombre']) ?></h1>
    <?php if (!empty($sede['direccion'])): ?><p class="mb-0"><i class="bi bi-geo-alt-fill"></i> <?= htmlspecialchars($sede['direccion']) ?></p><?php endif; ?>
    <?php if (!empty($sede['telefono'])): ?><p class="mb-0"><i class="bi bi-telephone-fill"></i> <?= htmlspecialchars($sede['telefono']) ?></p><?php endif; ?>
  </div>
</section>

<div class="container my-5">
  <div class="row">
    <div class="col-lg-8">
      <div class="card mb-4">
        <div class="row g-0">
          <div class="col-md-4">
            <?php if ($sede['imagen']): ?><img src="img/<?= htmlspecialchars($sede['imagen']) ?>" class="img-fluid" style="height:100%; object-fit:cover;" alt="<?= htmlspecialchars($sede['nombre']) ?>" onerror="this.src='img/escudo.jpeg'"/><?php endif; ?>
          </div>
          <div class="col-md-8">
            <div class="card-body">
              <h4 class="card-title">Sobre la sede</h4>
              <p class="card-text"><?= nl2br(htmlspecialchars($sede['descripcion'])) ?></p>
            </div>
          </div>
        </div>
      </div>

      <h4 class="mb-3">Personal asignado</h4>
      <?php if (!empty($profesores)): ?>
        <div class="row g-4">
          <?php foreach ($profesores as $p): ?>
            <div class="col-sm-12 col-md-4">
              <div class="profesor-card shadow-sm rounded-4 p-3 mb-4 bg-white position-relative h-100">
                <?php if ($p['foto']): ?>
                  <img src="img/<?= htmlspecialchars($p['foto']) ?>" class="profesor-img mx-auto mt-3" alt="<?= htmlspecialchars($p['nombre']) ?>" onerror="this.src='img/escudo.jpeg'">
                <?php endif; ?>
                <div class="text-center mt-2 mb-1">
                  <span class="profesor-nombre fw-bold" style="font-size:1.25rem; letter-spacing:0.5px; color:#222;">
                    <?= htmlspecialchars($p['nombre']) ?>
                  </span>
                  <div class="profesor-educacion text-secondary mb-1" style="font-size:1rem;">
                    <?= htmlspecialchars($p['educacion']) ?>
                  </div>
                </div>
                <div class="text-center mb-3">
                  <span class="badge bg-primary mb-2"><?= htmlspecialchars($p['rol']) ?></span>
                </div>
                <div class="text-center mb-2">
                  <span class="d-block text-muted mb-1" style="font-size:0.98rem;">
                    <i class="bi bi-telephone me-1"></i><?= htmlspecialchars($p['telefono']) ?>
                  </span>
                  <span class="d-block text-muted mb-1" style="font-size:0.98rem;">
                    <i class="bi bi-calendar me-1"></i><?= htmlspecialchars($p['horario']) ?>
                  </span>
                  <?php if ($p['edad']): ?>
                    <span class="d-block text-muted" style="font-size:0.98rem;">
                      <i class="bi bi-person me-1"></i><?= htmlspecialchars($p['edad']) ?> años
                    </span>
                  <?php endif; ?>
                </div>
                <?php if (isset($_SESSION['tipo_usuario']) && $_SESSION['tipo_usuario'] === 'Admin'): ?>
                  <div class="d-flex justify-content-center mt-3">
                    <a href="editar_personal.php?id=<?= $p['id'] ?>" class="btn btn-outline-warning">Editar</a>
                  </div>
                <?php endif; ?>
              </div>
            </div>
          <?php endforeach; ?>
        </div>
      <?php else: ?>
        <div class="alert alert-info">No hay personal asignado a esta sede.</div>
      <?php endif; ?>
    </div>

    <div class="col-lg-4">
      <div class="card p-3 mb-4">
        <h5>Detalles</h5>
        <p class="mb-1"><strong>Dirección:</strong><br><?= htmlspecialchars($sede['direccion']) ?></p>
        <p class="mb-1"><strong>Teléfono:</strong><br><?= htmlspecialchars($sede['telefono']) ?></p>
        <p class="mb-1"><strong>Tipo:</strong><br><?= htmlspecialchars($sede['tipo']) ?></p>
        <?php if (isset($_SESSION['tipo_usuario']) && $_SESSION['tipo_usuario'] === 'Admin'): ?>
          <a href="editar_sede.php?id=<?= $sede['id'] ?>" class="btn btn-sm btn-warning mt-2">Editar Sede</a>
        <?php endif; ?>
      </div>
    </div>
  </div>
</div>

<?php include 'includes/footer.php'; ?>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
