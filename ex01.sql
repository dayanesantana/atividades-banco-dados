CREATE DATABASE db_salao;

USE db_salao;

CREATE TABLE tb_funcionarios(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
cargo VARCHAR(255) NOT NULL,
salario DECIMAL (6,2) NOT NULL, 
admissao DATE,
PRIMARY KEY(id)
);

INSERT INTO tb_funcionarios (nome, cargo, salario, admissao)
VALUES ("Rosana Maria", "Gerente", 5000.00, "2022-05-24");
INSERT INTO tb_funcionarios (nome, cargo, salario, admissao)
VALUES ("Beatriz Pinheiro", "Manicure", 1800.00, "2023-10-11");
INSERT INTO tb_funcionarios (nome, cargo, salario, admissao)
VALUES ("Teresa Beleza", "Cabeleireira", 4500.00, "2018-04-05");
INSERT INTO tb_funcionarios (nome, cargo, salario, admissao)
VALUES ("Brenda Oliveira", "Copeira", 1750.00, "2024-07-21");
INSERT INTO tb_funcionarios (nome, cargo, salario, admissao)
VALUES ("Jéssica Camargo", "Recepcionista", 2300.00, "2023-11-05");

SELECT * FROM tb_funcionarios;
SELECT * FROM tb_funcionarios WHERE salario > 2000;
SELECT * FROM tb_funcionarios WHERE salario < 2000;

UPDATE tb_funcionarios SET salario = 2500.00 WHERE id = 5;

