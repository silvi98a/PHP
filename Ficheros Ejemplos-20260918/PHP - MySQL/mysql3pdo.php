<?php
/*Inserción en tabla Prepared Statement- mysql PDO*/

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "empresa";

try {
	//1 PASO. Conexión
    $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

	$conn->beginTransaction(); //begin importante!
	
	
	//2. Evitar inyección de código (prepare) y bind parameters
	$stmt = $conn->prepare("INSERT INTO departamento (cod_dpto,nom_dpto) 
							VALUES (:cod_dpto,:nom_dpto)");
    $stmt->bindParam(':cod_dpto', $cod_dpto);
    $stmt->bindParam(':nom_dpto', $nom_dpto);
  
    // insert a row
    $cod_dpto = 'D022';
	$nom_dpto = 'RRHH';
    $stmt->execute();

    // insert another row
    $cod_dpto = 'D003';
	$nom_dpto = 'COMPRAS';
    $stmt->execute();

	$conn->commit();
    echo "New records created successfully";
    }
catch(PDOException $e)
    {
    echo "Error: " . $e->getMessage();
	$conn->rollback(); //Poner el rollback(); para poder deshacer cualquier cosa.
    }
$conn = null;
?>
