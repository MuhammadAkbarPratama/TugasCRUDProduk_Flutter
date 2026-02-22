<?php
// WAJIB: Agar Flutter Web/Chrome tidak memblokir koneksi
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header('Content-Type: application/json');

include 'koneksi.php';

// Mengambil ID dari parameter URL (?id=...)
$id = isset($_GET['id']) ? intval($_GET['id']) : 0;

if ($id <= 0) {
    echo json_encode(['error' => 'ID tidak valid']);
    exit;
}

try {
    // Kita ambil kolom yang pasti ada saja sesuai foto struktur database kamu
    $stmt = $koneksi->prepare("SELECT id, kode, nama, harga, foto FROM produk WHERE id = :id");
    $stmt->bindParam(':id', $id, PDO::PARAM_INT);
    $stmt->execute();
    $produk = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($produk) {
        echo json_encode($produk);
    } else {
        echo json_encode(['error' => 'Product not found']);
    }

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['error' => $e->getMessage()]);
}
?>