-- Basándose en la tabla artículos, realizar los siguientes puntos.
-- 8- Aumentar un 20% los precios de los artículos con precio menor o igual a 50.
show databases;
use mysql;
update articulos set precio = precio * 1.2 where precio <= 50;
SET SQL_SAFE_UPDATES = 0;

-- 9- Aumentar un 15% los precios de los artículos con precio mayor a 50.
update articulos set precio = precio * 1.15 where precio > 50;

-- 10- Bajar un 5% los precios de los artículos con precio mayor a 200.
update articulos set precio = precio * 0.95 where precio > 200;

-- 11- Bajar el %50 del precio a los artículos que estén entre 20000 y 40000
update articulos set precio = precio * 0.5 where precio between 20000 and 40000;

-- 12- Aumentar el stock a 200 a todos aquellos productos que tengan el stock mayor a 0 y hasta 150
update articulos set stock = 200 where stock > 0 and stock <= 150;

-- 13- Eliminar los artículos con stock menor a 0.
delete from articulos where stock < 0;

-- 14- Eliminar todos los artículos cuyo precio sea mayor a $50.000
delete from articulos where precio > 50000;

-- **********************************************************************************************************

-- ALTER TABLE
-- modifica la estructura de una tabla

describe clientes;

-- agregar campos
ALTER TABLE clientes ADD edad SMALLINT UNSIGNED NOT NULL;
-- agrega el campo "edad" a la tabla "clientes", el campo es de tipo SMALLINT sin signo (son solo positivos) y no admite valores nulos
describe clientes;
select * from clientes;

UPDATE clientes SET edad = 25 WHERE id=1;
UPDATE clientes SET edad = 35 WHERE id>1;

-- modificar campos
ALTER TABLE clientes MODIFY edad TINYINT UNSIGNED;
-- cambiamos el tipo de dato del campo edad
describe clientes;

-- cambiar nombre a un campo
ALTER TABLE clientes CHANGE edad antiguedad TINYINT UNSIGNED;
-- cambiamos el nombre del campo edad por antiguedad
describe clientes;

-- borrar campos
ALTER TABLE clientes DROP antiguedad;
-- eliminamos el campo "antiguedad"
describe clientes;

-- eliminar la primary key
ALTER TABLE clientes DROP PRIMARY KEY; -- error
-- para poder eliminar la PK, el campo no puede ser auto_increment
-- eliminamos la restricción de auto_increment
-- solo puede ser auto_increment el campo PRIMARY KEY
ALTER TABLE clientes MODIFY id int; -- con esto sacamos el auto_increment
-- al no ser más auto_increment, podemos eliminar la PK
ALTER TABLE clientes DROP PRIMARY KEY;
describe clientes;

-- agregar primary key
ALTER TABLE clientes ADD PRIMARY KEY (id);
describe clientes;

-- volvemos a agregarle el auto_increment
ALTER TABLE clientes MODIFY id int auto_increment;
describe clientes;

-- renombrar tablas
RENAME TABLE clientes TO auxiliar, facturas TO auxiliar2;
SHOW tables;
RENAME TABLE auxiliar TO clientes, auxiliar2 TO facturas;
SHOW tables;

-- agregar un campo en una posición específica
describe clientes;
ALTER TABLE clientes ADD COLUMN edad SMALLINT NOT NULL AFTER nombre;
describe clientes;
ALTER TABLE clientes drop edad;
describe clientes;

-- #############################################################################################################

-- ======================================
-- 		FUNCIONES DE AGRUPAMIENTO
-- ======================================

-- Las funciones de agrupamiento devuelven un solo registro como resultado
-- La función MAX trabaja con números, textos y fechas

-- MAX con números
SELECT MAX(monto) FROM facturas;
-- trae el monto máximo de la tabla facturas
SELECT * from facturas;
SELECT MAX(monto) monto_maximo FROM facturas; -- agregamos un alias
SELECT MAX(monto) monto_maximo FROM facturas WHERE letra='b';
-- trae el mayor monto de las facturas con la letra b

-- por convención las funciones se escriben sin espacio antes del paréntesis.
-- si se agrega espacio podría llegar a traer problemas según el motor de base de datos

-- MAX con texto
SELECT MAX(nombre) ultimo_nombre FROM clientes;
-- trae el último nombre, teniendo en cuenta el orden alfabético

-- MAX con fechas
SELECT MAX(fecha) ultima_fecha FROM facturas;
-- trae la fecha más reciente


