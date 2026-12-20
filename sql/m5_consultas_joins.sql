--------------------------------------------------------
-- Proyecto: Base Ventas_Tech_DB
-- Archivo: m5_consultas_joins.sql
-- Pre-requisitos:
--    - ventas_tech_db.sql (Creacion de la base y carga de datos iniciales)
--    - m4_consultas_negocio.sql (consultas de negocio)

USE Ventas_Tech_DB;
GO

--------------------------------------------------------
-- Consulta 1 — Vista base del proyecto (INNER JOIN)
-- Propósito: Agregar informacion descriptiva a la tabla de ventas
--------------------------------------------------------
SELECT v.id_venta, v.fecha_venta, c.id_cliente, c.nombre, 
       p.id_producto, p.nombre_producto, p.costo,  p.id_categoria, ca.nombre_categoria, ca.descripcion descripcion_categoria,
       v.precio_unitario, v.cantidad, v.cantidad * v.precio_unitario total_venta, 
       v.canal, t.region, t.zona, t.pais
FROM dbo.Ventas v 
INNER JOIN Clientes c
ON v.id_cliEnte = c.id_cliente
INNER JOIN dbo.Productos AS p 
ON v.id_producto = p.id_producto
INNER JOIN dbo.Territorios t
ON v.id_territorio = t.id_territorio
INNER JOIN dbo.Categorias ca
ON  p.id_categoria = ca.id_categoria;

-- Hallazgos: se listan todos las ventas registradas con información adicional de nombre del cliente, nombre, costo y categoria del producto, y region, zona y pais del territorio donde se realizaron cada venta
/*
id_venta	fecha_venta	id_cliente	nombre	id_producto	nombre_producto	costo	id_categoria	nombre_categoria	descripcion_categoria	precio_unitario	cantidad	total_venta	canal	region	zona	pais
1	2024-03-05 00:00:00.000	1	María López	1	Laptop Pro 15	15.00	1	Computación	Laptops, PCs y monitores	1200.00	2	2400.00	Online	Norte	NOA	Argentina
2	2024-03-06 00:00:00.000	2	Carlos Ruiz	2	Mouse Inalámbrico	80.00	2	Accesorios	Periféricos y complementos	28.00	5	140.00	Online	Oeste	Cuyo	Argentina
3	2024-03-07 00:00:00.000	3	Ana Gómez	3	Monitor 4K 27	12.00	1	Computación	Laptops, PCs y monitores	450.00	1	450.00	Online	Centro	AMBA	Argentina
4	2024-03-08 00:00:00.000	1	María López	4	Auriculares BT Pro	35.00	3	Audio	Auriculares y parlantes	120.00	2	240.00	Tienda	Centro	Pampeana	Argentina
5	2024-03-10 00:00:00.000	4	Pedro Sanz	5	SSD Externo 1TB	18.00	4	Almacenamiento	Discos y memorias	130.00	3	390.00	Corporativo	Oeste	Cuyo	Argentina
6	2024-03-11 00:00:00.000	2	Carlos Ruiz	6	Teclado Mecánico	40.00	2	Accesorios	Periféricos y complementos	95.00	4	380.00	Online	Sur	atagonia Norte	Argentina
7	2024-03-12 00:00:00.000	5	Laura Torres	1	Laptop Pro 15	15.00	1	Computación	Laptops, PCs y monitores	1200.00	1	1200.00	Tienda	Oeste	Cuyo	Argentina
8	2024-03-13 00:00:00.000	3	Ana Gómez	2	Mouse Inalámbrico	80.00	2	Accesorios	Periféricos y complementos	28.00	8	224.00	Online	Centro	Centro	Argentina
9	2024-03-14 00:00:00.000	4	Pedro Sanz	4	Auriculares BT Pro	35.00	3	Audio	Auriculares y parlantes	120.00	1	120.00	Online	Sur	Patagonia Sur	Argentina
10	2024-03-15 00:00:00.000	5	Laura Torres	3	Monitor 4K 27	12.00	1	Computación	Laptops, PCs y monitores	450.00	2	900.00	Tienda	Oeste	Cuyo	Argentina
*/

