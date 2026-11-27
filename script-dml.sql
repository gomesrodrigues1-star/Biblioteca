-- =====================================================
-- SCRIPT DML: POVOAMENTO ORIENTADO A CENARIOS
-- Contexto: Modulo de Biblioteca / Suporte
-- =====================================================

USE BibliotecaDB;

-- Cenário 1 — Configuração Inicial e Catálogo (Dados Base):
-- Antes de iniciar o atendimento aos estudantes no semestre letivo, a coordenação cadastrou a equipe de bibliotecários, organizou as categorias das estantes e catalogou o acervo inicial de livros.

INSERT INTO Bibliotecario (Nome, Email, Turno, DataAdmissao) VALUES
('Ana Clara Souza', 'ana.biblio@escola.edu.br', 'Matutino', '2024-02-10'),
('Carlos Eduardo Lima', 'carlos.biblio@escola.edu.br', 'Vespertino', '2024-03-15'),
('Fernanda Alves', 'fernanda.biblio@escola.edu.br', 'Noturno', '2025-01-20'),
('Roberto Mendes', 'roberto.biblio@escola.edu.br', 'Matutino', '2025-06-05'),
('Juliana Costa', 'juliana.biblio@escola.edu.br', 'Vespertino', '2026-01-12');

INSERT INTO Categoria (NomeCategoria, Descricao, CorredorLocalizacao) VALUES
('Literatura Brasileira', 'Obras classicas e contemporaneas de autores nacionais', 'Corredor A1'),
('Literatura Estrangeira', 'Romances e novelas internacionais traduzidas', 'Corredor A2'),
('Tecnologia e Computacao', 'Livros de programacao, banco de dados e redes', 'Corredor B1'),
('Ciencias Exatas', 'Matematica, fisica e estatistica aplicada', 'Corredor B2'),
('Historia e Filosofia', 'Obras historicas, sociologia e pensamento filosofico', 'Corredor C1');

INSERT INTO Livro (Titulo, Autor, StatusLivro, idCategoria) VALUES
('Dom Casmurro', 'Machado de Assis', 'Emprestado', 1),
('O Pequeno Principe', 'Antoine de Saint-Exupery', 'Emprestado', 2),
('Sistemas de Banco de Dados', 'Ramez Elmasri', 'Emprestado', 3),
('Calculo Volume 1', 'James Stewart', 'Emprestado', 4),
('Sapiens: Uma Breve Historia da Humanidade', 'Yuval Noah Harari', 'Emprestado', 5);

-- Cenário 2 — Chegada dos Primeiros Usuários e Cadastros:
-- Na primeira semana de funcionamento da biblioteca, cinco usuários (entre alunos e professores) realizaram seus cadastros no portal para ter acesso aos empréstimos e reservas: Maria Silva, João Santos, Pedro Oliveira, Lucas Pereira e Mariana Rocha.

INSERT INTO Usuario (Nome, Email, CPF, Matricula, Endereco, Telefone, Senha, TipoUsuario, DataCadastro) VALUES
('Maria Silva', 'maria@email.com', '12345678901', '2026001', 'Rua das Flores, 120', '(84) 99911-0001', SHA2('senha123', 256), 'Aluno', '2026-10-15 08:15:00'),
('Joao Santos', 'joao@email.com', '12345678902', '2026002', 'Av. Central, 450', '(84) 99911-0002', SHA2('senha456', 256), 'Professor', '2026-10-15 09:30:00'),
('Pedro Oliveira', 'pedro@email.com', '12345678903', '2026003', 'Rua Projetada, 88', '(84) 99911-0003', SHA2('senha789', 256), 'Aluno', '2026-10-16 10:05:00'),
('Lucas Pereira', 'lucas@email.com', '12345678904', '2026004', 'Travessa do Sol, 15', '(84) 99911-0004', SHA2('senha101', 256), 'Aluno', '2026-10-16 14:20:00'),
('Mariana Rocha', 'mariana@email.com', '12345678905', '2026005', 'Rua Nova, 300', '(84) 99911-0005', SHA2('senha202', 256), 'Professor', '2026-10-17 16:45:00');

-- Cenário 3 — Solicitações de Reserva e Retirada de Livros (Empréstimos):
-- Após ativarem suas contas, os cinco usuários reservaram os títulos desejados pelo sistema e compareceram ao balcão para efetivar os empréstimos com os bibliotecários de plantão.

INSERT INTO Reserva (DataReserva, DataExpiracao, StatusReserva, idusuario, idLivro) VALUES
('2026-10-18', '2026-10-20', 'Concluida', 1, 1),
('2026-10-19', '2026-10-21', 'Concluida', 2, 2),
('2026-10-20', '2026-10-22', 'Concluida', 3, 3),
('2026-10-21', '2026-10-23', 'Concluida', 4, 4),
('2026-10-22', '2026-10-24', 'Concluida', 5, 5);

INSERT INTO Emprestimo (DataEmprestimo, DataDevolucao, idusuario, idLivro, idBibliotecario) VALUES
('2026-10-20', '2026-10-27', 1, 1, 1),
('2026-10-21', '2026-10-28', 2, 2, 2),
('2026-10-22', '2026-10-29', 3, 3, 1),
('2026-10-23', '2026-10-30', 4, 4, 3),
('2026-10-24', NULL, 5, 5, 2);

-- Cenário 4 — Ocorrências Pós-Empréstimo (Multas e Chamados de Suporte):
-- Com o encerramento do prazo padrão de devolução, o sistema gerou multas por atraso e os usuários abriram chamados na central de suporte técnico para tirar dúvidas sobre acesso, renovação e cobranças.

INSERT INTO Multa (Valor, StatusPagamento, DataGeracao, idEmprestimo) VALUES
(5.00, 'Pago', '2026-10-29', 1),
(10.00, 'Pendente', '2026-10-30', 2),
(7.50, 'Pago', '2026-10-31', 3),
(15.00, 'Pendente', '2026-11-01', 4),
(2.50, 'Pendente', '2026-11-02', 5);

INSERT INTO SuporteAjuda (TipoProblema, Descricao, StatusChamado, idusuario) VALUES
('Acesso', 'Dificuldade para acessar o sistema pelo navegador do celular', 'Resolvido', 1),
('Renovacao', 'Nao consegui renovar o livro O Pequeno Principe online', 'Em Analise', 2),
('Cadastro', 'Solicito atualizacao do meu numero de telefone no perfil', 'Resolvido', 3),
('Multa', 'Duvida sobre o calculo da multa por atraso de 3 dias', 'Aberto', 4),
('Acervo', 'Sugestao de compra de novos livros de Inteligencia Artificial', 'Aberto', 5);