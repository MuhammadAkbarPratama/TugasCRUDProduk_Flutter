<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: *");
header('Content-Type: application/json');

include 'koneksi.php';
$data = json_decode(file_get_contents("php://input"), true);

$kode  = isset($data['kode']) ? trim($data['kode']) : '';
$nama  = isset($data['nama']) ? trim($data['nama']) : '';
$harga = $data['harga'] ?? 0;
$foto  = $data['foto'] ?? '';

// CEGAH DATA KOSONG MASUK KE DATABASE
if (empty($kode) || empty($nama)) {
    echo json_encode(['success' => false, 'message' => 'Kode dan Nama tidak boleh kosong']);
    exit;
}

try {
    $sql = "INSERT INTO produk (kode, nama, harga, foto) VALUES (:kode, :nama, :harga, :foto)";
    $stmt = $koneksi->prepare($sql);
    $stmt->execute([':kode' => $kode, ':nama' => $nama, ':harga' => $harga, ':foto' => $foto]);
    echo json_encode(['success' => true]);
} catch (Exception $e) {
    echo json_encode(['success' => false, 'error' => $e->getMessage()]);
}
?>