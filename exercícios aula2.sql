-- =====================================
-- Script: exercicios_Generation.sql
-- Descrição: Queries dos exercícios de banco de dados
-- Autor: Álvaro César Maximiano Moreira
-- Data: 2026/24/02
-- =====================================


-- =============================
-- EXERCÍCIO 1
-- =============================
CREATE DATABASE db_RH;
USE db_RH;
CREATE TABLE colaboradores(
id bigint AUTO_INCREMENT PRIMARY KEY,
nome varchar(255) NOT NULL,
cpf char(11)  NOT NULL UNIQUE,
data_admissao date NOT NULL,
cargo varchar(255),
salario decimal(6,2) NOT NULL,
CHECK (cpf REGEXP '^[0-9]{11}$')
);
ALTER TABLE colaboradores MODIFY salario decimal(6,3);

 INSERT INTO colaboradores(nome,cpf,data_admissao,cargo,salario)
 VALUES ("Erick Bryan da Mota","55012058747", "2025-03-30","Engenheiro Pleno",6.000),
		("Thomas Luan Marcos da Mata","67978972704","2022-05-11","Tech-Lead",11.000),
        ("Giovana Nicole Souza","94244371702","2024-11-23"," UX UI Designer",3.000),
        ("Cecília Giovana Aline Fernandes","90124889743","2025-11-15","Junior Front-End",3.500),
        ("Yuri Filipe Caio Moura","87763791756","2020-01-07","Chefe de departamentos",22.000);
 
 SELECT * FROM colaboradores;
 SELECT * FROM colaboradores WHERE salario < 2.000;
SELECT * FROM colaboradores WHERE salario > 2.000;
UPDATE colaboradores SET cargo = "Front-end Pleno" WHERE id = 14;
UPDATE colaboradores SET salario = 5.000 WHERE id = 14;
-- ==========================================================-- ==========================================================


-- =============================
-- EXERCÍCIO 2
-- =============================
CREATE DATABASE db_sneakershop;
USE  db_sneakershop;

CREATE TABLE produtos(
id bigint AUTO_INCREMENT PRIMARY KEY,
nome_tenis varchar(255) NOT NULL,
marca varchar(255)  NOT NULL ,
cor varchar(255) NOT NULL,
tamanho int(2),
valor decimal(6,3) NOT NULL
);
ALTER TABLE produtos MODIFY valor decimal(6,2);

INSERT INTO produtos(nome_tenis,marca,cor,tamanho,valor)
 VALUES ("Air-Force 1 classic","Nike","White",41,750.00),
		("Puma Disc","Puma","White/Red",43,350.00),	
        ("Yeezy classic","Adidas","Black/Brown",41,600.00),
        ("Puma Suede Classic XX1","Puma","Black",40,500.00),
		("Nike Shox Tl","Nike","Black",38,1400.00),
        ("Adidas Gazelle","Adidas","Red",35,899.99),
        ("NB 725 Reflection","NewBalance","Green/white",41,600.00),
        ("NB 2002R Protection","NewBalance","Navy Blue/gray",44,750.00);
        
        SELECT * FROM produtos;
        UPDATE produtos SET valor = 699.99 WHERE id = 8;
-- ==========================================================-- ==========================================================

-- =============================
-- EXERCÍCIO 3
-- =============================
CREATE DATABASE db_escola;
USE db_escola;

CREATE TABLE alunos(
id bigint AUTO_INCREMENT PRIMARY KEY,
nome_aluno varchar(255),
num_matricula int,
num_turma int(3),
media_nota decimal(2,1),
frequencia varchar(255)
);

INSERT INTO alunos(nome_aluno,num_matricula,num_turma,media_nota,frequencia)
 VALUES ("Álvaro César Maximiano Moreira",20213002021,902,8.7,"93%"),
		("Livia Andrade", 2013090355,902,8.5,"80%"),
        ("Maria Eduarda Santos",2012005396,904,9.0,"95%"),
        ("Ramon Valdez",20120040901,808,7.0,"78%"),
        ("Aline Domingues",20140010700,809,7.5,"75%"),
        ("Rebecca Lavinia",20130301122,801,9.0,"91%"),
        ("Luan Silva Santos",20140302210,900,6.5,"73%"),
        ("Saul Goodman",201203040992,804,7.0,"85%");
        
        SELECT * FROM alunos;
        SELECT * FROM alunos WHERE media_nota < 7.0;
		SELECT * FROM alunos WHERE media_nota > 7.0;
        
		UPDATE alunos SET frequencia = "80%" WHERE id = 4;
		ALTER TABLE alunos CHANGE num_matricula Num_matricula bigint ;