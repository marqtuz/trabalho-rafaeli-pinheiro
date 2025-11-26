<?php
require "conexao.php";

if (!isset($_GET["id"])) {
    echo "ID não informado.";
    exit;
}

$id = intval($_GET["id"]);

$sql = $pdo->prepare("
    UPDATE contatos 
    SET aprovado = NOT aprovado 
    WHERE id = :id
");
$sql->bindValue(":id", $id);

if ($sql->execute()) {
    echo "Situação do contato atualizada!";
} else {
    echo "Erro ao atualizar.";
}
