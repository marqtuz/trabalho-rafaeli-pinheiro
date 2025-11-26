<?php
header("Content-Type: application/json");

require "conexao.php";

$dados = json_decode(file_get_contents("php://input"), true);

$id = $dados["id"];
$aprovado = $dados["aprovado"];

try {
    $sql = $pdo->prepare("
        UPDATE orcamentos 
        SET aprovado = :aprovado 
        WHERE id = :id
    ");

    $sql->execute([
        ":aprovado" => $aprovado,
        ":id" => $id
    ]);

    echo "Status atualizado com sucesso!";
} 
catch (Exception $e) {
    echo "Erro ao atualizar: " . $e->getMessage();
}
