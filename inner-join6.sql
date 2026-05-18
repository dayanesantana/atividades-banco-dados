CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias(
	id bigint AUTO_INCREMENT PRIMARY KEY,
	descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT,
curso VARCHAR(255) NOT NULL,
duracao_meses INT,
formato VARCHAR(255) NOT NULL,
preco DECIMAL(6,2) NOT NULL,
categoriaid BIGINT,
PRIMARY KEY(id),
FOREIGN KEY(categoriaid) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias(descricao) VALUES("Tecnologia");
INSERT INTO tb_categorias(descricao) VALUES("Idiomas");
INSERT INTO tb_categorias(descricao) VALUES("Saúde");
INSERT INTO tb_categorias(descricao) VALUES("IA");
INSERT INTO tb_categorias(descricao) VALUES("Marketing");

INSERT INTO tb_produtos(curso, duracao_meses, formato, preco, categoriaid)
VALUES("Java", 2, "Online", 129.90, 1);
INSERT INTO tb_produtos(curso, duracao_meses, formato, preco, categoriaid)
VALUES("Inglês", 8, "Presencial", 1289.78, 2);
INSERT INTO tb_produtos(curso, duracao_meses, formato, preco, categoriaid)
VALUES("Alimentação Saudável", 15, "Presencial", 2898.95, 3);
INSERT INTO tb_produtos(curso, duracao_meses, formato, preco, categoriaid)
VALUES("Claude", 1, "Online", 44.99, 4);
INSERT INTO tb_produtos(curso, duracao_meses, formato, preco, categoriaid)
VALUES("Social Media", 6, "Presencial", 899.99, 5);
INSERT INTO tb_produtos(curso, duracao_meses, formato, preco, categoriaid)
VALUES("Full Stack", 12, "Online", 3685.47, 1);
INSERT INTO tb_produtos(curso, duracao_meses, formato, preco, categoriaid)
VALUES("Francês", 5, "Online", 999.99, 2);
INSERT INTO tb_produtos(curso, duracao_meses, formato, preco, categoriaid)
VALUES("Análise de dados", 6, "Online", 678.25, 1);

SELECT * FROM tb_produtos;
SELECT * FROM tb_produtos WHERE preco > 500;
SELECT * FROM tb_produtos WHERE preco BETWEEN 600 AND 1000;
SELECT * FROM tb_produtos WHERE curso LIKE "%j%";

SELECT curso, formato, preco, tb_categorias.descricao
FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoriaid = tb_categorias.id;

SELECT curso, formato, preco, tb_categorias.descricao
FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoriaid = tb_categorias.id
WHERE tb_categorias.descricao = "Tecnologia";