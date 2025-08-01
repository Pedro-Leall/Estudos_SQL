USE cadastro;
SELECT DISTINCT(nacionalidade) FROM gafanhotos ORDER BY nacionalidade; #comando de distinção

#AGRUPAMENTOS DE REGISTROS

SELECT carga, COUNT(nome) FROM cursos GROUP BY carga ORDER BY carga; #selecionar e agrupar as cargas, além de contar a quantidade de nomes em cada agrupamento;


SELECT carga, totaulas, COUNT(*) FROM cursos WHERE totaulas = 30 GROUP BY carga; # selecionar carga e totaulas da tabela cursos, apenas aonde o totaulas fro maior doq trinta, e agrupar por carga

# da para selecionar quem dá para agrupar

# agrupando e agregando

SELECT ano, COUNT(*) FROM cursos GROUP BY ano HAVING COUNT(ano) >= 5 ORDER BY COUNT(*) DESC; #selecionar o ano e contar da tabela cursos e agrpar por ano, entretando só se é agrupado se a contagem de registros de ano for igual ou superior a 5, e logo após ordenar pela quantidade

#o having é usado como o where para o select, ele auxilia na escolha de registros, porém ele só pode ser usado em registros previamente agrupados

#testes

SELECT * FROM cursos;

SELECT nome, descricao, COUNT(*) FROM cursos GROUP BY nome HAVING nome LIKE '%PHP%';

SELECT * from gafanhotos; 

SELECT profissao, COUNT(*) FROM gafanhotos GROUP BY profissao ORDER BY COUNT(*) DESC;

SELECT nacionalidade FROM gafanhotos GROUP BY nacionalidade;

SELECT peso, COUNT(*) FROM gafanhotos GROUP BY peso HAVING peso > 80;

#voltando a aula
#se pode fundir selects
SELECT carga, COUNT(*) FROM cursos GROUP BY carga HAVING carga > (SELECT AVG(carga) FROM cursos) ORDER BY COUNT(*);# selecionando a carga e contando ela aparece na tabela curso, agrupando por carga porém só aonde a mesma for maior que a média das cargas (todas as cargas somadas divididas pela quantidade), e ordenar a visualização por número de vezes que ela aparece

 