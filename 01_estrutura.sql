USE MundoPet;
-- 1.1 

CREATE TABLE Categorias (
    Codigo INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL UNIQUE
);

-- 1.2
ALTER TABLE Produtos
    ADD COLUMN CategoriaId INT,
    ADD COLUMN Estoque INT NOT NULL DEFAULT 0,
    ADD CONSTRAINT FK_Produtos_Categorias 
        FOREIGN KEY (CategoriaId) REFERENCES Categorias(Codigo);

-- 1.3 
INSERT INTO Categorias (Nome) VALUES
    ('Higiene e Limpeza'),   
    ('Alimentação'),         
    ('Acessórios'),         
    ('Brinquedos'),          
    ('Saúde e Bem-estar');   


UPDATE Produtos 
SET CategoriaId = (SELECT Codigo FROM Categorias WHERE Nome = 'Higiene e Limpeza')
WHERE Codigo IN (1, 6, 7, 8);

UPDATE Produtos 
SET CategoriaId = (SELECT Codigo FROM Categorias WHERE Nome = 'Alimentação')
WHERE Codigo IN (2, 3);

UPDATE Produtos 
SET CategoriaId = (SELECT Codigo FROM Categorias WHERE Nome = 'Acessórios')
WHERE Codigo IN (4, 5);

UPDATE Produtos 
SET CategoriaId = (SELECT Codigo FROM Categorias WHERE Nome = 'Brinquedos')
WHERE Codigo IN (9, 10);

UPDATE Produtos 
SET CategoriaId = (SELECT Codigo FROM Categorias WHERE Nome = 'Saúde e Bem-estar')
WHERE Codigo = 11;
UPDATE Produtos 
SET Estoque = 20 
WHERE Codigo NOT IN (2, 6);

UPDATE Produtos 
SET Estoque = 3 
WHERE Codigo = 2;

UPDATE Produtos 
SET Estoque = 0 
WHERE Codigo = 6;

-- 1.4 
ALTER TABLE Clientes
    ADD COLUMN CEP VARCHAR(9);

UPDATE Clientes SET CEP = '01001-000' WHERE Codigo = 1;
UPDATE Clientes SET CEP = '20040-002' WHERE Codigo = 2;