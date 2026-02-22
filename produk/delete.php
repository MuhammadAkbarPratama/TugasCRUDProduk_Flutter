<?php
header('Content-Type: application/json');
require_once "koneksi.php";

// Mengambil ID dari parameter URL (?id=...)
if (!isset($_GET['id'])) {
    echo json_encode([
        "status" => "error",
        "message" => "ID tidak dikirim"
    ]);
    exit;
}

$id = intval($_GET['id']);

try {
    // 1. Cek dulu apakah data dengan ID tersebut ada
    $check = $koneksi->prepare("SELECT id FROM produk WHERE id = ?");
    $check->execute([$id]);
    
    if ($check->rowCount() > 0) {
        // 2. Jika ada, langsung hapus baris datanya
        // Tidak perlu unlink() karena foto hanya berupa link teks di database
        $sql = "DELETE FROM produk WHERE id = ?";
        $stmt = $koneksi->prepare($sql);
        $hapus = $stmt->execute([$id]);

        if ($hapus) {
            echo json_encode([
                "status" => "success",
                "message" => "Data berhasil dihapus"
            ]);
        } else {
            echo json_encode([
                "status" => "error",
                "message" => "Gagal menghapus data di database"
            ]);
        }
    } else {
        echo json_encode([
            "status" => "error",
            "message" => "Data tidak ditemukan"
        ]);
    }

} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        "status" => "error",
        "message" => "Database error: " . $e->getMessage()
    ]);
}
?>