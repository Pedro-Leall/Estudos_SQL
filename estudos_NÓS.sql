USE cadastro;

UPDATE pessoas SET nome = 'PEDRO HENRIQUE LEAL DOS SANTOS' WHERE id = 1; -- PARA DAR ATUALIZAR

SELECT * FROM pessoas; -- PARA SELECIONAR UMA TABELA 

SELECT nome, nacionalidade FROM pessoas; -- PARA SELECIONAR ALGO EM ESPECIAL NA TABELA

SELECT * FROM pessoas WHERE sexo = 'F'; -- PARA SELECIONAR TUDO QUE TEM O ID == 1;

INSERT INTO pessoas ( nome, nascimento, sexo, peso, altura, nacionalidade) VALUE ('MIDROVIC', '2000/07/12' , 'F', 60, 1.89, DEFAULT); -- PARA ADICIONAR A TABELA

DELETE FROM pessoas WHERE id = 10; --PARA DELETAR ALGO EM ESPECIAL

CREATE TABLE biblioteca (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(20),
autor VARCHAR (30),
paginas INT,
genero ENUM ('ROMANCE', 'TERROR', 'DRAMA', 'AÇÃO', 'COMEDIA', 'QUADRINHO'),
preco FLOAT (6,2)
); 

UPDATE pessoas SET nacionalidade = DEFAULT WHERE nacionalidade = ''; --