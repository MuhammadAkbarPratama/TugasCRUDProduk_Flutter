<?php
header('Access-Control-Allow-Origin: *');

$host = "localhost";
$user = "root";
$pass = "";
$database = "db_produk";

$koneksi = new PDO("mysql:host=$host;dbname=$database", $user, $pass);
$koneksi->setAttribute(PDO::ATTR_EMULATE_PREPARES, false);
$koneksi->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
?>