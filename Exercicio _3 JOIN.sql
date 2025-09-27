-- Crie um banco de dados para um serviço de uma Farmácia. O nome do Banco de dados deverá ter o seguinte nome db_farmacia_bem_estar. O sistema trabalhará com as informações dos produtos comercializados pela empresa. O sistema trabalhará com 2 tabelas tb_produtos e tb_categorias, que deverão estar relacionadas.

-- Boas Práticas:

-- Crie a tabela tb_categorias e determine pelo menos 2 atributos, além da Chave Primária, relevantes para classificar os produtos.
-- Crie a tabela tb_produtos e determine 4 atributos, além da Chave Primária, relevantes aos produtos da farmácia.
-- Não esqueça de criar a Foreign Key da tabela tb_categorias na tabela tb_produtos.
-- Insira 5 registros na tabela tb_categorias.
-- Insira 8 registros na tabela tb_produtos, preenchendo a Chave Estrangeira para criar a relação com a tabela tb_categorias.
-- Faça um SELECT que retorne todes os produtos cujo valor seja maior do que R$ 50,00.
-- Faça um SELECT que retorne todes os produtos cujo valor esteja no intervalo R$ 5,00 e R$ 60,00.
-- Faça um SELECT utilizando o operador LIKE, buscando todes os produtos que possuam a letra C no atributo nome.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_produtos com os dados da tabela tb_categorias.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_produtos com os dados da tabela tb_categorias, onde traga apenas os produtos que pertençam a uma categoria específica (Exemplo: Todes os produtos que pertencem a categoria cosméticos)


-- Criação do Banco de Dados
CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

-- Criação da tabela tb_categorias
CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao_categoria VARCHAR(255)
);

-- Criação da tabela tb_produtos 
CREATE TABLE tb_produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produtos VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    fabricante VARCHAR(100),
    estoque INT,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

-- Inserção de 5 categorias
INSERT INTO tb_categorias (nome_categoria, descricao_categoria) VALUES
('Medicamentos', 'Produtos para tratamento e prevenção de doenças'),
('Cosméticos', 'Produtos para cuidados pessoais e estéticos'),
('Higiene', 'Produtos de limpeza e higiene pessoal'),
('Suplementos', 'Vitaminas e suplementos alimentares'),
('Materiais de Enfermagem', 'Itens hospitalares e de primeiros socorros');

-- Inserção de 8 produtos com categorias
INSERT INTO tb_produtos (nome_produto, valor, fabricante, estoque, id_categoria) VALUES
('Paracetamol 500mg', 12.50, 'Farmaceutica X', 100, 1),
('Protetor Solar FPS 30', 45.90, 'Cosméticos Y', 50, 2),
('Sabonete Líquido', 7.50, 'Higiene Clean', 200, 3),
('Multivitamínico', 62.00, 'Saúde Total', 80, 4),
('Máscara Cirúrgica', 35.00, 'Materiais Médicos Z', 150, 5),
('Desodorante Aerosol', 25.00, 'Cosméticos Y', 70, 2),
('Antisséptico Bucal', 18.90, 'Farmaceutica X', 90, 3),
('Ômega 3', 105.00, 'Saúde Total', 60, 4);

-- SELECT produtos com valor > R$50,00
SELECT * FROM tb_produtos 
WHERE valor > 50.00;

-- SELECT de produtos com valor entre R$5,00 e R$60,00
SELECT * FROM tb_produtos 
WHERE valor BETWEEN 5.00 AND 60.00;

-- SELECT de produtos que possuem letra 'C' no nome usando LIKE
SELECT * FROM tb_produtos 
WHERE nome_produto LIKE '%C%' -- Letra 'C' Maiúsculo
OR nome_produto LIKE '%c%';   -- Letra 'c' Minúsculo

-- SELECT com INNER JOIN entre produtos e categorias
SELECT p.*, c.nome_categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria;

-- SELECT com INNER JOIN fazendo filtro de produtos da categoria 'Cosméticos'
SELECT p.*, c.nome_categoria FROM tb_produtos p
INNER JOIN tb_categorias c ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = 'Cosméticos';