-- la función MIN también trabaja con números, textos y fechas

-- MIN con números
SELECT MIN(monto) monto_menor FROM facturas;
-- trae el menor monto de facturas

-- MIN con textos
SELECT MIN(nombre) primer_nombre FROM clientes;
-- trae el primer nombre, teniendo en cuenta el orden alfabético

-- MIN con fechas
SELECT MIN(fecha) primera_fecha FROM facturas;
-- trae la fecha más antigua de facturas

-- AVG (average - promedio) 
-- trabaja con números
SELECT AVG(monto) monto_promedio FROM facturas;
-- trae el promedio de los montos de todas las facturas

SELECT AVG(monto) monto_promedio FROM facturas WHERE letra='a';
-- trae el monto promedio de las facturas cuya letra sea 'A'

SELECT ROUND(AVG(monto),2) monto_promedio FROM facturas;
-- devuelve el monto promedio ajustado a 2 decimales


-- SUM (suma)
-- la función SUM trabaja con números
SELECT SUM(monto) suma_total FROM facturas;
-- trae la suma total de los montos de la tabla facturas

SELECT SUM(monto) suma_total FROM facturas WHERE letra = 'c';
-- trae la suma total de los montos de la tabla facturas, cuya letra sea una c

-- COUNT
SELECT COUNT(*) FROM facturas;
-- trae la cantidad total de registros de la tabla facturas

SELECT COUNT(*) FROM clientes;
-- trae la cantidad de registros de la tabla clientes

SELECT COUNT(direccion) FROM clientes;
-- trae la cantidad de registros de la tabla clientes, cuya dirección no sea nula
select * from clientes where direccion is null; -- cuando buscamos por valores nulos o no nulos ponemos IS NULL o IS NOT NULL
SELECT COUNT(*) FROM facturas WHERE letra='A';
-- trae la cantidad de registros de la tabla facturas cuya letra sea una 'A'

-- ======================================
-- 		AGRUPAMIENTO EN MYSQL
-- ======================================

SELECT letra, COUNT(*) total, SUM(monto) suma FROM facturas where letra = 'A';
SELECT letra, COUNT(*) total, SUM(monto) suma FROM facturas where letra = 'B';
SELECT letra, COUNT(*) total, SUM(monto) suma FROM facturas where letra = 'C';

-- GROUP BY
-- Las funciones de agregación resumen varios registros en un resultado
-- Si no usamos GROUP BY, devuelven un único resultado general
-- Si usamos GROUP BY, devuelven un resultado por cada grupo
-- En el SELECT debemos incluir el campo por el cual agrupamos, y las funciones de agregación que queremos
-- calcular.
SELECT 		letra, 
			COUNT(*) total, 
            SUM(monto) suma 
FROM 		facturas 
GROUP BY 	letra;

-- uso de HAVING. Se utiliza para filtrar por campos agrupados.
SELECT 		letra, 
			COUNT(*) total, 
			SUM(monto) suma
FROM		facturas
GROUP BY	letra
HAVING		suma > 20000;
-- no se puede usar el WHERE para filtrar por campos agrupados

-- ---------------------------------------------------------------------
-- SUBQUERIES
SELECT MAX(monto) from facturas; -- trae el máximo monto facturado.
SELECT * FROM facturas WHERE monto = ( SELECT MAX(monto) from facturas);
-- trae todos los registros cuyo monto sea igual al máximo monto facturado
SELECT * FROM facturas WHERE fecha = (select MAX(fecha) from facturas);
-- trae todos los registros cuya fecha sea la más reciente
-- --------------
-- 	EJERCICIOS
--  ----------------

-- +++++++++++++++++++++
--   PRIMERA PARTE   --
-- +++++++++++++++++++++
show tables;
create table if not exists articulos(
	codigo int auto_increment primary key,
    nombre varchar(50) not null,
    precio double,
    stock int
);

create table if not exists clientes(
	id int auto_increment,
    nombre varchar(100) not null,
    apellido varchar(100) not null,
    dni char(8) not null,
    direccion varchar(100),
    primary key (id)
);

create table if not exists facturas(
	letra char(1),
    numero int, 
    fecha date,
    monto double,
    primary key(letra,numero)
);

show tables;

insert into articulos (nombre, precio, stock) values ('cuaderno', 4500, 50);
insert into articulos (nombre, precio, stock) value ('sillas', 10000, 100);

