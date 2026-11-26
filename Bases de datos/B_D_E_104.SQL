--COMO SE USA GROUP BY?

--LA SINTAXIS BASICA REQUIERE QUE TODAS LAS COLUMNAS EN SELECT que no sean funciones de agregacion esten incluidas en group BY
--Sintaxis correcta

--Consulta la cantidad de personas que trabajan en cada departamento

SELECT departamento, COUNT(*) as total
FROM t_personal
GROUP BY departamento;

-- ERROR: SEMANTICAMENTE INCORRECTO (nombre no esta en group by)

-- LA RESPUESTA RECIBIDA INCLUYE UN NOMBRE, LO QUE LA HACE INCOHERENTES

SELECT departamento, nombre, 
       COUNT(*)  
FROM t_personal
GROUP BY departamento;

-- sintaxis correcta

SELECT departamento, 
       COUNT(*) AS total
FROM t_personal
GROUP BY departamento
HAVING COUNT(*) > 170;

--ERROR: SINTAXIS INCORRECTA (WHERE NO PUEDE USAR FUNCIONES DE AGREGACION)

SELECT departamento, COUNT(*) AS total
FROM t_personal
WHERE COUNT (*) > 5  -- ERROR 
GROUP BY departamento;


-- ejemplo 1 CONTAR PERSONAS POR CIUDAD

SELECT ciudad, COUNT(*) AS Cantidad
FROM t_personal
GROUP BY ciudad;

-- ejemplo 2 VENTAS TOTALES POR VENDEOR

SELECT vendedor, SUM(precio) AS ventas_totales
FROM t_venta
GROUP BY vendedor
ORDER BY ventas_totales DESC;

--EJEMPLO 3 promedio de sueldo por ciudad, pero solo de aquellas en que el promedio es superior a 1.500.000

SELECT ciudad, AVG(sueldo) AS sueldo_promedio
FROM t_personal
GROUP BY ciudad
HAVING AVG(sueldo) > 1500000;

-- EJEMPLO 4 obtener la cantidad de personas que trabajan en cada uno de los departamentos
-- por ciudad, ordenando por departamento y ciudad (agrupar por multiples columnas).

SELECT departamento, ciudad, COUNT(*) AS personas
FROM t_personal
GROUP BY departamento, ciudad
ORDER BY departamento, ciudad;

-- EJEMPLO 5 Desplegar las distintas categorias, indicando cuantos productos tiene cada categoria y el precio promedio
-- de estos productos, considerando solo aquellos productos con stock mayor a 0 y solo de aquellas categorias que tengan mas de
-- 5 productos, ordenado por precio promedio de forma descendente.

SELECT categoria, COUNT(*) as productos, AVG(precio) as precio_promedio
FROM t_producto
WHERE stock > 0
GROUP BY categoria
HAVING COUNT(*) >= 5
ORDER BY precio_promedio DESC;

-- EJEMPLO 6 encontrar para cada cliente la fecha del primer pedido, la fecha del ultimo pedido
-- y la cantidad de compras realizadas.

SELECT cliente,
       MIN(fecha_pedido) AS primera_compra,
       MAX(fecha_pedido) AS ultima_compra,
       COUNT(*) AS total_compras
FROM t_pedido
GROUP BY cliente;


-- EJERCICIO 1 cuente cuanto empleado hay en cada ciudad

SELECT ciudad,  
       COUNT(*) as Personas
FROM t_personal
GROUP BY ciudad;


-- EJERCICIO 2 se requiere contabilizar la cantidad de pedido que ah realizado cada cliente

SELECT cliente, COUNT(total_pedido) AS total_pedidos
FROM t_pedido
GROUP BY cliente;