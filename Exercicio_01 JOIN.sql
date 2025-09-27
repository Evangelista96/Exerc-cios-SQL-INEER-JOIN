-- Crie um banco de dados para um serviço de um Games Online. O nome do Banco de dados deverá ter o seguinte nome db_generation_game_online. O sistema trabalhará com as informações dos personagens do jogo. O sistema trabalhará com 2 tabelas tb_personagens e tb_classes, que deverão estar relacionadas.
-- Boas Práticas:

-- Crie a tabela tb_classes e determine pelo menos 2 atributos, além da Chave Primária, relevantes para classificar os personagens do Game Online.
-- Crie a tabela tb_personagens e determine 4 atributos, além da Chave Primária, relevantes aos personagens do Game Online.
-- Não esqueça de criar a Foreign Key da tabela tb_classes na tabela tb_personagens.
-- Insira 5 registros na tabela tb_classes.
-- Insira 8 registros na tabela tb_personagens, preenchendo a Chave Estrangeira para criar a relação com a tabela tb_classes.
-- Faça um SELECT que retorne todes os personagens cujo poder de ataque seja maior do que 2000.
-- Faça um SELECT que retorne todes os personagens cujo poder de defesa esteja no intervalo 1000 e 2000.
-- Faça um SELECT utilizando o operador LIKE, buscando todes os personagens que possuam a letra C no atributo nome.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_personagens com os dados da tabela tb_classes.
-- Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_personagens com os dados da tabela tb_classes, onde traga apenas os personagens que pertençam a uma classe específica (Exemplo: Todes os personagens da classe dos arqueiros).

 
 -- Cria o banco de dados
CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;
-- Cria a tabela tb_classes
CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    perfil VARCHAR(50) NOT NULL
);

-- Cria a tabela tb_personagens
CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nivel INT NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    classe_id BIGINT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);
-- Inserção dos 5 registros na tabela tb_classes
INSERT INTO tb_classes (nome, perfil) VALUES
('Paladino', 'Devoção'),
('Assassino', 'Sombra'),
('Clérigo', 'Fé'),
('Bárbaro', 'Fúria'),
('Bardo', 'Inspiração');

-- Inserção dos 8 registros na tabela tb_personagens
INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, classe_id) VALUES
('Chun-Li', 85, 2500, 1800, 1),
('Krato', 90, 3200, 1200, 2),
('Mario', 88, 2800, 1500, 3),
('Sackboy', 75, 1500, 2000, 4),
('Agent 47', 82, 2700, 2200, 1),
('Cloud Strife', 92, 3500, 1000, 2),
('Pac-Man', 80, 2300, 1900, 1),
('Link', 95, 3000, 2500, 5);
-- SELECT que retorna personagens com poder de ataque maior que 2000
SELECT * FROM tb_personagens 
WHERE poder_ataque > 2000;

-- SELECT que retorna personagens com poder de defesa entre 1000 e 2000
SELECT * FROM tb_personagens 
WHERE poder_defesa BETWEEN 1000 AND 2000;

-- SELECT usando LIKE para personagens com 'C' no nome
SELECT * FROM tb_personagens 
WHERE nome LIKE '%C%';

-- SELECT com INNER JOIN unindo as duas tabelas
SELECT p.*, c.nome AS classe_nome, c.perfil AS classe_perfil
FROM tb_personagens p 
INNER JOIN tb_classes c ON p.classe_id = c.id;

-- SELECT com INNER JOIN para Paladino
SELECT p.*, c.nome AS classe_nome, c.perfil AS classe_perfil
FROM tb_personagens p 
INNER JOIN tb_classes c ON p.classe_id = c.id 
WHERE c.nome = 'Paladino';
-- SELECT para ver todos os personagens com suas classes
SELECT p.nome AS personagem, p.nivel, p.poder_ataque, p.poder_defesa, 
       c.nome AS classe, c.perfil
FROM tb_personagens p 
INNER JOIN tb_classes c ON p.classe_id = c.id 
ORDER BY p.nivel DESC;
