-- ============================================================
--  BASE DE DATOS PARA CLASE 01
--  Módulo: Programación para Desarrollo de Software
--  Instructor: Gabriel Ojitos Landa
--  Tema: Consultas básicas con SELECT en MariaDB
-- ============================================================

-- ============================================================
-- ENGINE=InnoDB --> motor transaccional de MariaDB, soporta claves foráneas, rollback y mayor integridad de datos.
-- DEFAULT CHARSET=utf8mb4 ---> soporta tildes, ñ y caracteres especiales correctamente.
-- COLLATE=utf8mb4_spanish_ci --> ordena y compara texto según el español, sin distinguir mayúsculas/minúsculas (ci = case insensitive).
-- ============================================================

-- 1. CREAR Y SELECCIONAR LA BASE DE DATOS
CREATE DATABASE clase01_db CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;


USE clase01_db;




-- ============================================================
--  TABLA: clientes
-- ============================================================
CREATE TABLE clientes (
    id_cliente   INT          NOT NULL AUTO_INCREMENT,
    nombre       VARCHAR(100) NOT NULL,
    edad         INT          NOT NULL,
    ciudad       VARCHAR(80)  NOT NULL,
    correo       VARCHAR(120),
    PRIMARY KEY (id_cliente)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_spanish_ci;

INSERT INTO clientes (nombre, edad, ciudad, correo) VALUES
('Ana Torres',      22, 'Lima',       'ana.torres@mail.com'),
('Carlos Ríos',     35, 'Lima',       'carlos.rios@mail.com'),
('María Pérez',     19, 'Arequipa',   'maria.perez@mail.com'),
('Luis Gómez',      45, 'Lima',       'luis.gomez@mail.com'),
('Rosa Mamani',     28, 'Cusco',      'rosa.mamani@mail.com'),
('Jorge Castillo',  17, 'Lima',       'jorge.castillo@mail.com'),
('Sofía Vargas',    31, 'Trujillo',   'sofia.vargas@mail.com'),
('Pedro Huanca',    25, 'Lima',       'pedro.huanca@mail.com'),
('Lucía Flores',    40, 'Arequipa',   'lucia.flores@mail.com'),
('Diego Sánchez',   15, 'Cusco',      'diego.sanchez@mail.com'),
('Valeria Cruz',    27, 'Lima',       'valeria.cruz@mail.com'),
('Miguel Quispe',   33, 'Trujillo',   'miguel.quispe@mail.com'),
('Carmen Salas',    20, 'Lima',       'carmen.salas@mail.com'),
('Roberto Díaz',    50, 'Arequipa',   'roberto.diaz@mail.com'),
('Elena Paredes',   23, 'Lima',       'elena.paredes@mail.com');

-- ============================================================
--  TABLA: empleados
-- ============================================================
CREATE TABLE empleados (
    id_empleado  INT          NOT NULL AUTO_INCREMENT,
    nombre       VARCHAR(100) NOT NULL,
    salario      DECIMAL(10,2) NOT NULL,
    departamento VARCHAR(80)  NOT NULL,
    fecha_ingreso DATE,
    PRIMARY KEY (id_empleado)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_spanish_ci;

INSERT INTO empleados (nombre, salario, departamento, fecha_ingreso) VALUES
('Andrea López',    3500.00, 'Ventas',       '2021-03-15'),
('Bruno Medina',    2800.00, 'Soporte',      '2020-07-01'),
('Carla Ríos',      4200.00, 'Ventas',       '2019-11-20'),
('Daniel Ruiz',     1500.00, 'Logística',    '2022-01-10'),
('Elena Navarro',   5000.00, 'Gerencia',     '2018-05-30'),
('Felipe Torres',   3100.00, 'Ventas',       '2021-08-22'),
('Gabriela Mora',   2200.00, 'Soporte',      '2023-02-14'),
('Hernán Vargas',   3800.00, 'Ventas',       '2020-09-05'),
('Isabela Paredes', 1900.00, 'Logística',    '2022-06-18'),
('Julio Castro',    4600.00, 'Sistemas',     '2017-12-01');

-- ============================================================
--  TABLA: estudiantes
-- ============================================================
CREATE TABLE estudiantes (
    id_estudiante INT          NOT NULL AUTO_INCREMENT,
    nombre        VARCHAR(100) NOT NULL,
    edad          INT          NOT NULL,
    ciudad        VARCHAR(80)  NOT NULL,
    carrera       VARCHAR(100),
    promedio      DECIMAL(4,2),
    PRIMARY KEY (id_estudiante)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_spanish_ci;

INSERT INTO estudiantes (nombre, edad, ciudad, carrera, promedio) VALUES
('Alicia Fernández', 20, 'Lima',     'Sistemas',     15.50),
('Bruno Pacheco',    22, 'Lima',     'Electrónica',  13.80),
('Claudia Huanca',   19, 'LIMA',     'Sistemas',     17.20),
('David Quispe',     21, 'Arequipa', 'Mecatrónica',  14.90),
('Estefanía Chávez', 18, 'lima',     'Sistemas',     16.00),
('Fernando Salas',   24, 'Cusco',    'Civil',        12.50),
('Gabriela Tello',   20, 'Lima',     'Electrónica',  18.10),
('Hugo Mendoza',     23, 'Trujillo', 'Mecatrónica',  13.20),
('Inés Ramos',       19, 'Lima',     'Sistemas',     15.75),
('José Condori',     25, 'Lima',     'Sistemas',     11.90);

-- ============================================================
--  TABLA: productos
-- ============================================================
CREATE TABLE productos (
    id_producto  INT           NOT NULL AUTO_INCREMENT,
    nombre       VARCHAR(100)  NOT NULL,
    precio       DECIMAL(10,2) NOT NULL,
    categoria    VARCHAR(80)   NOT NULL,
    marca        VARCHAR(80)   NOT NULL,
    stock        INT           DEFAULT 0,
    PRIMARY KEY (id_producto)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_spanish_ci;

INSERT INTO productos (nombre, precio, categoria, marca, stock) VALUES
('Laptop UltraBook 15',      3500.00, 'Electrónica', 'Samsung',  20),
('Smartphone Galaxy S23',    2800.00, 'Electrónica', 'Samsung',  50),
('Auriculares Inalámbricos',   89.90, 'Electrónica', 'Sony',     80),
('Teclado Mecánico RGB',      149.00, 'Electrónica', 'Logitech', 35),
('Mouse Gamer',                59.90, 'Electrónica', 'Logitech', 60),
('Monitor 27 Pulgadas',       950.00, 'Electrónica', 'SAMSUNG',  15),
('Camisa Polo Clásica',        39.90, 'Ropa',        'Adidas',   100),
('Zapatillas Running',        189.00, 'Ropa',        'Nike',     75),
('Mochila Escolar 30L',        55.00, 'Accesorios',  'Samsonite',40),
('Silla Ergonómica',          620.00, 'Muebles',     'Brikol',   10),
('Escritorio de Madera',      450.00, 'Muebles',     'Brikol',   8),
('Smartwatch Serie 8',       1200.00, 'Electrónica', 'samsung',  25),
('Tablet Android 10"',        780.00, 'Electrónica', 'Samsung',  30),
('Audífonos con Cable',        25.00, 'Electrónica', 'JBL',      90),
('Cargador Rápido USB-C',      35.00, 'Accesorios',  'Anker',    120);

-- ============================================================
--  TABLA: ventas
-- ============================================================
CREATE TABLE ventas (
    id_venta    INT           NOT NULL AUTO_INCREMENT,
    producto    VARCHAR(100)  NOT NULL,
    precio      DECIMAL(10,2) NOT NULL,
    cantidad    INT           NOT NULL DEFAULT 1,
    fecha_venta DATE,
    vendedor    VARCHAR(100),
    PRIMARY KEY (id_venta)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_spanish_ci;

INSERT INTO ventas (producto, precio, cantidad, fecha_venta, vendedor) VALUES
('Laptop',       3500.00, 2, '2024-01-05', 'Andrea López'),
('Smartphone',   2800.00, 5, '2024-01-06', 'Carlos Ríos'),
('Laptop',       3500.00, 1, '2024-01-08', 'Andrea López'),
('Auriculares',    89.90, 8, '2024-01-10', 'Felipe Torres'),
('Smartphone',   2800.00, 3, '2024-01-12', 'Andrea López'),
('Monitor',       950.00, 2, '2024-01-15', 'Carlos Ríos'),
('Teclado',       149.00, 6, '2024-01-18', 'Hernán Vargas'),
('Auriculares',    89.90, 4, '2024-01-20', 'Felipe Torres'),
('Laptop',       3500.00, 3, '2024-01-22', 'Hernán Vargas'),
('Mouse',          59.90, 10,'2024-01-25', 'Carlos Ríos'),
('Monitor',       950.00, 1, '2024-01-28', 'Andrea López'),
('Smartphone',   2800.00, 2, '2024-02-01', 'Felipe Torres'),
('Teclado',       149.00, 3, '2024-02-03', 'Hernán Vargas'),
('Mouse',          59.90, 7, '2024-02-05', 'Carlos Ríos'),
('Auriculares',    89.90, 5, '2024-02-07', 'Andrea López');







