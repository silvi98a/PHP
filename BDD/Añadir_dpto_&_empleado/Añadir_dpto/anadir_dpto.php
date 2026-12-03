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

        $codigo = ($_POST['cod_dpto']);
        $nombre = ($_POST['nom_dpto']);

        //Evitar inyección de código con prepare y bind parameters
        $stmt = $conn->prepare("INSERT INTO departamento (cod_dpto,nom_dpto) 
							VALUES (:cod_dpto,:nom_dpto)");
        $stmt->bindParam(':cod_dpto', $codigo);
        $stmt->bindParam(':nom_dpto', $nombre);

        // $cod_dpto = $codigo;     HARÍA FALTA?
        // $nom_dpto = $nombre;
        $stmt->execute();
    	$conn->commit();

        echo "Se ha añadido el departamento correctamente.";
    }
    catch(PDOException $e) {
        if ($e->errorInfo[1] == 1062) {
            echo "El departamento ya existe.";
        } else {
            echo "Error:  " . $e->getMessage();
            //print_r($e->errorInfo); //ver el array del error          $e->errorInfo[0] -> SQLSTATE: '23000' ---- $e->errorInfo[1] -> código de MySQL: 1062 ---- $e->errorInfo[2] -> mensaje del error                                       
        }
	    $conn->rollback(); //Poner el rollback(); para poder deshacer cualquier cosa.
    }

    $conn = null;
    
}
?>