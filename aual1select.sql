USE cadastro;
SELECT nome, carga, ano FROM cursos ORDER BY ano, nome desc; #vai ordem pela ORDEm do nome, desc serve para demonstrar que esta sendo selecionado de forma decrecente, do maior ao menor, do z ao a

SELECT * FROM cursos WHERE ano = 2016; #selecione tudo da tabela cursos onde o ano for igual a 2016

SELECT nome, ano, carga FROM cursos WHERE ano <= 2016 ORDER BY carga, nome; #selecione todos os nomes, anos e cargas da tabela curso, onde o ano for menor ou igual a 2016, e mostre por carga e nome, do menor ao maior;

SELECT nome, ano, carga FROM cursos WHERE ano >= 2016 ORDER BY carga, nome; # maior que;

SELECT nome, ano, carga FROM cursos WHERE ano != 2016 ORDER BY carga, nome; #diferente dê

SELECT nome, ano, carga FROM cursos WHERE ano <> 2016 ORDER BY carga, nome; #diferente dê;

SELECT * FROM cursos WHERE ano BETWEEN 2014 AND 2016 ORDER BY ano desc, nome; #entre;

SELECT * FROM cursos WHERE ano IN (2014, 2016, 2010) ORDER BY ano; #valores = ao requerimento; 
#query = uma solicitação

#operadores logicos

SELECT * FROM cursos WHERE carga > 35 AND totaulas <30; # operador e;
SELECT * FROM cursos WHERE carga > 35 OR totaulas <30; # operador ou;

USE cadastro;
SELECT * FROM cursos;
SELECT * FROM cursos WHERE ano < 2016 AND totaulas > 40;
DESC cursos;


#OPERADOR LIKE

SELECT * FROM cursos WHERE nome LIKE 'P%'; #SELECIONA TODOS OS CURSOS QUE COMEÇAM COM P; 

#LIKE = PARECIDO; %= NENHUM OU VARIOS CARACTERES;

SELECT * FROM cursos WHERE nome LIKE '%P'; #SELECIONA TODOS OS CURSOS QUE TERMINAM COM P; 

# EXPLICAÇÃO, SELECIONE TODOS AS COLUNAS EM QUE O NOME É ALGUM OU ALGUNS CARACTERES E AO SEGUIR UM P;

SELECT * FROM cursos WHERE nome LIKE '%A%';    #SELECIONA TUDO QUE TEM A EM QUALQUER LUGAR 

SELECT * FROM cursos WHERE nome NOT LIKE '%A%';    #SELECIONA TUDO QUE NÃO TEM A 

SELECT * FROM cursos WHERE nome LIKE 'PHP_';    #SELECIONA TUDO QUE COMEÇAM COM PHP E OBRIGATORIAMNETE TEM ALGUM CARACTER PÓS  

# _ = CARACTER CORINGA, OBRIGA A TER ALGUM CARACTER PÓS;

#DISTINCT PARA DESTINGUIR

SELECT DISTINCT nacionalidade FROM gafanhotos; # ele me mostrara uma lista de locais na base de dados

#função de agregação count, para contar
SELECT COUNT(*) FROM cursos; #quantos registro tem na tabela cursos

SELECT COUNT(*) FROM cursos WHERE carga > 40;#quantos cursos tem a carga mair que 40

#MAX = maximo dentro de um campo MIN= menor dentro de um campo

SELECT MAX(carga) FROM cursos;# selecione o valor maximo presente no valor carga na tabela cursos

SELECT MIN(carga) FROM cursos;# selecione o valor minimo presente no valor carga na tabela cursos

SELECT MAX(totaulas) FROM cursos;

USE cadastro;

SELECT nome, MIN(totaulas) FROM cursos WHERE ano = '2016';
SELECT * FROM cursos;

#SUM = SOMAR		

SELECT SUM(totaulas) FROM cursos;#operador para somar todos os campos escolhidos

#AVG = MÉDIA

SELECT AVG(totaulas) FROM cursos WHERE ano = '2016';

SELECT AVG(totaulas) FROM cursos WHERE nome LIKE 'P%P_';#selecione a média de aulas presentes na tabela cursos que comecem com P tenham algum ou nenhum caracter e depois tenha outro P e obrigatoriamente tenha algo depois
