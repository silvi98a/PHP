Ejercicio 1.- Realizar las siguientes consultas:
1. Mostrar el salario anual y el apellido de los empleados.
SELECT salary*12, last_name FROM employees;

2. Mostrar el trabajo, el apellido y el salario de los empleados ordenados por tipo de trabajo y por salario descendente.
SELECT job_title, last_name, salary
FROM employees, jobs
WHERE jobs.job_id = employees.job_id
ORDER BY salary DESC;

3. Mostrar los nombres de los empleados del departamento 10 y el número de meses que llevan trabajando para la empresa.
SELECT first_name, TIMESTAMPDIFF(MONTH, hire_date, CURDATE()) AS MESES
FROM employees
WHERE department_id = 10;

4. Mostrar los nombres de los empleados y el número de días que llevan trabajando para la empresa,
cuyo salario sea mayor de 2.000$.
SELECT first_name, DATEDIFF(CURDATE(), hire_date)
FROM employees
WHERE salary > 2000;

5. Mostrar el nombre del empleado y la posición en la que aparece la primera letra “E” en dicho nombre, para aquellos empleados cuya comisión sea nula.
SELECT first_name, INSTR(first_name, 'E')
FROM employees
WHERE commission_pct IS NULL;

6. Mostrar el nombre del empleado y su fecha de alta en la empresa con formato Día (nombre del día)
/ Mes (nombre del mes) / YYYY (cuatro dígitos del año) que desempeñen el trabajo de “IT_PROG”.
SELECT first_name, DATE_FORMAT(hire_date, '%W / %M / %Y')
FROM employees
WHERE job_id = 'IT_PROG';

7. Mostrar el nombre del empleado y el número de su departamento. Si es el 10 debe aparecer el literal “Contabilidad”, si es el 20 “Investigación”, si es el 30 “Ventas” y si es el 40 “Operaciones”.
SELECT first_name,
       CASE department_id
            WHEN 10 THEN 'Contabilidad'
            WHEN 20 THEN 'Investigación'
            WHEN 30 THEN 'Ventas'
            WHEN 40 THEN 'Operaciones'
            ELSE department_id
       END
FROM employees;

8. Mostrar el nombre del empleado y una columna que contenga el salario multiplicado por la comisión
cuya cabecera sea “Bono”, si el empleado no tiene comisión asignarle 0 en la columna ‘Bono’.
SELECT first_name, IFNULL(salary * commission_pct, 0) AS Bono
FROM employees;

9. Mostrar el salario medio de aquellos empleados cuyo trabajo sea el de “IT_PROG”.
SELECT AVG(salary)
FROM employees
WHERE job_id = 'IT_PROG';

10. Encontrar, entre los empleados, el salario más alto, el más bajo y la diferencia entre ambos.
SELECT MAX(salary), MIN(salary), MAX(salary) - MIN(salary)
FROM employees;

11. Hallar el número de trabajos distintos que existen en el departamento 30.
SELECT COUNT(DISTINCT job_id)
FROM employees
WHERE department_id = 30;

12. Encontrar que departamentos tienen al menos dos trabajos distintos.
SELECT department_id
FROM employees
GROUP BY department_id
HAVING COUNT(DISTINCT job_id) >= 2;

13. Encontrar el número de trabajos diferentes, que se desempeñan en el departamento 30, para aquellos empleados cuyo salario se comprende entre 1.000 y 7.800$.
SELECT COUNT(DISTINCT job_id)
FROM employees
WHERE department_id = 30
  AND salary BETWEEN 1000 AND 7800;
  

14. Contar el número de personas que realizan un trabajo determinado, dentro de cada departamento.
SELECT department_id, job_id, COUNT(*)
FROM employees
GROUP BY department_id, job_id;

15. Mostrar el nombre de los empleados, número y nombre de departamento, número y los tres primeros caracteres de la localidad donde se encuentra el departamento, para aquellos empleados que
trabajen en el departamento 20 o que sea vendedor (que su trabajo comience por ‘SA’).
SELECT e.first_name, d.department_id, d.department_name,
       l.location_id, SUBSTR(l.city, 1, 3)
FROM employees e, departments d, locations l
WHERE e.department_id = d.department_id
  AND d.location_id = l.location_id
  AND (d.department_id = 20 OR e.job_id LIKE 'SA%');
  
16. Mostrar el nombre del empleado, identificador de trabajo, el nombre y código del departamento en el
que trabaja.
SELECT e.first_name, e.job_id, d.department_name, d.department_id
FROM employees e, departments d
WHERE e.department_id = d.department_id;

17. En la consulta anterior existen departamentos que no tienen empleados. Mostrar también esta información.
18. Nombre completo del empleado que más gana.
SELECT CONCAT(first_name, ' ', last_name)
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

19. Mostrar el nombre, el trabajo y el salario de todos los empleados que tienen un salario superior al
salario más bajo del departamento 30. Ordenar la recuperación por orden descendente de salarios.
SELECT first_name, job_id, salary
FROM employees
WHERE salary > (SELECT MIN(salary) FROM employees WHERE department_id = 30)
ORDER BY salary DESC;

20. Encontrar quienes son los trabajadores que tienen por jefe a ‘King’.
SELECT first_name
FROM employees
WHERE manager_id IN (SELECT employee_id FROM employees WHERE last_name = 'King');

