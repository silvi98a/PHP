<?php
require_once '../../Funciones_BDD/func_bdd.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {

    try {
        //Conexión
        inicio_bdd();
        
        //Evitar inyección de código con prepare y bind parameters
        alta_emp();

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