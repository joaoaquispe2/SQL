-- Agrupar

/*
Dentro de las consultas realizadas se puede
agrupar los registros por ciertas columnas
usando la cláusula GROUP BY. Se usa siempre
con funciones de agregación
*/

SELECT codigo_ca, avg(codigo_at) AS promedio_codigo_at FROM tb_articulos
GROUP BY codigo_ca;

SELECT codigo_ca, sum(codigo_um) AS suma_codigo_um FROM tb_articulos
GROUP BY codigo_ca;