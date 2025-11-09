<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Simbolos Institucionales | I.E. Promoción Social</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100">
<!-- Navbar (incluido desde header.php) -->
<?php include 'includes/header.php'; ?>

<!-- Contenido principal de símbolos -->
<div class="container my-5 py-4">
    <h1 class="fw-bold text-primary mb-4 text-center" style="font-size:2.5rem; letter-spacing:1px; position:relative;">
        <i class="bi bi-shield-check me-2"></i> Símbolos Institucionales
        <span style="display:block; width:80px; height:4px; background: linear-gradient(90deg, #0d6efd 60%, #0dcaf0 100%); margin: 0.5rem auto 0; border-radius:2px;"></span>
    </h1>
    <div class="row g-4">
        <!-- Escudo -->
        <div class="col-md-4">
            <div class="card h-100 shadow-sm">
                <img src="img/escudo.jpeg" class="card-img-top" alt="Escudo Institucional" onerror="this.style.display='none'">
                <div class="card-body">
                    <h5 class="card-title">Escudo</h5>
                    <p class="card-text">El escudo representa la identidad, la historia y los valores de la institución, simbolizando el compromiso y la unidad de toda la comunidad educativa.</p>
                </div>
            </div>
        </div>
        <!-- Bandera -->
        <div class="col-md-4">
            <div class="card h-100 shadow-sm">
                <img src="img/Bandera.jpg" class="card-img-top" alt="Bandera Institucional" onerror="this.style.display='none'">
                <div class="card-body">
                    <h5 class="card-title">Bandera</h5>
                    <p class="card-text mb-2">La bandera institucional es símbolo de orgullo y pertenencia, reflejando los colores y principios que guían a la I.E. Promoción Social.</p>
                    <ul class="list-group list-group-flush small">
                        <li class="list-group-item"><span class="fw-bold text-primary">Azul:</span> Representa la sabiduría, la verdad y el conocimiento.</li>
                        <li class="list-group-item"><span class="fw-bold text-success">Verde:</span> Simboliza la esperanza, la vida y el crecimiento.</li>
                        <li class="list-group-item"><span class="fw-bold text-warning">Amarillo:</span> Expresa la alegría, la luz y la energía de la comunidad educativa.</li>
                    </ul>
                </div>
            </div>
        </div>
        <!-- Himno -->
        <div class="col-md-4">
            <div class="card h-100 shadow-sm">
                <img src="img/himno.jpg" class="card-img-top" alt="Himno Institucional" onerror="this.style.display='none'">
                <div class="card-body">
                    <h5 class="card-title">Himno</h5>
                    <p class="card-text">El himno institucional inspira a la comunidad educativa, promoviendo el respeto, la unión y el sentido de pertenencia a través de su letra y melodía.</p>
                </div>
            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<?php include("includes/footer.php"); ?>

