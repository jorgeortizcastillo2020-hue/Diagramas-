COMO SE USA GROUP BY?

LA SINTAXIS BASICA REQUIERE QUE TODAS LAS COLUMNAS EN SELECT que no sean funciones de agregacion esten incluidas en group BY
Sintaxis correcta

Consulta la cantidad de personas que trabajan en cada departamento

SELECT departamento, COUNT(*) as total
FROM t_personal
GROUP BY departamento;

CUANDOSE SE USA GROUP BY?

se usa cuando necesitas:

Calcular totales, promedio o conteo por categorias
resumir dato de multiples filas en estadisticas
encontrar valores maximos/minimos por grupo
generar reportes
analizar datos agrupados por criterio especifico