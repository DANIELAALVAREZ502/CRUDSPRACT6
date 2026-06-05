CREATE DATABASE EmpresaBD
GO

USE EmpresaBD
GO

CREATE TABLE Trabajador
(
    CodigoTrabajador CHAR(5) PRIMARY KEY,
    NombreTrabajador VARCHAR(50) NOT NULL,
    HorasTrabajadas INT NOT NULL,
    PagoHora DECIMAL(10,2) NOT NULL,
    SueldoSemanal DECIMAL(10,2) NOT NULL
);

SELECT * FROM Trabajador