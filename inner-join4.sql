CREATE DATABASE db_cidade_dos_vegetais;
USE db_cidade_dos_vegetais;

CREATE TABLE tb_categorias(
	id bigint AUTO_INCREMENT PRIMARY KEY,
	descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
quantidade INT,
preco DECIMAL(6,2) NOT NULL,
validade DATE,
categoriaid BIGINT,
PRIMARY KEY(id),
FOREIGN KEY(categoriaid) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias(descricao) VALUES("Tubérculos");
INSERT INTO tb_categorias(descricao) VALUES("Legumes");
INSERT INTO tb_categorias(descricao) VALUES("Frutas");
INSERT INTO tb_categorias(descricao) VALUES("Folhas");
INSERT INTO tb_categorias(descricao) VALUES("Leguminosas");

INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Mandioca", 12, 8.59, "2026-07-23", 1);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Morango", 19,  8.99, "2026-06-06", 3);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Alface", 5, 4.99, "2026-06-28", 4);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Ervilha", 14, 11.99, "2026-09-24", 5);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Tangerina Importada", 26, 58.96, "2026-07-12", 3);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Brócoli Importado", 24, 63.99, "2026-06-01", 2);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Tamara", 50, 89.99, "2026-08-08", 3);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Feijão vermelho", 12, 152.90, "2026-10-23", 5);

SELECT * FROM tb_produtos;
SELECT * FROM tb_produtos WHERE preco > 50;
SELECT * FROM tb_produtos WHERE preco BETWEEN 50 AND 150;
SELECT * FROM tb_produtos WHERE nome LIKE "%c%";

SELECT nome, quantidade, preco, tb_categorias.descricao
FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoriaid = tb_categorias.id;

SELECT nome, quantidade, preco, tb_categorias.descricao
FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoriaid = tb_categorias.id
WHERE tb_categorias.descricao = "Frutas";