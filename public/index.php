<?php
// ============================================================
// public/index.php
// Ponto de entrada público do sistema AtendeLab.
// Carrega o arquivo de rotas que despacha as requisições.
// ============================================================

ini_set('display_errors', 1);
error_reporting(E_ALL);

require_once __DIR__ . '/../routes.php';
