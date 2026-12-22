<?php
$db_server = "127.0.0.1";
$db_username = "root";
$db_pass = "";
$db_name = "youshop";
$conn ="" ;
    try {
        $conn =  new PDO("mysql:host=$db_server;dbname=$db_name", $db_username, $db_pass);
        

         echo"you are connected";

                $sql = $conn->prepare("SELECT * FROM categories");
                $sql->execute();
                $categories = $sql->fetchAll(PDO::FETCH_ASSOC);
                var_dump($categories);
                

    } catch (PDOException $e) {

      echo "Could not connect: " . $e->getMessage();

}

  

?>