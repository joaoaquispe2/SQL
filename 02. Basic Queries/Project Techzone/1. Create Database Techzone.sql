-- Crear Base de Datos

CREATE DATABASE techzone;

-- Crear Tablas

CREATE TABLE clientes (
	id_cliente int,
	nombre varchar(50),
	ciudad varchar(50),
	edad int
);

CREATE TABLE productos (
	id_producto int,
	producto varchar(100),
	categoria varchar(50),
	precio decimal(10,2)
);

CREATE TABLE ventas (
	id_venta int,
	id_cliente int,
	id_producto int,
	fecha date,
	cantidad int
);

-- Eliminar Base de Datos

DROP DATABASE techzone;