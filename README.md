# AtendeLab

Sistema de Controle de Atendimentos Acadêmicos desenvolvido na disciplina de Fábrica de Software.

## Tecnologias utilizadas

- PHP 8.x
- MySQL
- phpMyAdmin
- HTML
- CSS
- Bootstrap
- Git e GitHub

## Funcionalidades previstas

- Página pública
- Login
- Dashboard
- Cadastro de pessoas atendidas
- Cadastro de tipos de atendimento
- Registro de atendimentos
- Relatórios

## Como executar localmente

1. Clonar o repositório.
2. Colocar a pasta no `htdocs` do XAMPP.
3. Iniciar Apache e MySQL no painel do XAMPP.
4. Criar o banco `atendelab` no phpMyAdmin.
5. Importar o script `database/atendelab.sql`.
6. Acessar `http://localhost/atendelab/public/`

## Rotas disponíveis (Aula 02)

| Método | URL | Descrição |
|--------|-----|-----------|
| GET | `?controller=usuarios&action=listar` | Lista todos os usuários |
| GET | `?controller=usuarios&action=buscar&id=1` | Busca usuário por ID |
| POST | `?controller=usuarios&action=criar` | Cadastra novo usuário |
| POST | `?controller=usuarios&action=atualizar` | Atualiza usuário existente |
| POST | `?controller=usuarios&action=excluir` | Exclui usuário por ID |

## Perfis válidos

- `admin`
- `atendente`
- `aluno`
