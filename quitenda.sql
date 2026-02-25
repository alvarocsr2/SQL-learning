CREATE DATABASE db_quitanda;

USE db_quitanda;

CREATE TABLE tb_produtos(
    id bigint AUTO_INCREMENT, 
    nome varchar(255) NOT NULL,
    quantidade int,
    data_validade date,
    preco decimal NOT NULL,
    PRIMARY KEY(id)
);

INSERT INTO tb_produtos( nome, quantidade , data_validade, preco)
VALUES ("kiwi",1000, "2026-03-25", 25.00);

INSERT INTO tb_produtos( nome, quantidade , data_validade, preco)
VALUES ("banana",15000, "2026-03-24", 12.50),
	   ("morango",5000, "2026-03-24", 22.00),
       ("Alface",500, "2026-03-1", 6.50),
	   ("beterraba", 4000, "2026-03-24",9.50);

SELECT * FROM tb_produtos WHERE preco > 20.00 ;
SELECT * FROM tb_produtos WHERE nome = "banana" AND preco  = 12.50 ;
SELECT * FROM tb_produtos WHERE nome = "banana" OR preco < 20.50 ;
SELECT * FROM tb_produtos WHERE nome != "banana";
SELECT nome, DATE_FORMAT(data_validade,'%d/%m/%y') AS Data_Validade,
CONCAT('R$',FORMAT(preco, 2, 'PT_BR'))AS Preco
 FROM tb_produtos;

UPDATE tb_produtos SET preco =	8.99 WHERE id = 1;

SET SQL_SAFE_UPDATES = 1;	
DELETE FROM tb_produtos WHERE id = 0;
-- Comandos Estruturais 
ALTER TABLE tb_produtos MODIFY preco decimal(6,2);

ALTER TABLE tb_produtos ADD descricao varchar(500);

ALTER TABLE tb_produtos CHANGE descricao descricao_produto varchar(500);

ALTER TABLE tb_produtos DROP descricao_produto;

-- comando alter table faz alteração em valores fixos, usando o "modify" seguindo do nome da variavel e a função,
-- como por exemplo a decimal acima seguindo parametro de alteração para 
-- ("quantide de casa de numeros  ","numeros restantes após a virgula") função para decimal