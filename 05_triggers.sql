USE MundoPet;
-- 5.1

DELIMITER $$

CREATE TRIGGER trg_Vendas_BeforeInsert
BEFORE INSERT ON Clientes
FOR EACH ROW
BEGIN
DECLARE v_PrecoAtual DECIMAL(10,2);
DECLARE v_EstoqueAtual INT;
DECLARE v_Ativo TINYINT;

-- Bloqueiem venda de produto inativo.
    IF v_Ativo = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Não é permitido vender produto inativo.';
    END IF;
    
-- Bloqueiem quantidade nula ou menor/igual a zero com mensagem usando `SIGNAL SQLSTATE '45000'`.
    IF NEW.Quantidade IS NULL OR NEW.Quantidade <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Quantidade da venda deve ser maior que zero.';
    END IF;

-- Bloqueiem a venda quando o estoque for menor que a quantidade solicitada.
    IF v_EstoqueAtual IS NULL OR v_EstoqueAtual < NEW.Quantidade THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Estoque insuficiente para a quantidade solicitada.';
    END IF;
END$$

-- Se `ValorVenda` vier nulo ou zero, preencham com o preço atual de `Produtos`.
    IF NEW.ValorVenda IS NULL OR NEW.ValorVenda = 0 THEN
        SET NEW.ValorVenda = v_PrecoAtual;
    END IF;

-- Se `DataVenda` vier nula, preencham com a data atual.
	IF NEW.DataVenda IS NULL THEN
        SET NEW.DataVenda = NOW();
    END IF;
DELIMITER ;