-- =========================================================
-- MÓDULO 5: BASES DE DATOS - ACTIVIDAD PRÁCTICA
-- ESTUDIANTE: GUSTAVO PALACIOS
-- TEMÁTICA: GESTIÓN DE LA PUPUSERÍA "EL SABOR CUZCATLECO"
-- =========================================================

-- =========================================================
-- 1. SENTENCIAS DDL: CREACIÓN DE ESTRUCTURAS (TABLAS)
-- =========================================================

-- Creamos la tabla independiente para registrar a los clientes
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE,
    telefono VARCHAR(15)
);

-- Creamos el catálogo de productos gastronómicos del menú
CREATE TABLE platillos (
    id_platillo INT PRIMARY KEY,
    nombre_platillo VARCHAR(100) NOT NULL,
    precio DECIMAL(5, 2) NOT NULL
);

-- Creamos la cabecera de los pedidos (Se amarra a Clientes con FK)
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    fecha_pedido DATE NOT NULL,
    id_cliente INT,
    CONSTRAINT fk_cliente_pedido 
        FOREIGN KEY (id_cliente) 
        REFERENCES clientes(id_cliente)
);

-- Tabla intermedia para romper la relación Muchos a Muchos (N:M)
CREATE TABLE detalles_pedidos (
    id_detalle INT PRIMARY KEY,
    id_pedido INT,
    id_platillo INT,
    cantidad INT NOT NULL,
    CONSTRAINT fk_pedido_detalle 
        FOREIGN KEY (id_pedido) 
        REFERENCES pedidos(id_pedido) ON DELETE CASCADE,
    CONSTRAINT fk_platillo_detalle 
        FOREIGN KEY (id_platillo) 
        REFERENCES platillos(id_platillo)
);

-- =========================================================
-- 2. SENTENCIAS DML: INSERCIÓN DE DATOS (10 REGISTROS POR TABLA)
-- =========================================================

-- Inserción obligatoria de 10 registros en la tabla Clientes
INSERT INTO clientes (id_cliente, nombre, correo, telefono) VALUES
(1, 'Gustavo Palacios', 'gustavo@clases.edu.sv', '7111-2222'),
(2, 'Ana Gómez', 'ana.gomez@gmail.com', '7222-3333'),
(3, 'Roberto Arias', 'roberto.arias@outlook.com', '7333-4444'),
(4, 'Boris Ramírez', 'boris.izalco@gmail.com', '7444-5555'),
(5, 'Ermi Cantarero', 'ermi.c@clases.edu.sv', '7555-6666'),
(6, 'Elena Lolo', 'elena.l@gmail.com', '7666-7777'),
(7, 'Luis Mario', 'luis.mario@yahoo.com', '7777-8888'),
(8, 'Vidal Amaya', 'vidal.amaya@gmail.com', '7888-9999'),
(9, 'Moisés Alvares', 'moises.a@outlook.com', '7999-0000'),
(10, 'Kevin Antonio', 'kevin.antonio@gmail.com', '7000-1111');

-- Inserción obligatoria de 10 registros en la tabla Platillos (Gastronomía Típica)
INSERT INTO platillos (id_platillo, nombre_platillo, precio) VALUES
(101, 'Pupusa de Revueltas (Maíz)', 1.25),
(102, 'Pupusa de Queso con Loroco (Arroz)', 1.50),
(103, 'Pupusa de Chicharrón', 1.25),
(104, 'Pupusa Loca Gigante', 3.50),
(105, 'Tamal de Elote Tierno', 1.00),
(106, 'Empanada de Plátano y Leche', 0.60),
(107, 'Atol de Elote Artesanal', 1.25),
(108, 'Chilate con Buñuelos', 1.75),
(109, 'Horchata de Morro', 1.50),
(110, 'Café de Palo de Altura', 1.00);

-- Inserción obligatoria de 10 registros en la tabla Pedidos
INSERT INTO pedidos (id_pedido, fecha_pedido, id_cliente) VALUES
(1001, '2026-05-20', 1),
(1002, '2026-05-20', 2),
(1003, '2026-05-21', 3),
(1004, '2026-05-21', 4),
(1005, '2026-05-21', 5),
(1006, '2026-05-22', 6),
(1007, '2026-05-22', 7),
(1008, '2026-05-22', 8),
(1009, '2026-05-23', 9),
(1010, '2026-05-23', 10);

-- Inserción obligatoria de 11 registros en la tabla Detalles de Pedidos
INSERT INTO detalles_pedidos (id_detalle, id_pedido, id_platillo, candy) VALUES
(1, 1001, 102, 3), -- El pedido 1001 (tuyo) lleva 3 pupusas de queso con loroco
(2, 1001, 107, 1), -- El pedido 1001 también lleva 1 atol de elote
(3, 1002, 101, 4),
(4, 1003, 104, 1),
(5, 1004, 108, 2),
(6, 1005, 105, 3),
(7, 1006, 102, 2),
(8, 1007, 109, 2),
(9, 1008, 103, 5),
(10, 1009, 106, 3),
(11, 1010, 110, 2);