21. Nombre del día de la semana en el que más empleados entraron a la empresa.
SELECT DAYNAME(hire_date)
FROM employees
GROUP BY DAYNAME(hire_date)
ORDER BY COUNT(*) DESC
LIMIT 1;

22. Encontrar el nombre, trabajo, salario y fecha de alta de aquellos empleados que cobren más que
cualquier vendedor (job_id ‘SA…’). Ordenar la salida por orden descendente de salarios.
SELECT first_name, job_id, salary, hire_date
FROM employees
WHERE salary > ALL (SELECT salary FROM employees WHERE job_id LIKE 'SA%')
ORDER BY salary DESC;

23. Encontrar el nombre, departamento, salario y trabajo de aquellos empleados que trabajan en el
mismo departamento que ‘Irene’, y cuyo salario es menor a la media de los salarios del departamento 10.
SELECT first_name, department_id, salary, job_id
FROM employees
WHERE department_id IN (SELECT department_id FROM employees WHERE first_name = 'Irene')
  AND salary < (SELECT AVG(salary) FROM employees WHERE department_id = 10);
  
24. Mostrar el nombre del empleado y la localidad donde trabaja, para los que tengan comisión o que
trabajen en el mismo departamento que ‘Irene’.




























Ejercicio 2.- Realizar las siguientes operaciones:
Insertar los siguientes datos en las tablas correspondientes:
1. Un empleado para la ciudad de ‘Madrid’, que trabaje en el departamento de ‘Formación’ y su trabajo sea
‘Formador Oracle’.
2. Un empleado para la ciudad de ‘Barcelona’ que trabaje en el departamento de ‘Viajes’ y su trabajo sea
‘Agente de Viajes Nacionales’.
3. Actualizar el salario de los empleados que trabajen en el departamento de ‘Matos’. Asignarle un salario
igual al incremento de un 15% respecto a la media de los salarios del departamento 20.
4. Dejar la fecha de alta del empleado igual a la fecha del sistema para aquellos empleados de la ciudad
con código 1500 y cuyo salario sea superior a la media de los salarios de analistas de la empresa.
5. Establecer al empleado ‘Jones’ como ANALISTA del departamento 20 y con un incremento del 13% de
su salario, (suponemos un único Jones).
6. Borrar los empleados cuyo salario sea inferior a 5000$.
Ejercicio 3.- Para seguir practicando
1. Nombres, apellidos y salario de los empleados ordenado por el apellido en orden ascendente.
2. Nombre, salario y fecha de alta en la empresa de los empleados del departamento de Marketing.
3. Nombre, salario y fecha de alta en la empresa de los empleados del departamento de Marketing cuyo
salario sea superior a 5000.
4. Nombre, apellido de los empleados con más de 10 años de antigüedad.
5. Nombre, apellido, salario y comisión de los empleados con salario no superior a 3000 y que se incorporaron a la empresa en el año 1997.
6. Datos de los empleados cuyo nombre empieza por ‘J’
7. Datos de los empleados cuyo nombre empieza por ‘J’ y su apellido por ‘L’
8. Datos de los empleados que trabajan en departamentos ubicados en Southlake.
9. Datos de los empleados que pertenecen a departamentos ubicados en el país United Kingdom.
10.Datos de los empleados que desarrollan la labor de Accountant o Shipping Clerk.
11.Relación de puestos de trabajo y fechas, por las que ha pasado el empleado Neena Kochhar.
12.Datos de los empleados que no cobran comisión.
13.Datos de los empleados que se dieron de alta en la empresa en el mes de Junio del año 94.
14. Mostrar los datos de los empleados junto con el mes (en letra) en que se incorporaron.
15. Mostrar para cada empleado el número de días que llevan trabajando en la empresa.
16.Mostrar los nombres de los departamentos que incorporaron empleados en el año 1994.
17.Nombre, apellido y salario de los empleados, rellenando el campo nombre con ** hasta completar 20
caracteres por la derecha, el apellido completandolo con ### hasta obtener 30 caracteres por la derecha
y el salario completandolo con 0 por la izquierda hasta obtener 10 caracteres.
18. Datos de los empleados, junto con su salario incrementado en un 7,5%.
19. Mostrar el nombre, salario y comisión de los empleados. En caso que no cobraran comisión se mostraría como comisión el valor 0.
20. Numero total de empleados.
21. Suma de los salarios de todos los empleados.
22. Numero total de departamentos.
23. Suma de los salarios de todos los empleados agrupados por departamento.
24. Media de los salarios de los empleados del departamento de Marketing.
25.Suma de las comisiones agrupadas por departamentos.
26. Suma de los salarios de los empleados de United Kingdom.
27.Suma de los salarios de los empleados de Europe.
28. Número de empleados agrupados por departamento y ciudad.
29.Número de empleados agrupados por departamento y ciudad de la región Americas.
30.Número de departamentos ubicados en cada una de las regiones.
31.Mostrar ordenado por nombre de departamento los que tengan menos de 5 empleados.
32.Mostrar el nombre del empleado con salario máximo.
33. Mostrar el nombre del departamento al que pertenece el empleado con salario máximo.
34. Datos del empleado más joven de la empresa.
35.Datos del empleado más antiguo de la empresa.