<?php

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "empresa";

if ($_SERVER['REQUEST_METHOD'] == 'POST') {

    try {
        //Conexión
        $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
        $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

        $conn->beginTransaction(); //begin importante!

        $dni = ($_POST['dni']);
        $nombre = ($_POST['nombre']);
        $ape1 = ($_POST['ape1']);
        $ape2 = ($_POST['ape2']);
        $fecha_nac = ($_POST['fecha_nac']);
        $salario = ($_POST['salario']);


        //Evitar inyección de código con prepare y bind parameters
        $stmt = $conn->prepare("INSERT INTO empleado (dni,nombre,ape1,ape2,fecha_nac,salario) 
							VALUES (:dni,:nombre,:ape1,:ape2,:fecha_nac,:salario)");
        $stmt->bindParam(':dni', $dni);
        $stmt->bindParam(':nombre', $nombre);
        $stmt->bindParam(':ape1', $ape1);
        $stmt->bindParam(':ape2', $ape2);
        $stmt->bindParam(':fecha_nac', $fecha_nac);
        $stmt->bindParam(':salario', $salario);


        $stmt->execute();
    	$conn->commit();

        echo "Se ha dado de alta al empleado correctamente.";
    }
    catch(PDOException $e) {
        if ($e->errorInfo[1] == 1062) {
            echo "El empleado ya existe.";
        } else {
            echo "Error:  " . $e->getMessage();
        }
        $conn->rollback(); //Poner el rollback(); para poder deshacer cualquier cosa.

    }
    

    $conn = null;
    
}
?>