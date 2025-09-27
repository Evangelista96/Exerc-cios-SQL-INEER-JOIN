-- Crie um banco de dados para uma plataforma de Cursos Online (EAD). O nome do Banco de dados deverá ter o seguinte nome db_curso_da_minha_vida. O sistema trabalhará com as informações dos produtos comercializados pela empresa. O sistema trabalhará com 2 tabelas tb_cursos e tb_categorias, que deverão estar relacionadas.
-- Boas Práticas:

-- Crie a tabela tb_categorias e determine pelo menos 2 atributos, além da Chave Primária, relevantes para classificar os produtos.
-- Crie a tabela tb_cursos e determine 4 atributos, além da Chave Primária, relevantes aos produtos da farmácia.
-- Não esqueça de criar a Foreign Key da tabela tb_categorias na tabela tb_cursos.
-- Insira 5 registros na tabela tb_categorias.
-- Insira 8 registros na tabela tb_cursos, preenchendo a Chave Estrangeira para criar a relação com a tabela tb_categorias.
-- Faça um SELECT que retorne todes os cursos cujo valor seja maior do que R$ 500,00.
-- Faça um SELECT que retorne todes os cursos cujo valor esteja no intervalo R$ 600,00 e R$ 1000,00.
-- Faça um SELECT utilizando o operador LIKE, buscando todes os cursos que possuam a letra J no atributo nome.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_cursos com os dados da tabela tb_categorias.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_cursos com os dados da tabela tb_categorias, onde traga apenas os produtos que pertençam a uma categoria específica (Exemplo: Todes os cursos que pertencem a categoria Java).

-- Criação do Banco de Dados
CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

-- Criação da tabela tb_categorias
CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(255)
);

-- Criação da tabela tb_cursos
CREATE TABLE tb_cursos (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome_curso VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    carga_horaria INT,
    instrutor VARCHAR(100),
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

-- Inserção das categorias
INSERT INTO tb_categorias (nome_categoria, descricao_categoria) VALUES
('Java', 'Cursos relacionados à linguagem Java e tecnologias'),
('Python', 'Cursos de Python e suas aplicações'),
('Banco de Dados', 'Cursos sobre SQL, NoSQL e administração de dados'),
('Desenvolvimento Web', 'Cursos de front-end e back-end'),
('Data Science', 'Cursos sobre ciência de dados e machine learning');

-- Inserção dos cursos
INSERT INTO tb_cursos (nome_curso, valor, carga_horaria, instrutor, id_categoria) VALUES
('Java Básico', 550.00, 40, 'Carlos Silva', 1),
('Java Avançado', 900.00, 60, 'Ana Paula', 1),
('Python para Iniciantes', 480.00, 35, 'Fernanda Lima', 2),
('SQL Essencial', 650.00, 30, 'Roberto Souza', 3),
('Desenvolvimento Front-end', 700.00, 45, 'Lucas Martins', 4),
('Machine Learning', 1100.00, 50, 'Patrícia Costa', 5),
('Python Data Analysis', 750.00, 40, 'João Pedro', 2),
('Java Web', 850.00, 55, 'Maria Oliveira', 1);

-- SELECT dos cursos com valor > R$ 500,00
SELECT * FROM tb_cursos 
WHERE valor > 500.00;

-- SELECT dos cursos com valor entre R$ 600,00 e R$ 1000,00
SELECT * FROM tb_cursos 

WHERE valor BETWEEN 600.00 AND 1000.00;

-- SELECT dos  cursos com letra 'J' no nome usando LIKE
SELECT * FROM tb_cursos 

WHERE nome_curso LIKE '%J%' -- Letra 'J' Maiúsculo

OR nome_curso LIKE '%j%'; -- Letra 'j' Minúsculo

-- SELECT INNER JOIN entre cursos e categorias
SELECT c.*, cat.nome_categoria FROM tb_cursos c
INNER JOIN tb_categorias cat ON c.id_categoria = cat.id_categoria;

-- SELECT INNER JOIN filtrando cursos da categoria 'Java'
SELECT c.*, cat.nome_categoria
FROM tb_cursos c
INNER JOIN tb_categorias cat ON c.id_categoria = cat.id_categoria
WHERE cat.nome_categoria = 'Java';