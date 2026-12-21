# Biblioteca
Repositório criado para desenvolver o sistema de banco de dados da disciplina.

## Contexto
Sistema de gerenciamento de biblioteca feito para organizar e facilitar o controle do acervo, leitores, empréstimos e devoluções. O objetivo do banco de dados é automatizar o dia a dia da biblioteca, permitindo controlar:

- Cadastro de livros por categoria e quantidade disponível no acervo
- Registro de usuários (leitores) e dos bibliotecários
- Controle de reservas, retiradas e prazos de devolução
- Cálculo e registro de multas para entregas em atraso
- Chamados de suporte e ajuda aos usuários

## Diagrama de Entidade e Relacionamento
DRAW.IO
<img width="1045" height="835" alt="image" src="https://github.com/user-attachments/assets/a979d4f8-b4ba-4a07-a470-7947dca4046e" />


## Diagrama Relacional
WORKBENCH
<img width="1577" height="795" alt="image" src="https://github.com/user-attachments/assets/86a9f7fe-fd03-495f-bde6-e775be166ea8" />

## Scripts do Banco de Dados (MySQL)
O projeto conta com 8 tabelas (`Usuario`, `Bibliotecario`, `Categoria`, `Livro`, `Reserva`, `Emprestimo`, `Multa` e `SuporteAjuda`) e está dividido em 3 arquivos que devem ser rodados nesta ordem no MySQL Workbench:

1. **DDL (`script-ddl.sql`):** Cria o banco de dados, as tabelas e as chaves/restrições.
2. **DML (`script-dml.sql`):** Insere os dados iniciais e os cenários de teste nas tabelas.
3. **DQL (`script-dql.sql`):** Faz as consultas e relatórios para buscar informações no banco.

## Integrantes
- `@torquatojullyo-cpu`
- `@gomesrodrigues1-star`
