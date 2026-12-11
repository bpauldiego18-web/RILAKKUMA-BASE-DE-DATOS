
USE DB_Transporte_Rilakkuma;
GO

-- 1. Actualizar el telefono de un cliente
UPDATE CLIENTE
SET telefono = '987654321'
WHERE id_cliente = 1;
GO

-- 2. Actualizar el estado de un chofer
UPDATE CHOFER
SET estado = 'SUSPENDIDO'
WHERE id_chofer = 4;
GO

-- 3. Actualizar el monto de un flete
UPDATE FLETE
SET monto_flete = 5000.00
WHERE id_flete = 1;
GO

-- 4. Actualizar el estado de un flete
UPDATE FLETE
SET estado = 'EN_TRANSITO'
WHERE id_flete = 2
AND estado = 'PROGRAMADO';
GO

-- 5. Incrementar el monto de un movimiento de viatico
UPDATE MOVIMIENTO_VIATICO
SET monto = monto + 50.00
WHERE id_movimiento = 1;
GO

-- 6. Actualizar el estado de un semirremolque
UPDATE SEMIRREMOLQUE
SET estado = 'MANTENIMIENTO'
WHERE id_semirremolque = 2;
GO
