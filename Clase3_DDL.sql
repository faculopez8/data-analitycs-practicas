-- USE (nombre base de datos);

CREATE DATABASE Clase3_DDL;

USE Clase3_DDL;

-- DDL : Lenguaje de Definicion de Objetos/Datos
-- CREATE, ALTER y DROP

-- Ejemplo de Nomenclaturas :
-- Ordenes de Compra
-- PascalCase : OrdenesDeCompra
-- snakecase : ordenes_de_compra
-- camelCase : ordenesDeCompra

-- Case Sensitive : Sensible a mayusculas/minusculas

CREATE TABLE Clientes (
DNI INT /*IDENTITY (1,1) esto es el autoincremental*/ PRIMARY KEY, 
Nombre VARCHAR(50) NOT NULL,
Apellido VARCHAR(100) NOT NULL,
FechaNacimiento DATE,
Domicilio VARCHAR(100) 
);

SELECT * FROM Clientes;

-- DROP TABLE Clientes;

ALTER TABLE Clientes 
ADD Mail VARCHAR(100);

CREATE TABLE Ventas(
IdVenta INT IDENTITY (1,1) PRIMARY KEY,
Producto VARCHAR(50),
Empleado VARCHAR(50),
DNI INT,

CONSTRAINT FK_Ventas_Clientes
	FOREIGN KEY (DNI)
	REFERENCES Clientes(DNI)
);