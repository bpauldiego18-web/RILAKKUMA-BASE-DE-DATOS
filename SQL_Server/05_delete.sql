-- ====================================================================
-- RILAKKUMA TRANSPORTE - Implementación en SQL Server (T-SQL)
-- Trabajo Final - Base de Datos II
-- ====================================================================

USE DB_Transporte_Rilakkuma;
GO

-- 1. Eliminar adelantos menores a 700 soles registrados por error en un flete que aún está PROGRAMADO
DELETE FROM dbo.MOVIMIENTO_VIATICO
WHERE tipo = 'ADELANTO'
  AND monto < 700.00
  AND id_flete IN (SELECT id_flete FROM dbo.FLETE WHERE estado = 'PROGRAMADO');

-- 2. Eliminar fletes PROGRAMADOS que no tienen guía ni movimientos económicos
DELETE f
FROM dbo.FLETE f
WHERE f.estado = 'PROGRAMADO'
  AND NOT EXISTS (SELECT 1 FROM dbo.GUIA_TRANSPORTISTA g WHERE g.id_flete = f.id_flete)
  AND NOT EXISTS (SELECT 1 FROM dbo.MOVIMIENTO_VIATICO m WHERE m.id_flete = f.id_flete);

-- 3. Eliminar semirremolques alquilados dados de BAJA sin historial de acoplamiento
DELETE s
FROM dbo.SEMIRREMOLQUE s
WHERE s.propiedad = 'ALQUILADO'
  AND s.estado = 'BAJA'
  AND NOT EXISTS (SELECT 1 FROM dbo.ACOPLAMIENTO a WHERE a.id_semirremolque = s.id_semirremolque);

-- 4. Eliminar choferes inactivos o suspendidos que no tengan guías registradas
DELETE c
FROM dbo.CHOFER c
WHERE c.estado IN ('INACTIVO', 'SUSPENDIDO')
  AND NOT EXISTS (SELECT 1 FROM dbo.GUIA_TRANSPORTISTA g WHERE g.id_chofer = c.id_chofer);
GO