--------------------------------------------------------
-- Consulta 2 — Clientes sin ventas (LEFT JOIN) 
-- Propósito: Detectar aquellos clientes que no realizaron ninguna venta
--------------------------------------------------------
SELECT nombre, email, fecha_registro
FROM dbo.Clientes AS c
LEFT JOIN dbo.Ventas AS v
ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL;

-- Hallazgos: todos los clientes registrados hicieron alguna compra. La consulta no muestra registros


-- Se agregan 2 nuevos clientes para volver a correr la consulta y determinar si aparecen los nuevos clientes que no realizaron ningun compra
INSERT INTO dbo.Clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
  (6, 'Julián Ortiz', 'julian@mail.com', 'Salta',   '2024-03-20'),
  (7, 'Sofía Paz',    'sofia@mail.com',  'Neuquén', '2024-03-22');
GO

SELECT nombre, email, fecha_registro
FROM dbo.Clientes c
LEFT JOIN dbo.Ventas v
ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL;

-- Hallazgos: se muestran los 2 nuevos clientes que no realizaron ningun compra.
/*

nombre	        email	          fecha_registro
Julián Ortiz	julian@mail.com	  2024-03-20 00:00:00.000
Sofía Paz	    sofia@mail.com	  2024-03-22 00:00:00.000

*/

--------------------------------------------------------
-- Consulta 3 — Productos sin ventas (LEFT JOIN)
-- Propósito: Detectar aquellos productos que no fueron comprados
--------------------------------------------------------

SELECT p.nombre_producto, p.id_categoria, c.nombre_categoria, p.precio
FROM dbo.Productos AS p
INNER JOIN dbo.Categorias AS c
    ON p.id_categoria = c.id_categoria
LEFT JOIN dbo.Ventas AS v
    ON p.id_producto = v.id_producto
WHERE v.id_producto IS NULL;

-- Hallazgos: Todos los productos fueron comprados en el período informado. La consulta no muestra registros


-- Se inserta un nuevo producto para comprobar que la consulta traiga el producto que aún ha sido comprado
INSERT INTO dbo.Productos (id_producto, nombre_producto, id_categoria, precio, costo) VALUES
  (7, 'Webcam HD', 2, 65.00, 25000);
GO

SELECT p.nombre_producto, p.id_categoria, c.nombre_categoria, p.precio
FROM dbo.Productos AS p
INNER JOIN dbo.Categorias AS c
    ON p.id_categoria = c.id_categoria
LEFT JOIN dbo.Ventas AS v
    ON p.id_producto = v.id_producto
WHERE v.id_producto IS NULL;

-- Hallazgos: se muestra el nuevo producto que no fue comprado.
/*
nombre_producto	id_categoria	nombre_categoria	precio
Webcam HD	    2	            Accesorios	        65.00
*/

--------------------------------------------------------
--Consulta 4 — Consolidado por canal (UNION ALL)
-- Propósito: Consolidar el total de ventas por canal, redefiniendo el canal asociado a la venta según 2 criterios al azar
--------------------------------------------------------
SELECT canal, SUM(total) AS total_canal
FROM (
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Online' AS canal
    FROM dbo.Ventas 
    WHERE canal = 'Online'
    UNION ALL
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Presencial' AS canal
    FROM dbo.Ventas 
    WHERE canal IN ('Tienda', 'Corporativo')
) AS consolidado
GROUP BY canal;

-- Hallazgos: El total de ventas hechas en forma Online ($3.714) representan el 57.6% del total. Las ventas en forma presencial suman un total de $2.730.
/*
canal	       total_canal
Online	       3714.00
Presencial	   2730.00
*/
