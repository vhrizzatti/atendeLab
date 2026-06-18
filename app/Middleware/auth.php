<?php
// ============================================================
// app/Middleware/auth.php
// Funções reutilizáveis para controle de acesso e sessão.
// ============================================================

// Inicia a sessão apenas uma vez.
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// ----------------------------------------------------------
// Verifica se existe um usuário autenticado na sessão.
// ----------------------------------------------------------
function usuarioAutenticado(): bool
{
    return isset($_SESSION['usuario'])
        && is_array($_SESSION['usuario']);
}

// ----------------------------------------------------------
// Bloqueia o acesso e redireciona para o login
// quando o usuário não estiver autenticado.
// ----------------------------------------------------------
function exigirAutenticacao(): void
{
    if (!usuarioAutenticado()) {
        $_SESSION['mensagem'] = 'Faca login para acessar a area restrita.';

        header('Location: ?controller=auth&action=login');
        exit;
    }
}

// ----------------------------------------------------------
// Retorna os dados do usuário autenticado ou null.
// ----------------------------------------------------------
function usuarioAtual(): ?array
{
    return $_SESSION['usuario'] ?? null;
}
