-- ====================================================================
-- RILAKKUMA TRANSPORTE - PostgreSQL
-- 05. DML - D. Eliminación de datos (DELETE con múltiples campos y condicionales)
-- Cada DELETE protege el historial: solo borra registros sin dependencias.
-- ====================================================================

-- D.1 Eliminar viáticos de tipo ADELANTO menores a 700 soles de la guía T001-4
DELETE FROM movimiento_viatico
WHERE tipo = 'ADELANTO'
  AND monto < 700
  AND id_flete = (SELECT id_flete FROM guia_transportista WHERE serie = 'T001' AND numero = 4);

-- D.2 Eliminar semirremolques alquilados dados de baja y sin historial de acoplamiento
DELETE FROM semirremolque s
WHERE s.propiedad = 'ALQUILADO'
  AND s.estado = 'BAJA'
  AND NOT EXISTS (SELECT 1 FROM acoplamiento a WHERE a.id_semirremolque = s.id_semirremolque);

-- D.3 Eliminar clientes inactivos que nunca contrataron un flete (RN-CLI-04)
DELETE FROM cliente c
WHERE c.estado = 'INACTIVO'
  AND c.ruc = '20455812093'
  AND NOT EXISTS (SELECT 1 FROM flete f WHERE f.id_cliente = c.id_cliente);

-- D.4 Eliminar fletes programados que aún no tienen guía ni movimientos económicos
DELETE FROM flete f
WHERE f.estado = 'PROGRAMADO'
  AND f.fecha_salida > CURRENT_DATE
  AND NOT EXISTS (SELECT 1 FROM guia_transportista g  WHERE g.id_flete = f.id_flete)
  AND NOT EXISTS (SELECT 1 FROM movimiento_viatico mv WHERE mv.id_flete = f.id_flete);

-- Verificación
SELECT 'movimiento_viatico' AS tabla, COUNT(*) AS registros FROM movimiento_viatico
UNION ALL SELECT 'semirremolque', COUNT(*) FROM semirremolque
UNION ALL SELECT 'cliente',       COUNT(*) FROM cliente
UNION ALL SELECT 'flete',         COUNT(*) FROM flete;