INSERT INTO clientes (nombre, apellido, dni, direccion) VALUES
('Juan', 'Pérez', '30123456', 'Av. Rivadavia 1234'),
('Monica', 'Fernandez', '28987654', 'Calle San Martín 567'),
('Carlos', 'López', '31234567', 'Av. Corrientes 890'),
('Ana', 'Martínez', '27890123', 'Belgrano 456'),
('Luis', 'Rodríguez', '33456789', 'Av. Santa Fe 2222'),
('Sofía', 'Fernández', '29998877', 'Callao 123'),
('Diego', 'Sánchez', '31000111', 'Av. Córdoba 789'),
('Lucía', 'Romero', '27654321', 'Mitre 159'),
('Pedro', 'Torres', '32011223', 'Av. Independencia 654'),
('Valeria', 'Flores', '29555111', 'Lavalle 321'),
('Jorge', 'Díaz', '30000999', 'Av. Alem 777'),
('Camila', 'Vargas', '28999123', 'Salta 852'),
('Fernando', 'Castro', '31555666', 'Av. Belgrano 963'),
('Julieta', 'Ortiz', '27444999', 'Moreno 111'),
('Martín', 'Silva', '33000777', 'Av. Entre Ríos 456'),
('Daniela', 'Rojas', '29888765', 'Chile 222'),
('Gustavo', 'Molina', '30555999', 'Perú 654'),
('Paula', 'Suárez', '28777654', 'Av. Paseo Colón 888'),
('Ricardo', 'Herrera', '31999000', 'Defensa 123'),
('Carolina', 'Medina', '29666111', 'Av. Brasil 555'),
('Andrés', 'Aguilar', '31022334', 'Tacuarí 321'),
('Natalia', 'Vega', '27555123', 'Piedras 765'),
('Sebastián', 'Campos', '33555111', 'Av. Jujuy 999'),
('Florencia', 'Reyes', '29999222', 'Humberto 1º 456'),
('Pablo', 'Guerrero', '30222444', 'Estados Unidos 321'),
('Micaela', 'Cruz', '28888444', 'Av. San Juan 852'),
('Hernán', 'Peña', '31111888', 'Bolívar 147'),
('Romina', 'Navarro', '27777111', 'Av. Caseros 369'),
('Esteban', 'Ramos', '32222333', 'Catamarca 753'),
('Lorena', 'Acosta', '29444555', 'Av. Garay 951'),
('Bruno', 'Benítez', '30666777', 'México 654'),
('Verónica', 'Paredes', '28999333', 'Av. La Plata 741'),
('Emiliano', 'Ibarra', '31888999', '24 de Noviembre 852'),
('Agustina', 'Figueroa', '27666999', 'Av. Chiclana 963'),
('Tomás', 'Cabrera', '33111222', 'Av. Boedo 147');

select * from clientes;

INSERT INTO articulos (nombre, precio, stock) VALUES
('Cuaderno A4 rayado', 4500, 35),
('Cuaderno universitario', 6000, 25),
('Resma hojas A4', 9000, 20),
('Lapicera azul', 800, 100),
('Lapicera negra', 800, 100),
('Lápiz HB', 500, 120),
('Lápices de colores x12', 3500, 40),
('Marcadores x10', 4200, 30),
('Resaltador amarillo', 1200, 50),
('Resaltador surtido x4', 3800, 25),
('Regla 30cm', 1500, 45),
('Goma de borrar', 600, 80),
('Sacapuntas', 700, 70),
('Corrector líquido', 1800, 30),
('Corrector cinta', 2500, 25),
('Carpeta 3 anillos', 5500, 20),
('Carpeta con elástico', 3200, 30),
('Separadores x5', 2000, 35),
('Post-it', 2200, 40),
('Abrochadora', 4800, 15);

INSERT INTO facturas (letra, numero, fecha, monto) VALUES
('A', 1001, '2025-01-05', 15000),
('A', 1002, '2025-01-10', 32000),
('A', 1003, '2025-01-15', 27500),
('A', 1004, '2025-01-20', 41000),
('A', 1005, '2025-01-25', 9800),
('B', 2001, '2025-02-02', 12500),
('B', 2002, '2025-02-08', 22300),
('B', 2003, '2025-02-14', 30500),
('B', 2004, '2025-02-18', 18700),
('B', 2005, '2025-02-25', 45000),
('C', 3001, '2025-03-01', 8900),
('C', 3002, '2025-03-05', 13400),
('C', 3003, '2025-03-10', 7600),
('C', 3004, '2025-03-15', 15900),
('C', 3005, '2025-03-20', 21000),
('A', 1006, '2025-03-25', 33000),
('B', 2006, '2025-03-28', 27000),
('C', 3006, '2025-04-01', 11200),
('A', 1007, '2025-04-03', 54000),
('B', 2007, '2025-04-05', 36500);

