-- Mantener precision al convertir stock entre unidades de presentacion y unidades base.
ALTER TABLE `articulos`
  MODIFY COLUMN `Cantidad` decimal(18,8) NOT NULL DEFAULT 0.00000000;
