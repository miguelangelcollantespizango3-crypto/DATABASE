-- ============================================================
--  EJERCICIOS SQL - TABLA: clientes
--  Módulo: Programación para Desarrollo de Software
--  Instructor: Gabriel Ojitos Landa
-- ============================================================

USE clase01_db;

-- ============================================================
-- EJERCICIO 1 - GROUP BY + HAVING
-- ============================================================
-- PREGUNTA:
-- Muestra las ciudades que tienen más de 3 clientes registrados.

-- RESPUESTA:
SELECT ciudad, COUNT(*) AS total_clientes
FROM clientes
GROUP BY ciudad
HAVING total_clientes > 3;

-- ============================================================
-- EJERCICIO 2 - COUNT
-- ============================================================
-- PREGUNTA:
-- ¿Cuántos clientes están registrados en total?

-- RESPUESTA:
SELECT COUNT(*) AS total_clientes
FROM clientes;

-- ============================================================
-- EJERCICIO 3 - SUM
-- ============================================================
-- PREGUNTA:
-- ¿Cuál es la suma de todas las edades de los clientes?

-- RESPUESTA:
SELECT SUM(edad) AS suma_edades
FROM clientes;

-- ============================================================
-- EJERCICIO 4 - AVG
-- ============================================================
-- PREGUNTA:
-- ¿Cuál es el promedio de edad de todos los clientes?

-- RESPUESTA:
SELECT AVG(edad) AS promedio_edad
FROM clientes;

-- ============================================================
-- EJERCICIO 5 - MIN
-- ============================================================
-- PREGUNTA:
-- ¿Cuál es la edad del cliente más joven?

-- RESPUESTA:
SELECT MIN(edad) AS edad_minima
FROM clientes;

-- ============================================================
-- EJERCICIO 6 - MAX
-- ============================================================
-- PREGUNTA:
-- ¿Cuál es la edad del cliente más viejo?

-- RESPUESTA:
SELECT MAX(edad) AS edad_maxima
FROM clientes;

-- ============================================================
-- EJERCICIO 7 - UPPER
-- ============================================================
-- PREGUNTA:
-- Muestra todos los clientes de Lima, sin importar si la ciudad
-- está escrita como "lima", "LIMA" o "Lima".

-- RESPUESTA con UPPER:
SELECT *
FROM clientes
WHERE UPPER(ciudad) = 'LIMA';

-- RESPUESTA con LOWER:
SELECT *
FROM clientes
WHERE LOWER(ciudad) = 'lima';

-- ============================================================
-- FIN DE EJERCICIOS
-- ============================================================
