
# Sistema de Gestión de Alumnos

Este proyecto contiene un esquema básico en SQL para un sistema de gestión de alumnos y sus exámenes. Está diseñado con fines educativos para practicar:

- Creación de tablas
- Claves primarias y foráneas
- Inserción de datos
- Relaciones entre entidades
- Consultas simples

## Estructura de la base de datos

- **alumno**: guarda información personal de los estudiantes.
- **examen**: registra los exámenes rendidos por cada alumno, con su nota y tema.

## Consultas recomendadas para practicar

```sql
-- Mostrar todos los exámenes con el nombre del alumno
SELECT e.tema, e.nota, a.nombre
FROM examen e
JOIN alumno a ON e.id_alumno = a.id_alumno;

-- Mostrar el promedio de notas por alumno
SELECT a.nombre, AVG(e.nota) AS promedio
FROM alumno a
JOIN examen e ON a.id_alumno = e.id_alumno
GROUP BY a.nombre;
```

## Autor
Claribel Mejía – Estudiante técnica en computación, con interés en bases de datos y desarrollo backend.
