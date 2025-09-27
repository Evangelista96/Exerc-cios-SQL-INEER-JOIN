
-- Crie um banco de dados para um serviço de uma Pizzaria. O nome do Banco de dados deverá ter o seguinte nome db_pizzaria_legal. O sistema trabalhará com as informações dos produtos comercializados pela empresa. O sistema trabalhará com 2 tabelas tb_pizzas e tb_categorias, que deverão estar relacionadas.

-- Boas Práticas:

-- Crie a tabela tb_categorias e determine pelo menos 2 atributos, além da Chave Primária, relevantes para classificar as pizzas.
-- Crie a tabela tb_pizzas e determine 4 atributos, além da Chave Primária, relevantes aos produtos da pizzaria.
-- Não esqueça de criar a Foreign Key da tabela tb_categorias na tabela tb_pizzas.
-- Insira 5 registros na tabela tb_categorias.
-- Insira 8 registros na tabela tb_pizzas, preenchendo a Chave Estrangeira para criar a relação com a tabela tb_categorias.
-- Faça um SELECT que retorne todas as pizzas cujo valor seja maior do que R$ 45,00.
-- Faça um SELECT que retorne todas as pizzas cujo valor esteja no intervalo R$ 50,00 e R$ 100,00.
-- Faça um SELECT utilizando o operador LIKE, buscando todas as pizzas que possuam a letra M no atributo nome.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_pizzas com os dados da tabela tb_categorias.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_pizzas com os dados da tabela tb_categorias, onde traga apenas as pizzas que pertençam a uma categoria específica (Exemplo: Todas as pizzas que são doce).


-- Criação do Banco de Dados
CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

-- Criação da Tabela de Categorias
CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao TEXT NOT NULL
);

-- Criação da Tabela de Pizzas
CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nome_pizza VARCHAR(100) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    ingredientes TEXT NOT NULL,
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

-- Inserção de registros na tb_categorias
INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
('Tradicional', 'Clássicas e populares'),
('Especial', 'Receitas diferenciadas e mais elaboradas'),
('Doce', 'Sabores doces e sobremesas'),
('Vegetariana', 'Sem carne, com foco em vegetais'),
('Premium', 'Sabores sofisticados e ingredientes nobres');

-- Inserção de registros na tb_Pizzas
INSERT INTO tb_pizzas (nome_pizza, tamanho, preco, ingredientes, id_categoria) VALUES
('Atum', 'Grande', 28.45, 'Molho, mussarela, atum, orégano', 1),
('Calabresa', 'Grande', 44.90, 'Calabresa, cebola, molho', 1),
('Mexica', 'Média', 26.95, 'Molho, mussarela, calabresa, cebola, pimentão, pimenta calabresa, orégano', 2),
('Quatro Queijos', 'Grande', 30.40, 'Mussarela, gorgonzola, parmesão, provolone', 2),
('Chocolate com Morango', 'Média', 59.90, 'Chocolate ao leite, morango, leite condensado', 3),
('Brigadeiro', 'Pequena', 45.00, 'Chocolate granulado, leite condensado, brigadeiro', 3),
('Veg Tomate', 'Grande', 26.90, 'Molho, mussarela, tomate seco, azeitona preta, manjericão, orégano', 4),
('Camarão Especial', 'Grande', 95.00, 'Camarão, catupiry, alho, azeite', 5);

-- CONSULTAS

-- SELECT de pizzas com valor > R$ 45,00
SELECT * FROM tb_pizzas 
WHERE preco > 45.00;

-- SELECT de pizzas com valor entre R$ 50,00 e R$ 100,00
SELECT * FROM tb_pizzas 
WHERE preco 
BETWEEN 50.00 AND 100.00;

-- SELECT de pizzas que possuem a letra 'M' no nome
SELECT * FROM tb_pizzas 
WHERE nome_pizza LIKE '%M%';

-- SELECT do INNER JOIN entre tb_pizzas e tb_categorias
SELECT p.id_pizza, p.nome_pizza, p.tamanho, p.preco, c.nome_categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria;

-- SELECT do INNER JOIN das pizzas doces
SELECT p.id_pizza, p.nome_pizza, p.preco, c.nome_categoria
FROM tb_pizzas p

INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria

WHERE c.nome_categoria = 'Doce';
