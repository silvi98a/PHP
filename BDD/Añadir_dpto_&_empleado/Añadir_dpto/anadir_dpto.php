<?php
require_once '../../Funciones_BDD/func_bdd.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {

    try {
        //Conexión
        inicio_bdd();

        //Evitar inyección de código con prepare y bind parameters
        alta_dpto();

        echo "Se ha añadido el departamento correctamente.";
    }
    catch(PDOException $e) {
        if ($e->errorInfo[1] == 1062) {
            echo "El departamento ya existe.";
        } else {
            echo "Error:  " . $e->getMessage();//print_r($e->errorInfo); //ver el array del error          $e->errorInfo[0] -> SQLSTATE: '23000' ---- $e->errorInfo[1] -> código de MySQL: 1062 ---- $e->errorInfo[2] -> mensaje del error
        }
	    $conn->rollback(); //Poner el rollback(); para poder deshacer cualquier cosa.
    }
    $conn = null;

}
?>