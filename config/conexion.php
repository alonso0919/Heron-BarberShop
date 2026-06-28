<?php
require_once __DIR__ . '/env.php';

$host = (string) env_value('DB_HOST', 'localhost');
$port = (int) env_value('DB_PORT', '3306');
$user = (string) env_value('DB_USER', 'root');
$password = (string) env_value('DB_PASSWORD', '');
$database = (string) env_value('DB_NAME', 'heron');

$conn = new mysqli($host, $user, $password, $database, $port);
if ($conn->connect_error) {
    error_log('Error de conexión a la base de datos: ' . $conn->connect_error);
    http_response_code(500);
    exit('No fue posible conectar con la base de datos. Revisa tu archivo .env.');
}
$conn->set_charset('utf8mb4');

function getServicios(mysqli $conn, bool $destacados = false): array {
    $sql = "SELECT * FROM servicios WHERE activo = 1";
    if ($destacados) {
        $sql .= " AND destacado = 1";
    }
    $sql .= " ORDER BY categoria, nombre";

    $result = $conn->query($sql);
    $servicios = [];
    if ($result && $result->num_rows > 0) {
        while ($row = $result->fetch_assoc()) {
            $servicios[] = $row;
        }
    }
    return $servicios;
}


function getServicioById(mysqli $conn, int $id): ?array {
    $sql = "SELECT * FROM servicios WHERE id_servicio = ? LIMIT 1";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $id);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    return $row ?: null;
}


function getServiciosPorCategoria(mysqli $conn): array {
    $servicios = getServicios($conn, false);
    $grupos = [];
    foreach ($servicios as $s) {
        $cat = $s['categoria'] ?? 'Otros';
        if (!isset($grupos[$cat])) $grupos[$cat] = [];
        $grupos[$cat][] = $s;
    }
    return $grupos;
}
