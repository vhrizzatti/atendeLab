<?php
// public/teste-conexao.php
// Arquivo temporário para validar a conexão com o banco.
// Pode ser removido após os testes.

ini_set('display_errors', 1);
error_reporting(E_ALL);

require_once __DIR__ . '/../config/database.php';

echo 'Conexão com o banco realizada com sucesso!';
