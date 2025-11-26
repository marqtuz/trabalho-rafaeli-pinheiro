<?php
header("Content-Type: application/json");

//CONEXÃO COM BANCO
$host = "localhost";
$usuario = "root";
$senha = "";
$banco = "nutri";

$conn = new mysqli($host, $usuario, $senha, $banco);

if ($conn->connect_error) {
    echo json_encode(["status" => "erro", "msg" => "Falha na conexão"]);
    exit;
}

// LISTAR CONTATOS (GET)
if ($_SERVER["REQUEST_METHOD"] === "GET") {

    $sql = "SELECT * FROM contatos ORDER BY id DESC";
    $resultado = $conn->query($sql);

    $contatos = [];

    while ($row = $resultado->fetch_assoc()) {
        $contatos[] = $row;
    }

    echo json_encode($contatos);
    exit;
}

// SALVAR CONTATO
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $input = json_decode(file_get_contents("php://input"), true);

    $nome = $input["nome"] ?? "";
    $email = $input["email"] ?? "";
    $mensagem = $input["mensagem"] ?? "";

    if (empty($nome) || empty($email) || empty($mensagem)) {
        echo json_encode(["status" => "erro", "msg" => "Campos vazios"]);
        exit;
    }

    $stmt = $conn->prepare("INSERT INTO contatos (nome, email, mensagem) VALUES (?, ?, ?)");
    $stmt->bind_param("sss", $nome, $email, $mensagem);

    if ($stmt->execute()) {
        echo json_encode(["status" => "ok"]);
    } else {
        echo json_encode(["status" => "erro", "msg" => "Erro ao salvar"]);
    }

    $stmt->close();
    $conn->close();
    exit;
}

?>
