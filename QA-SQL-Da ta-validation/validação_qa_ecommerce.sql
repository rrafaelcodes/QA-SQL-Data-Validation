-- PROJETO: Validação de Banco de Dados para QA
-- Cenário: Confirmar se o sistema de E-commerce atrelou a compra ao usuário correto.

-- 1. PREPARAÇÃO DO AMBIENTE (Setup)
-- Criando as tabelas temporárias para o teste
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(50)
);

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    produto VARCHAR(50),
    id_cliente INT
);

-- 2. INJEÇÃO DE MASSA DE DADOS (Preparando o cenário)
-- Simulando a criação de usuários e compras feitas via automação E2E
INSERT INTO clientes (id_cliente, nome) VALUES (10, 'Rafael Augusto');
INSERT INTO clientes (id_cliente, nome) VALUES (11, 'Usuario Cobaia');

INSERT INTO pedidos (id_pedido, produto, id_cliente) VALUES (998, 'Teclado Mecânico', 10);
INSERT INTO pedidos (id_pedido, produto, id_cliente) VALUES (999, 'Mouse Gamer', 10);

-- 3. A VALIDAÇÃO DE QA (O Teste usando INNER JOIN)
-- Objetivo: Cruzar as tabelas para provar que os pedidos 998 e 999 pertencem ao Rafael
SELECT clientes.nome, pedidos.produto
FROM clientes
INNER JOIN pedidos ON clientes.id_cliente = pedidos.id_cliente;

-- 4. LIMPEZA DO BANCO (Teardown)
-- Apagando os rastros do teste para não poluir o banco de dados da empresa
DELETE FROM pedidos WHERE id_cliente IN (10, 11);
DELETE FROM clientes WHERE id_cliente IN (10, 11);