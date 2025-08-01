USE cadastro;
SELECT * FROM cursos;

ALTER TABLE pessoas
ADD COLUMN profissao VARCHAR(10) AFTER nome; --para Adicionar uma nova coluna, em especial após a coluna nome

DROP COLUMN profissao;

DESC pessoas; --para descrever a tabela

ALTER TABLE pessoas ADD COLUMN sobrenome VARCHAR (15) FIRST; -- adicionar uma nova coluna como primeira
UPDATE pessoas SET profissao = DEFAULT WHERE profissao = '';

ALTER TABLE pessoas MODIFY COLUMN profissao VARCHAR(20) NOT NULL DEFAULT 'desempregado'; -- para modificar a estrutura de uma coluna

ALTER TABLE pessoas CHANGE COLUMN profissao cargo VARCHAR(20) NOT NULL DEFAULT 'desempregado'; --para alterar o nome da coluna

ALTER TABLE pessoas RENAME TO people; --para alterar o nome da tabela

CREATE TABLE IF NOT EXISTS cursos ( 
nome VARCHAR(30) NOT NULL UNIQUE, 
descricao TEXT,
carga INT UNSIGNED, 
ano YEAR DEFAULT '2016'
) DEFAULT CHARSET = UTF8;

/*
CREATE TABLE IF NOT EXISTS cursos ( --Se não existir
nome VARCHAR(30) NOT NULL UNIQUE, //uniq_e serve para não existir registros iguais
descricao TEXT,
carga INT UNSIGNED, --para aceitar apenas numeros possitivos e poupar espaço na memoria
totaulas INT,
ano YEAR DEFAULT '2016'
) DEFAULT CHARSET = UTF8;
*/

ALTER TABLE cursos ADD COLUMN idcurso INT FIRST;

ALTER TABLE cursos ADD PRIMARY KEY (idcurso);--para adicionar uma chave primaria

SELECT * FROM cursos;
DESC cursos;

CREATE TABLE if NOT EXISTS teste( id INT );

DROP TABLE if EXISTS teste;

SELECT * FROM cursos WHERE nome = 'PHP';

