-- Crie um banco de dados para um serviço de um Açougue ou de um Hortifruti. O nome do Banco de dados deverá ter o seguinte nome db_cidade_das_carnes ou cidade_dos_vegetais. O sistema trabalhará com as informações dos produtos comercializados pela empresa. O sistema trabalhará com 2 tabelas tb_produtos e tb_categorias, que deverão estar relacionadas.
-- Boas Práticas:

-- Crie a tabela tb_categorias e determine pelo menos 2 atributos, além da Chave Primária, relevantes para classificar os produtos.
-- Crie a tabela tb_produtos e determine 4 atributos, além da Chave Primária, relevantes aos produtos da farmácia.
-- Não esqueça de criar a Foreign Key da tabela tb_categorias na tabela tb_produtos.
-- Insira 5 registros na tabela tb_categorias.
-- Insira 8 registros na tabela tb_produtos, preenchendo a Chave Estrangeira para criar a relação com a tabela tb_categorias.
-- Faça um SELECT que retorne todes os produtos cujo valor seja maior do que R$ 50,00.
-- Faça um SELECT que retorne todes os produtos cujo valor esteja no intervalo R$ 50,00 e R$ 150,00.
-- Faça um SELECT utilizando o operador LIKE, buscando todes os produtos que possuam a letra C no atributo nome.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_produtos com os dados da tabela tb_categorias.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_produtos com os dados da tabela tb_categorias, onde traga apenas os produtos que pertençam a uma categoria específica (Exemplo: Todes os produtos que pertencem a categoria aves ou frutas).


-- Criação do Banco de Dados
CREATE DATABASE db_cidade_das_carnes;
USE db_cidade_das_carnes;

-- Criação da tabela tb_categorias
CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(255)
);

-- Criação da tabela tb_produtos
CREATE TABLE tb_produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    peso_kg DECIMAL(5,2),
    fornecedor VARCHAR(100),
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

-- Inserção de 5 categorias
INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
('Carnes Bovinas', 'Carnes provenientes de bovinos'),
('Frangos e Aves', 'Produtos derivados de frango e outras aves'),
('Frutas', 'Frutas frescas e variadas'),
('Verduras', 'Verduras frescas para consumo diário'),
('Legumes', 'Legumes diversos para preparo de refeições');

-- Inserção de 8 produtos com categorias
INSERT INTO tb_produtos (nome_produto, valor, peso_kg, fornecedor, id_categoria) VALUES
('Filé Mignon', 120.00, 1.2, 'Fornecedor A', 1),
('Coxa de Frango', 35.00, 0.8, 'Fornecedor B', 2),
('Maçã Fuji', 25.00, 1.0, 'Fornecedor C', 3),
('Alface Crespa', 5.00, 0.3, 'Fornecedor D', 4),
('Abóbora Moranga', 7.50, 1.5, 'Fornecedor E', 5),
('Picanha', 150.00, 1.0, 'Fornecedor A', 1),
('Peito de Frango', 50.00, 1.1, 'Fornecedor B', 2),
('Tomate Italiano', 12.00, 0.5, 'Fornecedor E', 5);

-- SELECT de produtos com valor > R$50,00
SELECT * FROM tb_produtos WHERE valor > 50.00;

-- SELECT de produtos com valor entre R$50,00 e R$150,00
SELECT * FROM tb_produtos 
WHERE valor BETWEEN 50.00 AND 150.00;

-- SELECT de produtos que possuem letra 'C' no nome
SELECT * FROM tb_produtos 
WHERE nome_produto LIKE '%C%' -- Letra 'C' Maiúsculo
OR nome_produto LIKE '%c%';   -- Letra 'c' Minúsculo

-- SELECT INNER JOIN entre produtos e categorias
SELECT p.*, c.nome_categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria;

-- SELECT INNER JOIN filtrando produtos da categoria 'Frangos e Aves'
SELECT p.*, c.nome_categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = 'Frangos e Aves';