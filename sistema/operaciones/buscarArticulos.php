<?php 

    include "../../conexion.php";
    //Busqueda de artículo en venta
    $buscador=mysqli_query($conexionDB,"SELECT * FROM articulos WHERE Nombre LIKE LOWER('%".$_POST["buscar"]."%')"); 
    mysqli_close($conexionDB);
    $numero = mysqli_num_rows($buscador); ?>


        <h5 class="card-tittle">Resultados encontrados (<?php echo $numero; ?>):</h5>

<?php while($resultado = mysqli_fetch_assoc($buscador)){ ?>


        <p><?php echo $resultado["IdArticulo"]; ?> - <?php echo $resultado["Nombre"] ?> - 
        <?php echo number_format((float) $resultado['Cantidad'], 1, '.', '') ?> - S/.<?php echo number_format((float)$resultado["Precio_Unitario"], 2) ?></p>


<?php } ?>