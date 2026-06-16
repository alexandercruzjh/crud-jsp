CREATE DATABASE colegio;
USE colegio;

CREATE TABLE alumnos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    edad INT NOT NULL,
    carrera VARCHAR(100) NOT NULL
);

INSERT INTO alumnos(nombres, apellidos, edad, carrera)
VALUES
('Juan', 'Perez', 20, 'Ingeniería de Sistemas'),
('Maria', 'Lopez', 22, 'Administración');