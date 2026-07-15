CREATE DATABASE DesafioLoja;

USE DesafioLoja;

CREATE SCHEMA Loja;

CREATE TABLE Loja.ProdutoCategoria (
    CategoriaID INT IDENTITY(1,1) PRIMARY KEY,
    NomeCategoria VARCHAR(50) NOT NULL
);

CREATE TABLE Loja.Produto (
    ProdutoID INT IDENTITY(1,1) PRIMARY KEY,
    NomeProduto VARCHAR(100) NOT NULL,
    CategoriaID INT NOT NULL,
    FOREIGN KEY (CategoriaID) REFERENCES Loja.ProdutoCategoria(CategoriaID)
);

CREATE TABLE Loja.ProdutoEstoque (
    ProdutoID INT NOT NULL,
    Quantidade INT NOT NULL,
    FOREIGN KEY (ProdutoID) REFERENCES Loja.Produto(ProdutoID)
);

CREATE TABLE Loja.Cliente (
    ClienteID INT IDENTITY(1,1) PRIMARY KEY,
    Titulo VARCHAR(10) NULL,
    PrimeiroNome VARCHAR(50) NOT NULL,
    NomeMeio VARCHAR(50) NULL,
    UltimoNome VARCHAR(50) NOT NULL
);

INSERT INTO Loja.ProdutoCategoria (NomeCategoria) VALUES
('Roupas'),
('Eletrônicos'),
('Alimentos'),
('Brinquedos');

INSERT INTO Loja.Produto (NomeProduto, CategoriaID) VALUES
('Camiseta Basica', 1),
('Calça Jeans', 1),
('Fone de Ouvido', 2),
('Smartphone', 2),
('Arroz 5kg', 3),
('Carrinho de Controle Remoto', 4);

INSERT INTO Loja.ProdutoEstoque (ProdutoID, Quantidade) VALUES
(1, 50),
(2, 30),
(3, 100),
(4, 15),
(5, 200),
(6, 40);

INSERT INTO Loja.Cliente (Titulo, PrimeiroNome, NomeMeio, UltimoNome) VALUES
('Sr.', 'João', 'Carlos', 'Silva'),
(NULL, 'Maria', NULL, 'Souza'),
('Sra.', 'Ana', 'Paula', 'Lima'),
(NULL, 'Pedro', 'Henrique', 'Costa');

SELECT 
    p.NomeProduto,
    c.NomeCategoria,
    e.Quantidade
FROM Loja.Produto p
INNER JOIN Loja.ProdutoCategoria c ON p.CategoriaID = c.CategoriaID
INNER JOIN Loja.ProdutoEstoque e ON p.ProdutoID = e.ProdutoID;

DELETE FROM Loja.ProdutoEstoque
WHERE ProdutoID IN (
    SELECT ProdutoID
    FROM Loja.Produto
    WHERE CategoriaID = (
        SELECT CategoriaID
        FROM Loja.ProdutoCategoria
        WHERE NomeCategoria = 'Roupas'
    )
);

DELETE FROM Loja.Produto
WHERE CategoriaID = (
    SELECT CategoriaID
    FROM Loja.ProdutoCategoria
    WHERE NomeCategoria = 'Roupas'
);

SELECT DISTINCT
    CASE WHEN Titulo IS NULL THEN '' ELSE Titulo + ' ' END +
    PrimeiroNome + ' ' +
    CASE WHEN NomeMeio IS NULL THEN '' ELSE LEFT(NomeMeio, 1) + '. ' END +
    UltimoNome AS NomeCompleto
FROM Loja.Cliente;