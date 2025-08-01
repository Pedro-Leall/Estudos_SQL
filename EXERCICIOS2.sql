#Uma lista com as profissões dos gafanhotos e seus respectivos quantitativos

SELECT profissao, COUNT(*) FROM gafanhotos GROUP BY profissao ORDER BY COUNT(*) DESC;

#Quantos gafanhotos homens e quantas mulheres nasceram após 01/jan/2005

SELECT sexo, COUNT(*) FROM gafanhotos WHERE nascimento > '2005/01/01' GROUP BY sexo ORDER BY COUNT(*);

#Uma lista com os gafanhotos que nasceraam fora do Brasil, mostrando o país de origem e o total de pessoas nascidas lá. Só nos interessam os países que tiverem mais de 3 gafanhotos com essa nacionalidade

SELECT nacionalidade, COUNT(*) FROM gafanhotos WHERE nacionalidade NOT LIKE '%Brasil%' GROUP BY nacionalidade HAVING COUNT(*) > 3; 

#Uma lista agrupando pela altura dos gafanhotos, mostrando quantas pessoas pesam mais de 100Kg e que estão acima da média de altuar de todos os cadastros;

 SELECT altura, COUNT(*) FROM gafanhotos WHERE peso > 100 and altura > (SELECT AVG(altura) FROM gafanhotos) GROUP BY altura;