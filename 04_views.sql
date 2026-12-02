USE MundoPet;
-- 4.1 
CREATE VIEW vwProdutosAtivos AS
SELECT
    p.Codigo,
    p.Descricao,
    cat.Nome AS Categoria,
    p.ValorVenda,
    p.Estoque
FROM Produtos p
LEFT JOIN Categorias cat ON p.CategoriaId = cat.Codigo
WHERE p.Ativo = 1;


-- 4.2 
CREATE VIEW vwResumoClientes AS
SELECT
    c.Codigo,
    c.Nome,
    COUNT(v.Codigo) AS QuantidadeVendas,
    IFNULL(SUM(v.Quantidade * v.ValorVenda), 0.00) AS TotalGasto,
    MAX(v.DataVenda) AS DataUltimaCompra,
    CASE
        WHEN IFNULL(SUM(v.Quantidade * v.ValorVenda), 0) = 0 THEN 'Sem Compras'
        WHEN SUM(v.Quantidade * v.ValorVenda) <= 249.99 THEN 'Bronze'
        WHEN SUM(v.Quantidade * v.ValorVenda) BETWEEN 250.00 AND 599.99 THEN 'Prata'
        ELSE 'Ouro'
    END AS Perfil
FROM Clientes c
LEFT JOIN Vendas v ON c.Codigo = v.ClienteId
GROUP BY c.Codigo, c.Nome;


-- 4.3
SELECT
    Codigo,
    Nome,
    QuantidadeVendas,
    TotalGasto,
    DataUltimaCompra,
    Perfil
FROM vwResumoClientes
WHERE Perfil = 'Ouro'
ORDER BY TotalGasto DESC;