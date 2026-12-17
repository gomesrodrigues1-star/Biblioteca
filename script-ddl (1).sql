-- =====================================================
-- SCRIPT DDL: ESTRUTURA DO BANCO DE DADOS (8 TABELAS)
-- Contexto: Modulo de Biblioteca / Suporte
-- =====================================================

DROP DATABASE IF EXISTS BibliotecaDB;
CREATE DATABASE BibliotecaDB;
USE BibliotecaDB;

-- =====================================================
-- TABELAS PAI (Criadas antes das tabelas filhas)
-- =====================================================

-- 1. TABELA USUARIO (Original mantida)
CREATE TABLE Usuario (
    idusuario INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(125) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    CPF VARCHAR(14) NOT NULL UNIQUE,
    Matricula VARCHAR(20) NOT NULL UNIQUE,
    Endereco VARCHAR(255),
    Telefone VARCHAR(20),
    Senha VARCHAR(255) NOT NULL, 
    TipoUsuario VARCHAR(45) NOT NULL DEFAULT 'Aluno',
    DataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. TABELA CATEGORIA
CREATE TABLE Categoria (
    idCategoria INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    NomeCategoria VARCHAR(60) NOT NULL UNIQUE,
    Descricao VARCHAR(150) NOT NULL,
    CorredorLocalizacao VARCHAR(20) NOT NULL
);

-- 3. TABELA BIBLIOTECARIO
CREATE TABLE Bibliotecario (
    idBibliotecario INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(125) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Turno VARCHAR(30) NOT NULL DEFAULT 'Matutino',
    DataAdmissao DATE NOT NULL
);

-- =====================================================
-- TABELAS FILHAS (Com Chaves Estrangeiras explicitas)
-- =====================================================

-- 4. TABELA LIVRO (Original mantida + vinculo com Categoria)
CREATE TABLE Livro (
    idLivro INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Titulo VARCHAR(150) NOT NULL,
    Autor VARCHAR(100) NOT NULL,
    StatusLivro VARCHAR(45) NOT NULL DEFAULT 'Disponivel',
    idCategoria INT UNSIGNED NOT NULL,

    CONSTRAINT fk_categoria_livro
        FOREIGN KEY (idCategoria)
        REFERENCES Categoria(idCategoria)
);

-- 5. TABELA RESERVA (8a tabela - fluxo natural antes do emprestimo)
CREATE TABLE Reserva (
    idReserva INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    DataReserva DATE NOT NULL,
    DataExpiracao DATE NOT NULL,
    StatusReserva VARCHAR(30) NOT NULL DEFAULT 'Ativa',
    idusuario INT UNSIGNED NOT NULL,
    idLivro INT UNSIGNED NOT NULL,

    CONSTRAINT fk_usuario_reserva
        FOREIGN KEY (idusuario)
        REFERENCES Usuario(idusuario),

    CONSTRAINT fk_livro_reserva
        FOREIGN KEY (idLivro)
        REFERENCES Livro(idLivro)
);

-- 6. TABELA EMPRESTIMO (Original mantida + vinculo com Bibliotecario)
CREATE TABLE Emprestimo (
    idEmprestimo INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    DataEmprestimo DATE NOT NULL,
    DataDevolucao DATE,
    idusuario INT UNSIGNED NOT NULL,
    idLivro INT UNSIGNED NOT NULL,
    idBibliotecario INT UNSIGNED NOT NULL,

    CONSTRAINT fk_usuario_emprestimo
        FOREIGN KEY (idusuario)
        REFERENCES Usuario(idusuario),

    CONSTRAINT fk_livro_emprestimo
        FOREIGN KEY (idLivro)
        REFERENCES Livro(idLivro),

    CONSTRAINT fk_bibliotecario_emprestimo
        FOREIGN KEY (idBibliotecario)
        REFERENCES Bibliotecario(idBibliotecario)
);

-- 7. TABELA MULTA
CREATE TABLE Multa (
    idMulta INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Valor DECIMAL(10, 2) NOT NULL CHECK (Valor > 0),
    StatusPagamento VARCHAR(30) NOT NULL DEFAULT 'Pendente',
    DataGeracao DATE NOT NULL,
    idEmprestimo INT UNSIGNED NOT NULL,

    CONSTRAINT fk_emprestimo_multa
        FOREIGN KEY (idEmprestimo)
        REFERENCES Emprestimo(idEmprestimo)
);

-- 8. TABELA SUPORTE DE AJUDA (Original mantida + StatusChamado)
CREATE TABLE SuporteAjuda (
    idChamado INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    TipoProblema VARCHAR(45) NOT NULL,
    Descricao TEXT NOT NULL,
    StatusChamado VARCHAR(30) NOT NULL DEFAULT 'Aberto',
    idusuario INT UNSIGNED NOT NULL,

    CONSTRAINT fk_usuario_suporte
        FOREIGN KEY (idusuario)
        REFERENCES Usuario(idusuario)
);

-- =====================================================
-- ETAPA 1: EVOLUCAO DA ESTRUTURA DO BANCO (MANUTENCAO)
-- =====================================================

-- Regra de Negocio 1: A biblioteca precisa controlar se o usuario esta ativo ou bloqueado por pendencias, 
-- alem de comportar enderecos mais longos (condominios e complementos).
ALTER TABLE Usuario
    ADD COLUMN StatusConta VARCHAR(20) NOT NULL DEFAULT 'Ativo' CHECK (StatusConta IN ('Ativo', 'Bloqueado', 'Inativo')),
    MODIFY COLUMN Endereco VARCHAR(300);

-- Regra de Negocio 2: A coordenacao solicitou registrar o estado de conservacao dos livros do acervo 
-- para identificar exemplares que precisam de restauracao.
ALTER TABLE Livro
    ADD COLUMN EstadoConservacao VARCHAR(30) NOT NULL DEFAULT 'Bom';
