--tupla, linhas ou registros = registros em bancos, info em bancos;
 # aula 7 
 
 SELECT * FROM cursos;
 
 
 INSERT INTO cursos VALUE ( '1', 'HTML4', 'CURSO DE HTML4', '40', '2014'),
 ('2', 'JARVAS', 'CURSO DE AVA', '30', '2024'),
 ('3', 'PGP', 'CURTO SE PDP', '23', '2014');
 
 
 UPDATE cursos SET nome = 'JAVA' WHERE idcurso = '2';
UPDATE cursos SET descricao = 'CURSO DE JAVA' WHERE idcurso = '2';

UPDATE cursos SET nome = 'HTML5' WHERE idcurso = 1;
UPDATE cursos SET descricao = 'CURSO DE HTML5' WHERE idcurso = '1'; 

UPDATE cursos SET descricao = 'Curso de PHP' WHERE idcurso = 3;
UPDATE cursos SET nome = 'PHP' WHERE idcurso = 3; SELECT * FROM cursos;

INSERT INTO cursos VALUE ('4', 'Nube.js', 'cuso de nyde.js', '23', DEFAULT);

UPDATE cursos SET nome = 'node.js', descricao = 'CURSO DE NODE.JS', ano = 2025 WHERE idcurso = 4;

UPDATE cursos SET nome = 'PHP3' WHERE carga = 23 LIMIT 1; --LIMITE 1, serve para demonstrar que o limite de linhas atingidas é de apenas uma linha

DELETE FROM cursos WHERE idcurso = '3';

ALTER TABLE cursos MODIFY COLUMN idcurso INT NOT NULL AUTO_INCREMENT;
INSERT INTO cursos VALUE( '5', 'linux', 'curso de linux', '40', DEFAULT);

#removendo todas as linhas de uma tabela#

TRUNCATE TABLE cursos;--apaga todos os registros da tabela
SELECT * FROM cursos;