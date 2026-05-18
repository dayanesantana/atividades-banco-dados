CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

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

INSERT INTO tb_categorias(descricao) VALUES("Medicamentos");
INSERT INTO tb_categorias(descricao) VALUES("Controlados");
INSERT INTO tb_categorias(descricao) VALUES("Skincare");
INSERT INTO tb_categorias(descricao) VALUES("Vitaminas");
INSERT INTO tb_categorias(descricao) VALUES("Higiene");

INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Roacutan", 12, 189.89, "2028-10-14", 2);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Novalgina", 85, 15.99, "2027-12-29", 1);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Retinol", 37, 99.99, "2029-01-23", 3);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Centrum", 24, 19.99, "2027-09-02", 4);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Desodorante Aerosol", 55, 16.90, "2028-02-18", 5);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Rivotril", 19, 129.90, "2027-11-21", 2);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Hidratante", 85, 47.89, "2028-05-24", 3);
INSERT INTO tb_produtos(nome, quantidade, preco, validade, categoriaid)
VALUES("Neosoro", 133, 5.99, "2027-05-19", 1);

SELECT * FROM tb_produtos;
SELECT * FROM tb_produtos WHERE preco > 50;
SELECT * FROM tb_produtos WHERE preco BETWEEN 5 AND 60;
SELECT * FROM tb_produtos WHERE nome LIKE "%c%";

SELECT nome, preco, quantidade, tb_categorias.descricao
FROM tb_produtos INNER JOIN tb_categorias 
ON tb_produtos.categoriaid = tb_categorias.id;

SELECT nome, preco, quantidade, tb_categorias.descricao
FROM tb_produtos INNER JOIN tb_categorias 
ON tb_produtos.categoriaid = tb_categorias.id
WHERE tb_categorias.descricao = "Skincare";