-- --------------
-- 	EJERCICIOS
--  ----------------

-- +++++++++++++++++++++
--   PRIMERA PARTE   --
-- +++++++++++++++++++++
-- Basándose en la tabla articulos, realizar los siguientes puntos:
-- 1) Agregar a la tabla articulos, los campos stockMinimo y stockMaximo.
select*from articulos;
alter TABLE articulos
ADD stockMinimo INT,
ADD stockMaximo INT;
-- 2) Completar en los registros los valores de los campos stockMinimo y 
-- stockMaximo teniendo en cuenta que el stock mínimo debe ser menor que 
-- el stock máximo.
UPDATE articulos SET stockMinimo = 5, stockMaximo = 50 WHERE codigo = 1;
UPDATE articulos SET stockMinimo = 10, stockMaximo = 100 WHERE codigo = 2;
UPDATE articulos SET stockMinimo = 2, stockMaximo = 20 WHERE codigo = 3;
UPDATE articulos SET stockMinimo = 15, stockMaximo = 120 WHERE codigo = 4;
UPDATE articulos SET stockMinimo = 8, stockMaximo = 60 WHERE codigo = 5;
UPDATE articulos SET stockMinimo = 20, stockMaximo = 200 WHERE codigo = 6;
UPDATE articulos SET stockMinimo = 4, stockMaximo = 40 WHERE codigo = 7;
UPDATE articulos SET stockMinimo = 12, stockMaximo = 90 WHERE codigo = 8;
UPDATE articulos SET stockMinimo = 6, stockMaximo = 70 WHERE codigo = 9;
UPDATE articulos SET stockMinimo = 25, stockMaximo = 150 WHERE codigo = 10;
UPDATE articulos SET stockMinimo = 3, stockMaximo = 30 WHERE codigo = 11;
UPDATE articulos SET stockMinimo = 18, stockMaximo = 110 WHERE codigo = 12;
UPDATE articulos SET stockMinimo = 7, stockMaximo = 65 WHERE codigo = 13;
UPDATE articulos SET stockMinimo = 30, stockMaximo = 250 WHERE codigo = 14;
UPDATE articulos SET stockMinimo = 5, stockMaximo = 45 WHERE codigo = 15;
UPDATE articulos SET stockMinimo = 14, stockMaximo = 95 WHERE codigo = 16;
UPDATE articulos SET stockMinimo = 9, stockMaximo = 80 WHERE codigo = 17;
UPDATE articulos SET stockMinimo = 22, stockMaximo = 180 WHERE codigo = 18;
UPDATE articulos SET stockMinimo = 1, stockMaximo = 15 WHERE codigo = 19;
UPDATE articulos SET stockMinimo = 11, stockMaximo = 85 WHERE codigo = 20;
UPDATE articulos SET stockMinimo = 16, stockMaximo = 130 WHERE codigo = 21;
UPDATE articulos SET stockMinimo = 5, stockMaximo = 55 WHERE codigo = 22;


-- 3) Listar los articulos que se deben reponer y qué cantidad se debe 
-- reponer de cada artículo.
-- Tener en cuenta que se debe reponer cuando el stock es menor al 
-- stockMinimo y la cantidad de articulos a reponer es stockMaximo - stock.
select
nombre,
stock,
stockMinimo,
stockMaximo
from
	articulos 
WHERE
	stock<stockMinimo;
    
    update articulos set stock = stockMaximo WHERE stock<stockMinimo;
    
    SET SQL_SAFE_UPDATES = 0;
	

-- 4) Calcular el valor de venta de toda la mercaderia que hay en stock.
ALTER TABLE articulos ADD valorDeVenta int;
UPDATE articulos SET valorDeVenta = precio*stock;
select*from articulos;

-- 5) Calcular el valor de venta + IVA de toda la mercaderia que hay en stock.
ALTER TABLE articulos ADD valorDeVentaMasIva int;
UPDATE articulos SET valorDeVentaMasIva = valorDeVenta*1.21;

-- +++++++++++++++++++++
--   SEGUNDA PARTE   --
-- +++++++++++++++++++++

-- 1. Crear la tabla 'autos' dentro de la base de datos 'intro' con el siguiente detalle:

