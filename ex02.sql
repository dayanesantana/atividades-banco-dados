CREATE DATABASE db_nike;
USE db_nike;

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT,
produto VARCHAR(255) NOT NULL,
cor VARCHAR(255),
tamanho VARCHAR(255) NOT NULL,
preco DECIMAL (6,2) NOT NULL,
PRIMARY KEY(id)
);

INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Calça", "Preto", "M", 649.99);
INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Saia", "Azul", "P", 239.99);
INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Short", "Branco", "G", 144.99);
INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Blusa", "Rosa", "P", 119.99);
INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Jaqueta", "Preto", "M", 999.99);
INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Tênis", "Preto", "36", 1299.99);
INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Sandália", "Preto", "36", 349.99);
INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Chinela", "Azul", "38", 99.99);
INSERT INTO tb_produtos (produto, cor, tamanho, preco)
VALUE ("Meia", "Branco", "M", 69.99);

SELECT * FROM tb_produtos;
SELECT * FROM tb_produtos WHERE preco > 500;
SELECT * FROM tb_produtos WHERE preco < 500;

UPDATE tb_produtos SET cor = "Roxo" WHERE id = 8;