CREATE DATABASE empresa;


CREATE TABLE departamento
(cod_dpto VARCHAR(6),
nom_dpto VARCHAR(40),
CONSTRAINT pk_departamento PRIMARY KEY (cod_dpto)) ENGINE=INNODB;


CREATE TABLE empleado
(dni VARCHAR(9),
nombre VARCHAR(40),
ape1 VARCHAR(40),
ape2 VARCHAR(40),
fecha_nac DATE,
salario DECIMAL(8),
CONSTRAINT pk_empleado PRIMARY KEY (dni)) ENGINE=INNODB;


CREATE TABLE departamento_empleado
(cod_dpto VARCHAR(6),
dni VARCHAR(9),
fecha_ini DATE,
fecha_fin DATE,
CONSTRAINT pk_departamento_empleado PRIMARY KEY (cod_dpto, dni),
CONSTRAINT fk_departamento FOREIGN KEY (cod_dpto) REFERENCES departamento(cod_dpto),
CONSTRAINT fk_empleado FOREIGN KEY (dni) REFERENCES empleado(dni)) ENGINE=INNODB;


Dar de alta a dos departamentos
INSERT INTO departamento (cod_dpto, nom_dpto)
VALUES ('D001', 'MARKETING');

INSERT INTO departamento (cod_dpto, nom_dpto)
VALUES ('D002', 'CONTABILIDAD');


Dar de alta a un empleado
INSERT INTO empleado(dni, nombre, ape1, ape2, fecha_nac, salario)
VALUES ('1111111A', 'SILVIA', 'UTRERO', NULL, '2026-11-27', 5000);


Asignar a ese empleado al departamento
INSERT INTO departamento_empleado (cod_dpto, dni, fecha_ini, fecha_fin)
VALUES ('D001', '1111111A', '2026-11-30', NULL);


30/11/26
Cambiar de departamento a un empleado
UPDATE departamento_empleado
SET fecha_fin = '2026-11-30'
WHERE dni = '1111111A';

INSERT INTO departamento_empleado (cod_dpto, dni, fecha_ini, fecha_fin)
VALUES ('D002', '1111111A', '2026-12-01', NULL);


Dar de alta a otro departamento (el tercero)
INSERT INTO departamento (cod_dpto, nom_dpto)
VALUES ('D003', 'COMERCIAL');

Cambiar el auto commit desde my.ini (mirar capturas de los apuntes)
SET AUTOCOMMIT=0; y ENGINE=INNODB;

Y ahora hacer rollback; para borrar el tercer departamento


Dar de alta a empleados
INSERT INTO empleado(dni, nombre, ape1, ape2, fecha_nac, salario)
VALUES ('1111111B', 'Pepito', 'Bermudez', 'Perez', '2026-11-27', 55000);

Asigno a ese empleado al departamento
INSERT INTO departamento_empleado (cod_dpto, dni, fecha_ini, fecha_fin)
VALUES ('D001', '1111111B', '2026-01-01', NULL);



-- SELECTS
1. Mostrar empleados de cada departamento
SELECT departamento.nom_dpto, empleado.nombre, empleado.ape1, empleado.ape2
FROM departamento, departamento_empleado, empleado
WHERE departamento.cod_dpto = departamento_empleado.cod_dpto
	AND departamento_empleado.dni = empleado.dni
	AND fecha_fin IS NULL;


2. Mostrar empleados actuales del departamento de marketing.
SELECT departamento.nom_dpto, empleado.nombre, empleado.ape1, empleado.ape2
FROM departamento, departamento_empleado, empleado
WHERE departamento.cod_dpto = departamento_empleado.cod_dpto
	AND departamento_empleado.dni = empleado.dni
	AND departamento.nom_dpto = 'MARKETING'
	AND fecha_fin IS NULL;


3. Mostrar el empleado con el salario más alto.
SELECT empleado.nombre, empleado.ape1 
FROM empleado
WHERE salario = (SELECT MAX(salario) from empleado);


4. Mostrar el coste total de los salarios por departamento.
SELECT departamento.nom_dpto, SUM(empleado.salario)
FROM departamento, departamento_empleado, empleado
WHERE departamento.cod_dpto = departamento_empleado.cod_dpto
	AND departamento_empleado.dni = empleado.dni
	AND departamento_empleado.fecha_fin IS NULL
GROUP BY departamento.nom_dpto;


5. Mostrar el número de empleados de cada departamento
SELECT departamento.nom_dpto, COUNT(*)
FROM departamento, departamento_empleado, empleado
WHERE departamento.cod_dpto = departamento_empleado.cod_dpto
	AND departamento_empleado.dni = empleado.dni
	AND departamento_empleado.fecha_fin IS NULL
GROUP BY departamento.nom_dpto;