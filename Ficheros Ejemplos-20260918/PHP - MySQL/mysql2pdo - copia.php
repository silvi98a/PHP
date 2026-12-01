<?php
/*Inserción en tabla - mysql PDO*/

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "empresa";

try {
	//PASO 1. Establezco la conexión.
    $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION); //controla excepciones
	
	//PASO 2. Transacción y Escribo sentencia SQL.
	$conn->beginTransaction(); //Siempre que haga una operación DML (insert, delete, update), se tiene qu poner esto.
		$sql = "INSERT INTO empleado(dni, nombre, ape1, ape2, fecha_nac, salario) 
				VALUES ('0259132G', 'PEPITA', 'SANCHEZ', 'GARCIA', '2026-03-10', 100000)";
		$conn->exec($sql); //Paso 3. ejecuto

		//Inserto 2 departamentos a la vez con una única transacción.
		$sql1 = "INSERT INTO departamento_empleado (cod_dpto, dni, fecha_ini, fecha_fin) 
				VALUES ('D004', '0259132G', '2026-11-30', NULL)";
		$conn->exec($sql1); //Paso 3. ejecuto
	$conn->commit(); //Poner el commit(); para que se guarde en la BDD.
	
    echo "Departamento insertado correctamente.";
    }
catch(PDOException $e)
    {
    echo $sql . "<br>" . $e->getMessage();
	$conn->rollback(); //Poner el rollback(); para poder deshacer cualquier cosa.
    }
	
	
	//PASO 4. Cierra la conexión.
	$conn = null;
?>