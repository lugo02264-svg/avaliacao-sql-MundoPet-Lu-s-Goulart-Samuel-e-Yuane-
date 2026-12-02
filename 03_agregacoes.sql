USE MundoPet;
-- 3.1 
SELECT
    c.Nome,
    COUNT(v.Codigo) AS NumeroVendas,
    COALESCE(SUM(v.Quantidade), 0) AS QuantidadeTotalItens,
    COALESCE(SUM(v.Quantidade * v.ValorVenda), 0.00) AS Faturamento,
    COALESCE(SUM(v.Quantidade * v.ValorVenda) / NULLIF(COUNT(v.Codigo), 0), 0.00) AS TicketMedio
FROM Clientes c
LEFT JOIN Vendas v ON c.Codigo = v.ClienteId
GROUP BY c.Codigo, c.Nome
ORDER BY Faturamento DESC;


-- 3.2 
SELECT
    c.Codigo,
    c.Nome,
    MIN(v.ValorVenda) AS MenorValorUnitario,
    MAX(v.ValorVenda) AS MaiorValorUnitario
FROM Clientes c
INNER JOIN Vendas v ON c.Codigo = v.ClienteId
GROUP BY c.Codigo, c.Nome
ORDER BY c.Nome ASC;


-- 3.3 
SELECT
    cat.Codigo,
    cat.Nome AS Categoria,
    SUM(v.Quantidade * v.ValorVenda) AS FaturamentoCategoria
FROM Categorias cat
INNER JOIN Produtos p ON cat.Codigo = p.CategoriaId
INNER JOIN Vendas v ON p.Codigo = v.ProdutoId
GROUP BY cat.Codigo, cat.Nome
HAVING SUM(v.Quantidade * v.ValorVenda) > 750.00
ORDER BY FaturamentoCategoria DESC;


-- 3.4 
SELECT
    p.Codigo,
    p.Descricao,
    p.ValorVenda AS PrecoTabelaAtual,
    AVG(v.ValorVenda) AS ValorMedioPraticado,
    SUM(v.Quantidade * (p.ValorVenda - v.ValorVenda)) AS DescontoTotalConcedido
FROM Produtos p
INNER JOIN Vendas v ON p.Codigo = v.ProdutoId
GROUP BY p.Codigo, p.Descricao, p.ValorVenda
ORDER BY p.Descricao ASC;


-- 3.5 
SELECT
    DATE_FORMAT(v.DataVenda, '%Y-%m') AS AnoMes,
    SUM(v.Quantidade * v.ValorVenda) AS FaturamentoMensal
FROM Vendas v
WHERE v.DataVenda >= '2026-01-01 00:00:00'
  AND v.DataVenda <  '2027-01-01 00:00:00'
GROUP BY DATE_FORMAT(v.DataVenda, '%Y-%m')
ORDER BY AnoMes ASC;


-- 3.6 
SELECT
    p.Codigo,
    p.Descricao,
    SUM(v.Quantidade) AS QuantidadeVendida
FROM Produtos p
INNER JOIN Vendas v ON p.Codigo = v.ProdutoId
GROUP BY p.Codigo, p.Descricao
ORDER BY QuantidadeVendida DESC
LIMIT 3;