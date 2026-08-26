-- Funciones de Fechas

/*
A. Current Date, Time y Timestamp
Permite devolver la fecha actual, la
hora actual respectivamente y el momento
exacto respectivamente
*/

SELECT current_date;

SELECT current_time;

SELECT current_timestamp;

/*
B. Extract
Permite obtener diversas partes de una fecha
como el día, hora, mes, etc. Para ello usamos
la función con la cláusula FROM de la fecha 
de la cual querramos extraer datos
*/

SELECT extract(year from current_timestamp);

SELECT extract(month from current_timestamp);

SELECT extract(week from current_timestamp);

SELECT extract(day from current_timestamp);

SELECT extract(hour from current_timestamp);

SELECT extract(minute from current_timestamp);

SELECT extract(second from current_timestamp);

SELECT extract(century from current_timestamp);

SELECT extract(quarter from current_timestamp);

/*
C. Date Trunc
Sirve para recortar un valor de fecha u hora 
a una unidad de tiempo específica como año, mes u hora.
Este corte lleva al inicio del tiempo en el que estás
recortando (si truncas al mes te llevará al primer 
día de ese mes)
*/

SELECT date_trunc('hour', '2023-09-10 14:32:25'::timestamp);

SELECT date_trunc('year', '2023-09-10 14:32:25'::timestamp);

/* 
La fución ::timestamp transforma un formato de
string o numérico a formato fecha-hora
*/

/*
D. Age
Permite determinar la edad de una persona dependiendo
del tiempo que ha pasado de una fecha a otra. Puedes
extraer el año con la funcion EXTRACT
*/

SELECT age(current_date, '2003-01-17 14:32:25'::timestamp);

SELECT extract(year from age(current_date, '2003-01-17 14:32:25'::timestamp));