<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: *");
header('Content-Type: application/json');

include 'koneksi.php';

$data = json_decode(file_get_contents("php://input"), true);

$id    = $data['id'] ?? null;
$nama  = $data['nama'] ?? '';
$kode  = $data['kode'] ?? '';
$harga = $data['harga'] ?? 0;
$foto  = $data['foto'] ?? '';

if (!$id) {
    echo json_encode(['success' => false, 'message' => 'ID tidak ditemukan']);
    exit;
}

try {
    $sql = "UPDATE produk SET nama=:nama, kode=:kode, harga=:harga, foto=:foto WHERE id=:id";
    $stmt = $koneksi->prepare($sql);
    $stmt->execute([
        ':nama'  => $nama,
        ':kode'  => $kode,
        ':harga' => $harga,
        ':foto'  => $foto,
        ':id'    => $id
    ]);

    // Respon sukses meskipun tidak ada baris yang berubah (data tetap sama)
    echo json_encode(['success' => true, 'message' => 'Berhasil diperbarui']);
} catch (PDOException $e) {
    echo json_encode(['success' => false, 'message' => $e->getMessage()]);
}
?>