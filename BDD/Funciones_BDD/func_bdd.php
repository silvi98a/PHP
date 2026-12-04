<?php  

require_once '../Funciones_BDD/func_limpiar.php'; //Paso la función limpiar

function inicio_bdd() { //Función para iniciar la BDD
    $servername = "localhost";
    $username = "root";
    $password = "";
    $dbname = "empresa";

    $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $conn->beginTransaction(); //begin importante!
}

function alta_dpto() { //Función para dar de alta a un departamento
    $conn = "";
    $codigo = "";
    $nombre = "";
        $stmt = $conn->prepare("INSERT INTO departamento (cod_dpto,nom_dpto) 
							VALUES (:cod_dpto,:nom_dpto)");
        $stmt->bindParam(':cod_dpto', $codigo);
        $stmt->bindParam(':nom_dpto', $nombre);

        $codigo = funcion_limpiar($_POST['cod_dpto']); //Paso la función_limpiar a lo que recojo del form
        $nombre = funcion_limpiar($_POST['nom_dpto']);

        $stmt->execute();
    	$conn->commit();
        $conn = null;
}


function alta_emp() {
    $conn = "";
    $dni = "";
    $nombre = "";
    $ape1 = "";
    $ape2 = "";
    $fecha_nac = "";
    $salario = 0;
    
        $stmt = $conn->prepare("INSERT INTO empleado (dni,nombre,ape1,ape2,fecha_nac,salario) 
							VALUES (:dni,:nombre,:ape1,:ape2,:fecha_nac,:salario)");
        $stmt->bindParam(':dni', $dni);
        $stmt->bindParam(':nombre', $nombre);
        $stmt->bindParam(':ape1', $ape1);
        $stmt->bindParam(':ape2', $ape2);
        $stmt->bindParam(':fecha_nac', $fecha_nac);
        $stmt->bindParam(':salario', $salario);

        $dni = ($_POST['dni']);
        $nombre = ($_POST['nombre']);
        $ape1 = ($_POST['ape1']);
        $ape2 = ($_POST['ape2']);
        $fecha_nac = ($_POST['fecha_nac']);
        $salario = ($_POST['salario']);

        $stmt->execute();
    	$conn->commit();
        $conn = null;
}
?>