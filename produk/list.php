<?php
// Izinkan Flutter Web (Chrome) mengakses API ini
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: *");
header('Content-Type: application/json');

include 'koneksi.php';

try {
    $stmt = $koneksi->prepare("SELECT * FROM produk ORDER BY id DESC");
    $stmt->execute();
    $produk = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    echo json_encode($produk);

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['error' => $e->getMessage()]);
}
?>