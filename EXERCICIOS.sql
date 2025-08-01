#SELECIONE TODAS AS MULHERES DA TABELA GAFANHOTOS
SELECT * FROM gafanhotos WHERE sexo  = 'F';  

#SELECIONE TODOS QUE NASCERAM ENTRE 01/01/2000 ATÉ 31/12/2015
SELECT * FROM gafanhotos WHERE nascimento BETWEEN '2000/01/01' AND '2015/12/31';

#SELECIONE TODOS OS HOMENS QUE TRABALHAM COMO PROGRAMADORES

SELECT * FROM gafanhotos WHERE sexo = 'M' AND profissao = 'PROGRAMADOR';

#SELECIONE AS MULHERES QUE NASCERAM NO BRASIL E QUE TEM O NOME INICIANDO COM J

SELECT * FROM gafanhotos WHERE sexo = 'F' AND nacionalidade = 'Brasil' AND nome LIKE 'j%';

#SELECIONE TODOS A NACIONALIDADE DE TODOS OS HOMENS QUE TEM SILVA NO SOBRENOME NÃO NASCERAM NO BRASIL E PESAM MENOS DE 100Kg

SELECT DISTINCT nacionalidade FROM gafanhotos WHERE nome LIKE '%SILVA%' AND nacionalidade NOT LIKE 'Brasil' AND peso < 100; 

SELECT * FROM gafanhotos WHERE nome LIKE '%silva%';  #para efeito de confirmação

#maior altura entre os homens no brasil

SELECT MAX(altura) FROM gafanhotos WHERE sexo = 'M';

#media de peso

SELECT AVG(peso) FROM gafanhotos;

#menor peso entre as mulheres que nasceram fora do brasil e entre 01/01/1990 e 31/12/2000

SELECT MIN(peso) FROM gafanhotos WHERE sexo = 'F' AND nascimento BETWEEN '1990/01/01' AND '2000/12/31';

#quantas mulheres tem mais de 1.90m 

SELECT COUNT(*) FROM gafanhotos WHERE sexo = 'F' AND altura > '1.90';