<?php
session_start();
if (!isset($_SESSION['usuario_id']) || $_SESSION['tipo_usuario'] == 'Admin') {
    header('Location: index.php');
    exit();
}

include 'includes/conexion.php';

// Initialize $usuario with default values
$usuario = [
    'nombre' => $_SESSION['nombre'] ?? '',
    'correo' => $_SESSION['correo'] ?? '',
    'foto' => '',
    'descripcion' => ''
];

// Obtener información del perfil
try {
    $stmt = $conn->prepare("SELECT u.*, p.descripcion, p.foto FROM usuarios u LEFT JOIN perfiles p ON u.id = p.usuario_id WHERE u.id = ?");
    $stmt->execute([$_SESSION['usuario_id']]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if ($result) {
        $usuario = array_merge($usuario, $result);
    }
} catch (PDOException $e) {
    // Log error but don't show to user
    error_log("Error en perfil.php: " . $e->getMessage());
}

// Actualizar perfil
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $descripcion = trim($_POST['descripcion']);
    
        try {
            // Manejo de la foto
            $foto = $usuario['foto']; // Mantener la foto existente por defecto
            
            if (isset($_FILES['foto']) && $_FILES['foto']['error'] == 0) {
    $allowed = ['jpg', 'jpeg', 'png'];
    $filename = $_FILES['foto']['name'];
    $ext = strtolower(pathinfo($filename, PATHINFO_EXTENSION));

    if (in_array($ext, $allowed)) {
        $newname = uniqid() . "." . $ext;
        $uploadDir = __DIR__ . '/img/perfiles/';
        $destination = $uploadDir . $newname;

        if (!is_dir($uploadDir)) {
            mkdir($uploadDir, 0777, true);
        }

        if (move_uploaded_file($_FILES['foto']['tmp_name'], $destination)) {
            $foto = $newname;
        }
    }
}


    // Actualizar o insertar en la tabla perfiles
    $stmt = $conn->prepare("INSERT INTO perfiles (usuario_id, descripcion, foto) 
                          VALUES (?, ?, ?) 
                              ON DUPLICATE KEY UPDATE descripcion = ?, foto = ?");
        $stmt->execute([$_SESSION['usuario_id'], $descripcion, $foto, $descripcion, $foto]);
        
        header("Location: perfil.php?actualizado=1");
        exit();
    } catch (PDOException $e) {
        $error = "Error al actualizar el perfil";
    }
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mi Perfil - I.E. Promoción Social</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>
<body>
    <?php include 'includes/header.php'; ?>

    <div class="container" style="margin-top: 100px;">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow">
                    <div class="card-body">
                        <div class="text-center mb-4">
                           <img src="img/perfiles/<?php echo !empty($usuario['foto']) ? htmlspecialchars($usuario['foto']) : 'default.png'; ?>" 
                             alt="Foto de perfil" width="150" height="150">
                            <h3 class="card-title"><?= htmlspecialchars($usuario['nombre']) ?></h3>
                            <p class="text-muted"><?= htmlspecialchars($usuario['correo']) ?></p>
                        </div>

                        <?php if (isset($_GET['actualizado'])): ?>
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                Perfil actualizado exitosamente
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <?php endif; ?>

                        <form method="POST" enctype="multipart/form-data">
                            <div class="mb-3">
                                <label class="form-label">Foto de perfil</label>
                                <input type="file" class="form-control" name="foto" accept="image/*">
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Descripción</label>
                                <textarea class="form-control" name="descripcion" rows="4" 
                                          placeholder="Cuéntanos sobre ti..."><?= htmlspecialchars($usuario['descripcion'] ?? '') ?></textarea>
                            </div>

                            <div class="text-end">
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-save me-2"></i>Guardar cambios
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <?php include 'includes/footer.php'; ?>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
