#CHAVE ESTRANGEIRA AULA 15

 USE cadastro;
 ALTER TABLE gafanhotos ADD COLUMN curso_preferido INT;#criação da chave estrangeira que irá vir da tabela cursos
 DESC gafanhotos;
 
 ALTER TABLE gafanhotos ADD FOREIGN KEY (curso_preferido) REFERENCES cursos(idcurso);#adicionando a chave estrangeira ao campo curso_preferido e trazendo a referência da tebela cursos do idcurso;
 
 SELECT * FROM cursos;
 
 UPDATE gafanhotos SET curso_preferido = '1' WHERE id = '4';
 
 SELECT * FROM gafanhotos WHERE id = '4';
 
 SELECT * FROM gafanhotos;
 
 DELETE FROM cursos WHERE idcurso = '6';# não se é possivel apagar um registro que tem relação;
 
 DELETE FROM cursos WHERE idcurso  = '25';# porém se é possivel apagar um registro que não tem relação;
 
 #junções
 
 SELECT gafanhotos.nome, gafanhotos.curso_preferido, cursos.nome FROM gafanhotos INNER JOIN cursos ON cursos.idcurso = gafanhotos.curso_preferido;# join = junção
  # selecione os nomes e cursos preferidos da tabela gafanhotos, além dos nome dos cursos da tabela cursos, e faça uma junção das tabelas gafanhotos e cursos, porém só quando o idcurso for igual ao curso_preferido
  # o ON da o sentido a ligação
  # pode escrever join ou inner join
  # se pode apelidar com "AS", exemplo;
  
  SELECT g.nome, g.curso_preferido, c.nome FROM gafanhotos AS g INNER JOIN cursos AS c ON c.idcurso = g.curso_preferido;
  # a tabela gafanhotos foi apelidada de g e a tabela cursos de c
  
 #outer join, trata os dados com relação e sem relação
 
   SELECT g.nome, g.curso_preferido, c.nome FROM gafanhotos AS g LEFT OUTER JOIN cursos AS c ON c.idcurso = g.curso_preferido;# o left dá a prioridade para a tabela da esquerda, assim tratando todos os nomes da tabela gafanhotos, mesmo aqueles que não tem relação com cursos
 
   SELECT g.nome, g.curso_preferido, c.nome FROM gafanhotos AS g RIGHT OUTER JOIN cursos AS c ON c.idcurso = g.curso_preferido;# o right dá a prioridade para a tabela da esquerda, assim tratando todos os cursos da tabela cursos, mesmo aqueles que não tem relação com gafanhotos
 
