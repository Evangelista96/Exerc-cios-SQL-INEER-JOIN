-- Crie um banco de dados para um serviço de uma loja de Material de Construção. O nome do Banco de dados deverá ter o seguinte nome db_construindo_vidas. O sistema trabalhará com as informações dos produtos comercializados pela empresa. O sistema trabalhará com 2 tabelas tb_produtos e tb_categorias, que deverão estar relacionadas.
-- Boas Práticas:

-- Crie a tabela tb_categorias e determine pelo menos 2 atributos, além da Chave Primária, relevantes para classificar os produtos.
-- Crie a tabela tb_produtos e determine 4 atributos, além da Chave Primária, relevantes aos produtos da farmácia.
-- Não esqueça de criar a Foreign Key da tabela tb_categorias na tabela tb_produtos.
-- Insira 5 registros na tabela tb_categorias.
-- Insira 8 registros na tabela tb_produtos, preenchendo a Chave Estrangeira para criar a relação com a tabela tb_categorias.
-- Faça um SELECT que retorne todes os produtos cujo valor seja maior do que R$ 100,00.
-- Faça um SELECT que retorne todes os produtos cujo valor esteja no intervalo R$ 70,00 e R$ 150,00.
-- Faça um SELECT utilizando o operador LIKE, buscando todes os produtos que possuam a letra C no atributo nome.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_produtos com os dados da tabela tb_categorias.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_produtos com os dados da tabela tb_categorias, onde traga apenas os produtos que pertençam a uma categoria específica (Exemplo: Todes os produtos que pertencem a categoria hidráulica).


-- Criação do Banco de Dados
CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;

-- Criação da tabela tb_categorias
CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao_categoria VARCHAR(255)
);

-- Criação da tabela tb_produtos
CREATE TABLE tb_produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    fabricante VARCHAR(100),
    estoque INT,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

-- Inserção de 5 categorias
INSERT INTO tb_categorias (nome_categoria, descricao_categoria) VALUES
('Elétrica', 'Produtos para instalações elétricas'),
('Hidráulica', 'Materiais e equipamentos hidráulicos'),
('Pintura', 'Tintas e acessórios para pintura'),
('Ferramentas', 'Ferramentas manuais e elétricas'),
('Construção Civil', 'Materiais para construção e acabamento');

-- Inserção de 8 produtos vinculados às categorias
INSERT INTO tb_produtos (nome_produto, valor, fabricante, estoque, id_categoria) VALUES
('Cabo Elétrico 10mm', 120.00, 'Fabricante A', 50, 1),
('Torneira de Cozinha', 80.00, 'Fabricante B', 70, 2),
('Tinta Acrílica 18L', 150.00, 'Fabricante C', 40, 3),
('Martelo', 90.00, 'Fabricante D', 100, 4),
('Cimento CP-II', 35.00, 'Fabricante E', 200, 5),
('Lixa para Madeira', 15.00, 'Fabricante F', 300, 3),
('Chave de Fenda', 25.00, 'Fabricante D', 150, 4),
('Canos PVC 3/4', 110.00, 'Fabricante B', 60, 2);

-- SELECT produtos com valor > R$100,00
SELECT * FROM tb_produtos 

WHERE valor > 100.00;

-- SELECT produtos com valor entre R$70,00 e R$150,00
SELECT * FROM tb_produtos 
WHERE valor BETWEEN 70.00 AND 150.00;

-- SELECT produtos que possuem letra 'C' no nome
SELECT * FROM tb_produtos 

WHERE nome_produto LIKE '%C%' -- Letra 'C' Maiúsculo

OR nome_produto LIKE '%c%';   -- Letra 'c' Minúsculo

-- SELECT INNER JOIN entre produtos e categorias
SELECT p.*, c.nome_categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria;

-- SELECT INNER JOIN filtrando produtos da categoria 'Hidráulica'
SELECT p.*, c.nome_categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = 'Hidráulica';