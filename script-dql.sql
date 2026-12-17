-- =====================================================
-- SCRIPT DQL: CONSULTAS DE INVESTIGACAO E RELATORIOS
-- =====================================================

USE BibliotecaDB;

-- =====================================================
-- ETAPA 2 - PARTE A: CONSULTAS ANTES DOS UPDATES
-- =====================================================

-- 1. Buscando os usuarios que vao ter telefone, endereco ou status alterados
SELECT idusuario, Nome, Telefone, Endereco, StatusConta 
FROM Usuario 
WHERE idusuario IN (2, 3, 4);

-- Resultado encontrado:
-- idusuario, Nome, Telefone, Endereco, StatusConta
-- 2, Joao Santos, (84) 99911-0002, Av. Central, 450, Ativo
-- 3, Pedro Oliveira, (84) 99911-0003, Rua Projetada, 88, Ativo
-- 4, Lucas Pereira, (84) 99911-0004, Travessa do Sol, 15, Ativo

-- 2. Buscando os livros que ja foram devolvidos mas ainda constam como Emprestado
SELECT l.idLivro, l.Titulo, l.StatusLivro, l.EstadoConservacao, e.DataDevolucao
FROM Livro l
INNER JOIN Emprestimo e ON l.idLivro = e.idLivro
WHERE l.idLivro IN (1, 2, 3);

-- Resultado encontrado:
-- idLivro, Titulo, StatusLivro, EstadoConservacao, DataDevolucao
-- 1, Dom Casmurro, Emprestado, Bom, 2026-10-27
-- 2, O Pequeno Principe, Emprestado, Bom, 2026-10-28
-- 3, Sistemas de Banco de Dados, Emprestado, Bom, 2026-10-29

-- 3. Verificando a multa 2 e o chamado 2 antes de atualizar
SELECT idMulta, Valor, StatusPagamento, idEmprestimo 
FROM Multa 
WHERE idMulta = 2;

-- Resultado encontrado:
-- idMulta, Valor, StatusPagamento, idEmprestimo
-- 2, 10.00, Pendente, 2

SELECT idChamado, TipoProblema, StatusChamado, idusuario 
FROM SuporteAjuda 
WHERE idChamado = 2;

-- Resultado encontrado:
-- idChamado, TipoProblema, StatusChamado, idusuario
-- 2, Renovacao, Em Analise, 2

-- =====================================================
-- ETAPA 2 - PARTE B: CONSULTAS ANTES DOS DELETES
-- =====================================================

-- 1. Conferindo o usuario de teste e se ele tem reservas, emprestimos ou chamados ligados a ele
SELECT u.idusuario, u.Nome, u.Email,
       (SELECT COUNT(*) FROM Reserva r WHERE r.idusuario = u.idusuario) AS qtd_reservas,
       (SELECT COUNT(*) FROM Emprestimo e WHERE e.idusuario = u.idusuario) AS qtd_emprestimos,
       (SELECT COUNT(*) FROM SuporteAjuda s WHERE s.idusuario = u.idusuario) AS qtd_chamados
FROM Usuario u
WHERE u.Email = 'teste.sistema@email.com';

-- Resultado encontrado:
-- idusuario, Nome, Email, qtd_reservas, qtd_emprestimos, qtd_chamados
-- 6, Teste Cadastro, teste.sistema@email.com, 0, 0, 0
-- Como nao tem registros filhos, pode apagar direto da tabela Usuario.

-- 2. Conferindo o livro de teste e se ele tem reservas ou emprestimos
SELECT l.idLivro, l.Titulo,
       (SELECT COUNT(*) FROM Reserva r WHERE r.idLivro = l.idLivro) AS qtd_reservas,
       (SELECT COUNT(*) FROM Emprestimo e WHERE e.idLivro = l.idLivro) AS qtd_emprestimos
FROM Livro l
WHERE l.Titulo = 'Livro Teste Sistema';

