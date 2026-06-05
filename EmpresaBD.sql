CREATE DATABASE EmpresaDB;
GO

USE EmpresaDB;
GO

CREATE TABLE Trabajador
(
    CodigoTrabajador VARCHAR(10) PRIMARY KEY,
    NombreTrabajador VARCHAR(100),
    HorasTrabajadas INT,
    PagoPorHora DECIMAL(10,2),
    SueldoSemanal DECIMAL(10,2)
);