<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sedes - I.E. Promoción Social</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
  <link rel="stylesheet" href="css/sedes.css">
    <style>
  body {
    min-height: 100vh;
    background: #ffffff;
    position: relative;
  }
  
  .hero-section {
    background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
    padding: 80px 0 60px;
    margin-bottom: 60px;
    position: relative;
    overflow: hidden;
  }
  
  .hero-section::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: url('img/I.E.2.jpeg') center center/cover no-repeat;
    opacity: 0.1;
    z-index: 1;
  }
  
  .hero-content {
    position: relative;
    z-index: 2;
  }
  
  .search-container {
    background: #ffffff;
    border: 1px solid #e9ecef;
    border-radius: 20px;
    padding: 30px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    margin-bottom: 50px;
  }
  
  .search-form {
    background: white;
    border-radius: 50px;
    padding: 8px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    border: 2px solid #0984e3;
    transition: all 0.3s ease;
  }
  
  .search-form:focus-within {
    transform: translateY(-2px);
    box-shadow: 0 15px 40px rgba(116, 185, 255, 0.3);
  }
  
  .search-input {
    border: none;
    border-radius: 25px;
    padding: 12px 20px;
    font-size: 16px;
    outline: none;
    width: 100%;
  }
  
  .search-btn {
    background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
    border: none;
    border-radius: 25px;
    padding: 12px 30px;
    color: white;
    font-weight: 600;
    transition: all 0.3s ease;
  }
  
  .search-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(116, 185, 255, 0.4);
  }
  
  .sede-card {
    background: white;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
    transition: all 0.4s ease;
    margin-bottom: 30px;
    border: none;
  }
  
  .sede-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 25px 50px rgba(0, 0, 0, 0.15);
  }
  
  .sede-image {
    height: 250px;
    object-fit: cover;
    transition: all 0.4s ease;
  }
  
  .sede-card:hover .sede-image {
    transform: scale(1.05);
  }
  
  .sede-content {
    padding: 30px;
  }
  
  .sede-title {
    color: #0984e3;
    font-weight: 700;
    font-size: 1.5rem;
    margin-bottom: 15px;
    position: relative;
  }
  
  .sede-title::after {
    content: '';
    position: absolute;
    bottom: -5px;
    left: 0;
    width: 50px;
    height: 3px;
    background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
    border-radius: 2px;
  }
  
  .sede-description {
    color: #666;
    line-height: 1.6;
    font-size: 1rem;
  }
  
  .sede-badge {
    position: absolute;
    top: 15px;
    right: 15px;
    background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
    color: white;
    padding: 8px 15px;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 600;
    z-index: 10;
  }
  
  .stats-section {
    background: #ffffff;
    border: 1px solid #e9ecef;
    border-radius: 20px;
    padding: 40px;
    margin-bottom: 50px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
  }
  
  .stat-item {
    text-align: center;
    padding: 20px;
  }
  
  .stat-number {
    font-size: 2.5rem;
    font-weight: 700;
    color: #0984e3;
    margin-bottom: 10px;
  }
  
  .stat-label {
    color: #666;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 1px;
  }
  
  @media (max-width: 768px) {
    .hero-section {
      padding: 60px 0 40px;
    }
    
    .search-container {
      padding: 20px;
      margin-bottom: 30px;
    }
    
    .sede-content {
      padding: 20px;
    }
    
    .stats-section {
      padding: 30px 20px;
    }
  }
</style>
</head>
<body>

<?php include("includes/header.php"); ?>

<?php include 'includes/conexion.php'; ?>

<div class="hero-section">
  <div class="container">
    <div class="hero-content text-center">
      <h1 class="display-4 text-white fw-bold mb-3">
        <i class="bi bi-building me-3"></i>Nuestras Sedes
      </h1>
      <p class="lead text-white-50 mb-0">
        Descubre nuestras instalaciones educativas distribuidas en Palermo
      </p>
    </div>
  </div>
</div>

<div class="container">

  <!-- Tarjetas de sedes (dinámicas desde la BD) -->
  <div class="row">
    <?php
    try {
        $stmt = $conn->query("SELECT id, nombre, direccion, telefono, descripcion, imagen, tipo FROM sedes ORDER BY nombre ASC");
        $sedes = $stmt->fetchAll(PDO::FETCH_ASSOC);
    } catch (PDOException $e) {
        $sedes = [];
    }

    if (!empty($sedes)):
        foreach ($sedes as $s):
    ?>
    <div class="col-lg-4">
      <div class="sede-card position-relative">
        <?php if (!empty($s['tipo'])): ?>
          <div class="sede-badge"><?= htmlspecialchars($s['tipo']) ?></div>
        <?php endif; ?>
        <img src="img/<?= htmlspecialchars($s['imagen'] ?? '') ?>" class="sede-image w-100" alt="<?= htmlspecialchars($s['nombre']) ?>" onerror="this.src='img/escudo.jpeg'">
        <div class="sede-content">
          <h3 class="sede-title"><?= htmlspecialchars($s['nombre']) ?></h3>
          <p class="sede-description">
            <?php
              $desc = strip_tags($s['descripcion']);
              if (mb_strlen($desc) > 120) {
                echo htmlspecialchars(mb_substr($desc, 0, 120)) . '...';
              } else {
                echo htmlspecialchars($desc);
              }
            ?>
          </p>
          <div class="mt-3">
            <?php if (!empty($s['direccion'])): ?>
              <span class="badge bg-primary me-2"><i class="bi bi-geo-alt me-1"></i><?= htmlspecialchars($s['direccion']) ?></span>
            <?php endif; ?>
            <?php if (!empty($s['telefono'])): ?>
              <span class="badge bg-success me-2"><i class="bi bi-telephone me-1"></i><?= htmlspecialchars($s['telefono']) ?></span>
            <?php endif; ?>
            <br><br>
            <a href="sedes_detalle.php?id=<?= $s['id'] ?>" class="btn btn-outline-primary">Ver más</a>
          </div>
        </div>
      </div>
    </div>
    <?php
        endforeach;
    else:
    ?>
    <div class="col-12 text-center">
      <div class="alert alert-info">No hay sedes registradas. Si eres administrador, ve a <a href="admin.php">Panel Admin</a> para agregar sedes.</div>
    </div>
    <?php endif; ?>
  </div>
</div>

<?php include("includes/footer.php"); ?>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
