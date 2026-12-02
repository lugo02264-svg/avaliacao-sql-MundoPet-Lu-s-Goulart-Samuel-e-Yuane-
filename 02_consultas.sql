USE MundoPet;

ALTER TABLE Clientes
    ADD COLUMN CEP VARCHAR(9);

UPDATE Clientes SET CEP = '01001-000' WHERE Codigo = 1;
UPDATE Clientes SET CEP = '20040-002' WHERE Codigo = 2;
-- 2.1 
SELECT 
    Codigo, 
    Nome, 
    Cidade, 
    DataNascimento
FROM Clientes
WHERE Estado = 'SP'
  AND DataNascimento BETWEEN '1985-01-01' AND '1992-12-31'
  AND (Nome LIKE 'A%' OR Nome LIKE 'C%')
ORDER BY Nome ASC;


-- 2.2 
SELECT 
    Codigo,
    Nome,
    IFNULL(Email, 'SEM E-MAIL') AS Email,
    IFNULL(CEP, 'SEM CEP') AS CEP
FROM Clientes;


-- 2.3 
SELECT 
    c.Nome AS Cliente,
    p.Descricao AS Produto,
    v.DataVenda AS Data,
    iv.Quantidade,
    iv.ValorVenda AS ValorUnitario,
    (iv.Quantidade * iv.ValorVenda) AS TotalItem
FROM Vendas v
INNER JOIN Clientes c ON v.ClienteId = c.Codigo
INNER JOIN ItensVenda iv ON v.Codigo = iv.VendaId
INNER JOIN Produtos p ON iv.ProdutoId = p.Codigo
ORDER BY v.DataVenda DESC;


-- 2.4 
SELECT 
    c.Codigo, 
    c.Nome
FROM Clientes c
LEFT JOIN Vendas v ON c.Codigo = v.ClienteId
WHERE v.Codigo IS NULL;


-- 2.5 
SELECT 
    p.Codigo, 
    p.Descricao
FROM ItensVenda iv
RIGHT JOIN Produtos p ON iv.ProdutoId = p.Codigo
WHERE iv.ProdutoId IS NULL;


-- 2.6 
SELECT 
    c.Codigo,
    c.Nome,
    COALESCE(SUM(iv.Quantidade * iv.ValorVenda), 0.00) AS TotalGasto,
    CASE 
        WHEN COALESCE(SUM(iv.Quantidade * iv.ValorVenda), 0) = 0 THEN 'Sem Compras'
        WHEN SUM(iv.Quantidade * iv.ValorVenda) <= 249.99 THEN 'Bronze'
        WHEN SUM(iv.Quantidade * iv.ValorVenda) BETWEEN 250.00 AND 599.99 THEN 'Prata'
        ELSE 'Ouro'
    END AS Perfil
FROM Clientes c
LEFT JOIN Vendas v ON c.Codigo = v.ClienteId
LEFT JOIN ItensVenda iv ON v.Codigo = iv.VendaId
GROUP BY c.Codigo, c.Nome
ORDER BY TotalGasto DESC;