
-- sistema_gestion_alumnos.sql
-- Crea las tablas necesarias para un sistema simple de gestión de alumnos y sus exámenes

CREATE DATABASE IF NOT EXISTS gestion_alumnos;
USE gestion_alumnos;

CREATE TABLE alumno (
    id_alumno INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    correo VARCHAR(100)
);

CREATE TABLE examen (
    id_examen INT AUTO_INCREMENT PRIMARY KEY,
    tema VARCHAR(50),
    nota DECIMAL(4,2),
    id_alumno INT,
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno)
);

-- Datos de ejemplo
INSERT INTO alumno (nombre, correo) VALUES 
('Carla García', 'carla@gmail.com'),
('Martín López', 'martin@gmail.com');

INSERT INTO examen (tema, nota, id_alumno) VALUES 
('Historia', 8.5, 1),
('Geografía', 7.0, 2),
('Matemática', 9.0, 1);