-- Resultado encontrado:
-- idLivro, Titulo, qtd_reservas, qtd_emprestimos
-- 7, Livro Teste Sistema, 0, 0
-- Como nao tem registros filhos, pode apagar direto da tabela Livro.

-- 3. Conferindo o chamado de teste na tabela SuporteAjuda
SELECT idChamado, TipoProblema, Descricao, StatusChamado 
FROM SuporteAjuda 
WHERE TipoProblema = 'Teste';

-- Resultado encontrado:
-- idChamado, TipoProblema, Descricao, StatusChamado
-- 6, Teste, Chamado aberto para testar o sistema, Aberto
-- Pode apagar direto da tabela SuporteAjuda.

-- =====================================================
-- ETAPA 3: RELATORIOS GERENCIAIS
-- =====================================================

-- 3.1. Relatorio geral de emprestimos (quem pegou qual livro, categoria e bibliotecario que atendeu)
SELECT 
    e.idEmprestimo,
    e.DataEmprestimo,
    u.Nome AS Leitor,
    u.TipoUsuario,
    l.Titulo AS Livro,
    c.NomeCategoria AS Categoria,
    b.Nome AS Bibliotecario
FROM Emprestimo e
INNER JOIN Usuario u ON e.idusuario = u.idusuario
INNER JOIN Livro l ON e.idLivro = l.idLivro
INNER JOIN Categoria c ON l.idCategoria = c.idCategoria
INNER JOIN Bibliotecario b ON e.idBibliotecario = b.idBibliotecario
ORDER BY e.DataEmprestimo DESC, u.Nome ASC;

-- Resultado encontrado:
-- idEmprestimo, DataEmprestimo, Leitor, TipoUsuario, Livro, Categoria, Bibliotecario
-- 5, 2026-10-24, Mariana Rocha, Professor, Sapiens: Uma Breve Historia da Humanidade, Historia e Filosofia, Carlos Eduardo Lima
-- 4, 2026-10-23, Lucas Pereira, Aluno, Calculo Volume 1, Ciencias Exatas, Fernanda Alves
-- 3, 2026-10-22, Pedro Oliveira, Aluno, Sistemas de Banco de Dados, Tecnologia e Computacao, Ana Clara Souza
-- 2, 2026-10-21, Joao Santos, Professor, O Pequeno Principe, Literatura Estrangeira, Carlos Eduardo Lima
-- 1, 2026-10-20, Maria Silva, Aluno, Dom Casmurro, Literatura Brasileira, Ana Clara Souza

-- 3.2. Relatorio de livros parados (livros cadastrados que nunca foram emprestados)
SELECT 
    l.idLivro,
    l.Titulo,
    l.Autor,
    c.NomeCategoria AS Categoria,
    c.CorredorLocalizacao
FROM Livro l
INNER JOIN Categoria c ON l.idCategoria = c.idCategoria
LEFT JOIN Emprestimo e ON l.idLivro = e.idLivro
WHERE e.idEmprestimo IS NULL
ORDER BY l.Titulo ASC;

-- Resultado encontrado:
-- idLivro, Titulo, Autor, Categoria, CorredorLocalizacao
-- 6, Engenharia de Software, Ian Sommerville, Tecnologia e Computacao, Corredor B1

-- 3.3. Relatorio de multas agrupadas por tipo de usuario (quantidade, soma e media)
SELECT 
    u.TipoUsuario,
    COUNT(m.idMulta) AS TotalMultas,
    SUM(m.Valor) AS ValorTotalMultas,
    ROUND(AVG(m.Valor), 2) AS MediaMulta
FROM Multa m
INNER JOIN Emprestimo e ON m.idEmprestimo = e.idEmprestimo
INNER JOIN Usuario u ON e.idusuario = u.idusuario
GROUP BY u.TipoUsuario
ORDER BY ValorTotalMultas DESC;

-- Resultado encontrado:
-- TipoUsuario, TotalMultas, ValorTotalMultas, MediaMulta
-- Aluno, 3, 27.50, 9.17
-- Professor, 2, 12.50, 6.25
