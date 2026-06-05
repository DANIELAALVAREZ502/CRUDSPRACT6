CREATE DATABASE EscuelaAlumnosBD
GO

USE EscuelaAlumnosBD
GO

-- Tabla Alumno --
CREATE TABLE Alumno
(
    CodigoAlumno CHAR(8) PRIMARY KEY,
    PrimerNombre VARCHAR(20) NOT NULL,
    SegundoNombre VARCHAR(20),
    PrimerApellido VARCHAR(20) NOT NULL,
    SegundoApellido VARCHAR(20),
    Edad INT NOT NULL,
    Direccion VARCHAR(100) NOT NULL
);

-- Tabla Materia --
CREATE TABLE Materia
(
    CodigoMateria CHAR(5) PRIMARY KEY,
    NombreMateria VARCHAR(25) NOT NULL,
    UV INT NOT NULL,
    Prerequisitos VARCHAR(150)
);

SELECT * FROM Alumno
SELECT * FROM Materia
