<?php
$host = "localhost";
$usuario = "root";
$senha = "";
$banco = "nutri";

try {
    $pdo = new PDO("mysql:host=" . $host . ";dbname=" . $banco, $usuario, $senha);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo "Erro de conexão: " . $e->getMessage();
    exit;
}
