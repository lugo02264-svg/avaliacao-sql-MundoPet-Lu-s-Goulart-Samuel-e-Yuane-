USE MundoPet;
-- Teste 1: Inserção de venda válida com ValorVenda = NULL

SELECT Codigo, Estoque, ValorVenda FROM Produtos WHERE Codigo = 1;

INSERT INTO Vendas (ClienteId, ProdutoId, Quantidade, ValorVenda, DataVenda)
VALUES (1, 1, 2, NULL, NOW());

SET @ultima_venda_teste1 = LAST_INSERT_ID();

SELECT * FROM Vendas WHERE Codigo = @ultima_venda_teste1;
SELECT Codigo, Estoque, ValorVenda FROM Produtos WHERE Codigo = 1;


-- Teste 2: Tentativa de venda com quantidade zero
INSERT INTO Vendas (ClienteId, ProdutoId, Quantidade, ValorVenda, DataVenda)
VALUES (1, 1, 0, NULL, NOW());


-- Teste 3: Tentativa de venda de produto inativo (Produto 6 - Shampoo Filhotes)
-- Resultado esperado: Bloqueada com erro SQLSTATE '45000' ("Nao e permitido vender produto inativo.").
INSERT INTO Vendas (ClienteId, ProdutoId, Quantidade, ValorVenda, DataVenda)
VALUES (1, 6, 1, NULL, NOW());


-- Teste 4: Tentativa de venda com quantidade superior ao estoque do produto 2 (estoque inicial = 3)

INSERT INTO Vendas (ClienteId, ProdutoId, Quantidade, ValorVenda, DataVenda)
VALUES (1, 2, 99, NULL, NOW());


-- Teste 5: UPDATE do preço vs. UPDATE somente da descrição

SELECT COUNT(*) AS QtdAntes FROM HistoricoPrecos WHERE ProdutoId = 1;

UPDATE Produtos
   SET Descricao = CONCAT(Descricao, ' (Revisado)')
 WHERE Codigo = 1;

SELECT COUNT(*) AS QtdAposDescricao FROM HistoricoPrecos WHERE ProdutoId = 1;

UPDATE Produtos
   SET ValorVenda = ValorVenda + 5.00
 WHERE Codigo = 1;

SELECT * FROM HistoricoPrecos WHERE ProdutoId = 1 ORDER BY Id DESC LIMIT 1;


-- Teste 6: DELETE da venda criada no Teste 1

SELECT Estoque AS EstoqueAntesDevolucao FROM Produtos WHERE Codigo = 1;

DELETE FROM Vendas WHERE Codigo = @ultima_venda_teste1;

SELECT * FROM VendasExcluidas WHERE Codigo = @ultima_venda_teste1;
SELECT Estoque AS EstoqueAposDevolucao FROM Produtos WHERE Codigo = 1;