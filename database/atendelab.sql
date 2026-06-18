-- ============================================================
-- AtendeLab - Script do banco de dados
-- Sistema de Controle de Atendimentos Acadêmicos
-- ============================================================

CREATE DATABASE IF NOT EXISTS atendelab
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE atendelab;

-- ------------------------------------------------------------
-- Tabela: usuarios
-- Armazena os usuários que acessam o sistema
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS usuarios (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100)                          NOT NULL,
    email      VARCHAR(100)                          NOT NULL UNIQUE,
    senha      VARCHAR(255)                          NOT NULL,
    perfil     ENUM('admin', 'aluno', 'atendente')   DEFAULT 'atendente',
    status     ENUM('ativo', 'inativo')              DEFAULT 'ativo',
    criado_em  TIMESTAMP                             DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Tabela: pessoas
-- Armazena alunos ou pessoas atendidas
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS pessoas (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100)  NOT NULL,
    email      VARCHAR(100)  UNIQUE,
    telefone   VARCHAR(20),
    matricula  VARCHAR(30)   UNIQUE,
    status     ENUM('ativo', 'inativo') DEFAULT 'ativo',
    criado_em  TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Tabela: tipos_atendimentos
-- Armazena categorias/tipos de atendimento
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS tipos_atendimentos (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    descricao TEXT,
    status    ENUM('ativo', 'inativo') DEFAULT 'ativo',
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Tabela: atendimentos
-- Armazena os registros de atendimento realizados
-- Relacionamentos:
--   atendimentos.usuario_id         -> usuarios.id
--   atendimentos.pessoa_id          -> pessoas.id
--   atendimentos.tipo_atendimento_id -> tipos_atendimentos.id
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS atendimentos (
    id                  INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id          INT  NOT NULL,
    pessoa_id           INT  NOT NULL,
    tipo_atendimento_id INT  NOT NULL,
    descricao           TEXT,
    status              ENUM('aberto', 'em_andamento', 'concluido', 'cancelado') DEFAULT 'aberto',
    criado_em           TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em       TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_atendimento_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id),

    CONSTRAINT fk_atendimento_pessoa
        FOREIGN KEY (pessoa_id) REFERENCES pessoas(id),

    CONSTRAINT fk_atendimento_tipo
        FOREIGN KEY (tipo_atendimento_id) REFERENCES tipos_atendimentos(id)
);

-- ------------------------------------------------------------
-- Usuário administrador inicial
-- Senha: 123456 (hash gerado com password_hash do PHP)
-- ------------------------------------------------------------
INSERT INTO usuarios (nome, email, senha, perfil, status)
VALUES (
    'Administrador',
    'admin@atendelab.com',
    '$2y$10$J9P2kU2BAMZ3TZcuxTsW4e1D/lka8EocYHzvyoOZmCNcWDQz3RuVC',
    'admin',
    'ativo'
);
