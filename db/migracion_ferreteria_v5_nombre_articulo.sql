-- Ampliar el nombre del articulo y sus copias en detalles hasta 255 caracteres.
START TRANSACTION;

ALTER TABLE `articulos`
  MODIFY COLUMN `Nombre` varchar(255) NOT NULL;

ALTER TABLE `detalle_temp`
  MODIFY COLUMN `nombreArticulo` varchar(255) NOT NULL;

ALTER TABLE `detalle_venta_articulos`
  MODIFY COLUMN `nombreArticulo` varchar(255) NOT NULL;

ALTER TABLE `detalle_cotizacion`
  MODIFY COLUMN `NombreArticulo` varchar(255) NOT NULL;

ALTER TABLE `detalle_cotizacion_temp`
  MODIFY COLUMN `nombreArticulo` varchar(255) NOT NULL;

COMMIT;
