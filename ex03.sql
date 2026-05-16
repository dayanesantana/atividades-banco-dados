CREATE DATABASE db_escola;
USE db_escola;

CREATE TABLE tb_alunos(
matricula BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
nascimento DATE,
turma INT,
media DECIMAL (2,2),
PRIMARY KEY(matricula)
);

ALTER TABLE tb_alunos MODIFY media DECIMAL(6,2);

INSERT INTO tb_alunos (nome, nascimento, turma, media)
VALUES ("Yasmim Gabrielle", "2011-07-24", 8, 8.5);
INSERT INTO tb_alunos (nome, nascimento, turma, media)
VALUES ("Maria Clara", "2013-09-15", 6, 7.3);
INSERT INTO tb_alunos (nome, nascimento, turma, media)
VALUES ("Benicio Prado", "2012-06-18", 7, 6.5);
INSERT INTO tb_alunos (nome, nascimento, turma, media)
VALUES ("Théo Lima", "2011-03-23", 8, 8.0);
INSERT INTO tb_alunos (nome, nascimento, turma, media)
VALUES ("Olivia Medeiros", "2017-01-25", 3, 5.5);
INSERT INTO tb_alunos (nome, nascimento, turma, media)
VALUES ("Rael Santos", "2015-10-19", 5, 7.0);
INSERT INTO tb_alunos (nome, nascimento, turma, media)
VALUES ("Luisa Sonza", "2018-11-28", 2, 7.8);
INSERT INTO tb_alunos (nome, nascimento, turma, media)
VALUES ("Pedro Sampaio", "2014-07-27", 4, 5.5);

SELECT * FROM tb_alunos;
SELECT * FROM tb_alunos WHERE media > 7.0;
SELECT * FROM tb_alunos WHERE media < 7.0;

UPDATE tb_alunos SET media = 7.5 WHERE matricula = 3;