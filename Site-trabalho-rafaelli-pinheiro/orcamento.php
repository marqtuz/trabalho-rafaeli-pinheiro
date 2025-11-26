<?php
header("Content-Type: application/json; charset=UTF-8");

// Conexão com banco
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "nutri";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die(json_encode(["erro" => "Erro na conexão: " . $conn->connect_error]));
}

// MÉTODO GET LISTAR
if ($_SERVER['REQUEST_METHOD'] === 'GET') {

    $sql = "SELECT * FROM orcamentos ORDER BY id DESC";
    $result = $conn->query($sql);

    $lista = [];

    while ($row = $result->fetch_assoc()) {
        $lista[] = $row;
    }

    echo json_encode($lista, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
    exit;
}

// MÉTODO POST → INSERIR
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    // Lê os dados enviados em JSON
    $input = file_get_contents("php://input");
    $dados = json_decode($input, true);

    if (!$dados) {
        echo json_encode(["erro" => "Nenhum dado recebido."]);
        exit;
    }

    $sql = $conn->prepare("INSERT INTO orcamentos 
        (nome, email, telefone, endereco, cidade, uf, data_consulta, observacoes)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)");

    $sql->bind_param(
        "ssssssss",
        $dados['nome'],
        $dados['email'],
        $dados['telefone'],
        $dados['endereco'],
        $dados['cidade'],
        $dados['uf'],
        $dados['data'],
        $dados['observacoes']
    );

    if ($sql->execute()) {
        echo json_encode(["mensagem" => "Orçamento enviado com sucesso!"]);
    } else {
        echo json_encode(["erro" => "Erro ao salvar: " . $conn->error]);
    }

    $conn->close();
    exit;
}

// Método inválido
echo json_encode(["erro" => "Método não suportado."]);
?>
