<?php
// ============================================================
// routes.php
// Roteamento simples do AtendeLab.
// Aula 03: adiciona autenticação e preserva o CRUD de usuários.
// ============================================================

require_once __DIR__ . '/app/Controllers/AuthController.php';
require_once __DIR__ . '/app/Controllers/UsuariosController.php';
require_once __DIR__ . '/app/Middleware/auth.php';

// Define controller e action por query string.
// Padrão: controller=auth, action=login (abre o login direto).
$controller = $_GET['controller'] ?? 'auth';
$action     = $_GET['action']     ?? 'login';

switch ($controller) {

    // ---- Autenticação ----
    case 'auth':
        $authController = new AuthController();

        switch ($action) {
            case 'login':
                $authController->exibirLogin();
                break;

            case 'entrar':
                $authController->entrar();
                break;

            case 'dashboard':
                $authController->dashboard();
                break;

            case 'logout':
                $authController->logout();
                break;

            default:
                http_response_code(404);
                echo 'Acao de autenticacao nao encontrada.';
                break;
        }
        break;

    // ---- CRUD de usuários (protegido) ----
    case 'usuarios':
        // Exige autenticação antes de qualquer ação de usuários.
        exigirAutenticacao();
        $usuariosController = new UsuariosController();

        switch ($action) {
            case 'listar':
                $usuariosController->listar();
                break;

            case 'buscar':
                $usuariosController->buscarPorId();
                break;

            case 'criar':
                $usuariosController->criar();
                break;

            case 'atualizar':
                $usuariosController->atualizar();
                break;

            case 'excluir':
                $usuariosController->excluir();
                break;

            default:
                http_response_code(404);
                echo 'Acao de usuarios nao encontrada.';
                break;
        }
        break;

    // ---- Controller não encontrado ----
    default:
        http_response_code(404);
        echo 'Controller nao encontrado.';
        break;
}
