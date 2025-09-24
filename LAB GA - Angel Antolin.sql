-- Creación de la base de datos
CREATE DATABASE IF NOT EXISTS ZaraStore;
USE ZaraStore;

-- Tabla de Clientes
CREATE TABLE Clientes (
    cliente_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120),
    correo VARCHAR(120) UNIQUE,
    telefono VARCHAR(20),
    ciudad VARCHAR(80),
    pais VARCHAR(80)
);

-- Tabla de Sucursales
CREATE TABLE Sucursales (
    sucursal_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120),
    direccion VARCHAR(200),
    ciudad VARCHAR(80),
    pais VARCHAR(80)
);

-- Tabla de Empleados
CREATE TABLE Staff (
    empleado_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    cargo VARCHAR(80),
    sucursal_id INT,
    fecha_ingreso DATE,
    FOREIGN KEY (sucursal_id) REFERENCES Sucursales(sucursal_id)
);

-- Tabla de Productos
CREATE TABLE Productos (
    producto_id INT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(80),
    talla VARCHAR(15),
    color VARCHAR(40),
    precio DECIMAL(8,2)
);

-- Tabla de Ventas
CREATE TABLE Ventas (
    venta_id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    fecha DATE,
    total DECIMAL(10,2),
    sucursal_id INT,
    empleado_id INT,
    FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id),
    FOREIGN KEY (sucursal_id) REFERENCES Sucursales(sucursal_id),
    FOREIGN KEY (empleado_id) REFERENCES Staff(empleado_id)
);

-- Tabla Detalle_Ventas
CREATE TABLE Detalle_Ventas (
    detalle_id INT AUTO_INCREMENT PRIMARY KEY,
    venta_id INT,
    producto_id INT,
    cantidad INT DEFAULT 1,
    precio_unit DECIMAL(8,2),
    FOREIGN KEY (venta_id) REFERENCES Ventas(venta_id),
    FOREIGN KEY (producto_id) REFERENCES Productos(producto_id)
);

-- Insertar clientes
INSERT INTO Clientes (nombre, correo, telefono, ciudad, pais) VALUES
('Sofía Herrera','sofia.herrera@email.com','600111222','Madrid','España'),
('Diego Castro','diego.castro@email.com','600333444','Barcelona','España'),
('Elena Ruiz','elena.ruiz@email.com','600555666','Valencia','España'),
('Raúl López','raul.lopez@email.com','600777888','Sevilla','España'),
('Marta Díaz','marta.diaz@email.com','600999000','Bilbao','España');

-- Insertar sucursales
INSERT INTO Sucursales (nombre, direccion, ciudad, pais) VALUES
('Zara Sol','Plaza del Sol, 15','Madrid','España'),
('Zara Diagonal','Av. Diagonal, 201','Barcelona','España'),
('Zara Ruzafa','Calle Cádiz, 45','Valencia','España'),
('Zara Nervión','Av. Andalucía, 88','Sevilla','España'),
('Zara Moyúa','Gran Vía, 45','Bilbao','España');

-- Insertar empleados
INSERT INTO Staff (nombre, cargo, sucursal_id, fecha_ingreso) VALUES
('Laura Méndez','Cajera',1,'2022-02-01'),
('Pedro Ortega','Gerente',2,'2021-10-10'),
('Clara Suárez','Vendedora',3,'2023-01-20'),
('Jorge Santos','Encargado',4,'2023-04-11'),
('Isabel Romero','Vendedora',5,'2023-06-30');

-- Insertar productos
INSERT INTO Productos (categoria, talla, color, precio) VALUES
('Camiseta','M','Blanco',15.99),
('Pantalón','L','Negro',39.50),
('Chaqueta','S','Azul',55.00),
('Falda','M','Rojo',29.90),
('Zapatillas','42','Gris',65.00),
('Vestido','L','Verde',49.99),
('Camisa','M','Beige',25.50),
('Abrigo','XL','Negro',89.99),
('Short','S','Amarillo',19.99),
('Sudadera','L','Azul',35.00);

-- Insertar ventas
INSERT INTO Ventas (cliente_id, fecha, total, sucursal_id, empleado_id) VALUES
(1,'2023-05-01',90.00,1,1),
(2,'2023-06-10',60.00,2,2),
(3,'2023-07-22',110.00,3,3),
(4,'2023-08-05',75.00,4,4),
(5,'2023-09-12',130.00,5,5);

-- Insertar detalle ventas
INSERT INTO Detalle_Ventas (venta_id, producto_id, cantidad, precio_unit) VALUES
(1,1,2,15.99),
(1,2,1,39.50),
(2,3,1,55.00),
(3,4,2,29.90),
(4,5,1,65.00),
(5,6,2,49.99);

--------------------------------------------------
-- CONSULTAS DE EJEMPLO
--------------------------------------------------

-- Total de ventas por cliente
SELECT cl.nombre, SUM(v.total) AS total_compras
FROM Clientes cl
JOIN Ventas v ON cl.cliente_id = v.cliente_id
GROUP BY cl.nombre;

-- Empleados por sucursal
SELECT s.nombre AS sucursal, st.nombre AS empleado
FROM Staff st
JOIN Sucursales s ON st.sucursal_id = s.sucursal_id;

-- Prendas compradas con nombre del cliente
SELECT pr.categoria, cl.nombre
FROM Ventas v
JOIN Detalle_Ventas dv ON v.venta_id = dv.venta_id
JOIN Productos pr ON dv.producto_id = pr.producto_id
JOIN Clientes cl ON v.cliente_id = cl.cliente_id;

-- Sucursal con más empleados
SELECT s.nombre, COUNT(st.empleado_id) AS num_staff
FROM Sucursales s
JOIN Staff st ON s.sucursal_id = st.sucursal_id
GROUP BY s.nombre
ORDER BY num_staff DESC
LIMIT 1;

-- Clientes con más de 2 compras
SELECT cl.nombre, COUNT(v.venta_id) AS num_ventas
FROM Clientes cl
JOIN Ventas v ON cl.cliente_id = v.cliente_id
GROUP BY cl.nombre
HAVING COUNT(v.venta_id) > 2;
