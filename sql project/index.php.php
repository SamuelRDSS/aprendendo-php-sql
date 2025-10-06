<?php
$servername = "localhost"; 
$username = "usuario";
$password = "senha"; 
$dbname = "CREATE TABLE autores ("; 

// Criar conexão
$conn = new mysqli($CREATE TABLE autores (, $usuario, $senha, $dbname);

// Verificar conexão
if ($conn->connect_error) {
    die("Conexão falhou: " . $conn->connect_error);
}

// Consultar autores
$sql_autores = "SELECT * FROM autores";
$result_autores = $conn->query($sql_autores);

// Consultar livros
$sql_livros = "SELECT l.titulo, a.nome FROM livros l JOIN autores a ON l.autor_id = a.id";
$result_livros = $conn->query($sql_livros);
?>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Autores e Livros</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
        }
        th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <h1>Autores</h1>
    <table>
        <tr>
            <th>ID</th>
            <th>Nome</th>
            <th>Nacionalidade</th>
        </tr>
        <?php
        if ($result_autores->num_rows > 0) {
            // Saída de cada linha
            while($row = $result_autores->fetch_assoc()) {
                echo "<tr><td>" . $row["id"] . "</td><td>" . $row["nome"] . "</td><td>" . $row["nacionalidade"] . "</td></tr>";
            }
        } else {
            echo "<tr><td colspan='3'>Nenhum autor encontrado</td></tr>";
        }
        ?>
    </table>

    <h1>Livros</h1>
    <table>
        <tr>
            <th>Título</th>
            <th>Autor</th>
        </tr>
        <?php
        if ($result_livros->num_rows > 0) {
            // Saída de cada linha
            while($row = $result_livros->fetch_assoc()) {
                echo "<tr><td>" . $row["titulo"] . "</td><td>" . $row["nome"] . "</td></tr>";
            }
        } else {
            echo "<tr><td colspan='2'>Nenhum livro encontrado</td></tr>";
        }
        ?>
    </table>

    <?php
    // Fechar conexão
    $conn->close();
    ?>
</body>
</html>