-- 	codigo	INTEGER y PK
-- 	marca	VARCHAR(255)
-- 	modelo	VARCHAR(255)
-- 	color	VARCHAR(255)
-- 	anio	INTEGER
-- 	precio	DOUBLE
show databases;
create database if not exists intro;
use intro;
show tables;
create table autos(
codigo INTEGER PRIMARY KEY,
marca VARCHAR (255),
modelo VARCHAR (255),
color VARCHAR (255),
anio INTEGER,
precio DOUBLE
);
select*from autos;





-- 2. Cargar la tabla con 15 autos
INSERT INTO autos (codigo, marca, modelo, color, anio, precio) VALUES
(1, 'Fiat', 'Cronos', 'Blanco', 2023, 18500.00),
(2, 'Peugeot', '208', 'Gris Plata', 2022, 19200.00),
(3, 'Volkswagen', 'Gol Trend', 'Negro', 2018, 11500.00),
(4, 'Toyota', 'Corolla', 'Gris Oscuro', 2021, 24000.00),
(5, 'Ford', 'Focus', 'Azul', 2017, 13800.00),
(6, 'Chevrolet', 'Cruze', 'Blanco', 2020, 17500.00),
(7, 'Renault', 'Sandero', 'Rojo', 2019, 10200.00),
(8, 'Honda', 'Civic', 'Negro', 2016, 15000.00),
(9, 'Toyota', 'Hilux', 'Blanco', 2022, 35000.00),
(10, 'Volkswagen', 'Amarok', 'Gris Plata', 2021, 32800.00),
(11, 'Ford', 'Fiesta', 'Blanco', 2015, 9500.00),
(12, 'Jeep', 'Renegade', 'Negro', 2023, 22000.00),
(13, 'Chevrolet', 'Onix', 'Gris', 2020, 12400.00),
(14, 'Peugeot', '308', 'Blanco', 2018, 14200.00),
(15, 'Citroen', 'C3', 'Rojo', 2022, 16000.00);

-- 3. Realizar las siguientes consultas:
-- 	a. obtener el precio máximo.
SELECT MAX(precio) AS precio_maximo FROM autos;
-- 	b. obtener el precio mínimo.
SELECT MIN(precio) AS precio_minimo FROM autos;


-- 	c. obtener el precio mínimo entre los años 2010 y 2020.
SELECT MIN(precio) from autos WHERE anio between 2010 and 2020 ;

-- 	d. obtener el precio promedio.
select ROUND(AVG(precio),2) from autos;

-- 	e. obtener el precio promedio del año 2023.
SELECT ROUND(AVG(precio),2) FROM autos WHERE anio = 2023;

-- 	f. obtener la cantidad de autos.
SELECT COUNT(*) AS cantidad_total_autos 
FROM autos;


-- 	g. obtener la cantidad de autos que tienen un precio entre $3.500.000 y $4.000.000
SELECT COUNT(*) AS cantidad_autos_rango
FROM autos
WHERE precio BETWEEN 3500000 AND 4000000;

-- 	h. obtener la cantidad de autos que hay en cada año.
SELECT anio,
COUNT(*) AS cantidad_autos_cada_anio
FROM autos
GROUP BY anio;

-- 	i. obtener la cantidad de autos y el precio promedio en cada año.
SELECT 
    anio, 
    COUNT(*) AS cantidad_autos, 
    ROUND(AVG(precio), 2) AS precio_promedio
FROM 
    autos
GROUP BY 
    anio;

-- 	j. obtener la suma de precios y el promedio de precios según marca.
SELECT 
Marca,
SUM(precio) AS suma_de_precio_de_autos,
AVG(precio) AS promedio_de_precio_de_autos
FROM autos
group by marca;

--  	k. informar los autos con el menor precio.
SELECT codigo, marca, modelo, color, anio, precio
FROM autos
ORDER BY precio ASC;

-- l. informar los autos con el menor precio entre los años 2014 y 2023
SELECT codigo, marca, modelo, color, anio, precio
FROM autos
ORDER BY precio ASC;

--  m. listar los autos ordenados ascendentemente por marca, modelo, y el año en forma descendente.
SELECT codigo, marca, modelo, color, anio, precio
FROM autos
ORDER BY marca ASC, modelo ASC, anio DESC;


-- n. contar cuantos autos hay de cada marca.
select   marca,
count(codigo) AS cantidad_De_Autos_Por_Marca
from autos
GROUP BY marca;


-- o. borrar los autos del siglo pasado.
DELETE FROM autos WHERE anio <= 2000;

