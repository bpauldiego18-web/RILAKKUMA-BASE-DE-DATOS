-- ====================================================================
-- RILAKKUMA TRANSPORTE - PostgreSQL
-- 04. DML - C. Actualización de datos (UPDATE con múltiples campos y condicionales)
-- ====================================================================

-- C.1 Actualizar teléfono, correo y dirección de un cliente activo
UPDATE cliente
SET telefono  = '959842115',
    correo    = LOWER('DESPACHOS@DISTSURPERU.PE'),
    direccion = 'Parque Industrial Rio Seco Mz C Lt 12 - Cerro Colorado'
WHERE ruc = '20451289631'
  AND estado = 'ACTIVO';

-- C.2 Reactivar chofer suspendido tras renovar su licencia (+12 meses)
UPDATE chofer
SET fecha_venc_licencia = fecha_venc_licencia + INTERVAL '12 months',
    estado = 'ACTIVO'
WHERE dni = '40771234'
  AND categoria_licencia = 'A-IIIc'
  AND estado = 'SUSPENDIDO';

-- C.3 Poner en servicio un tractocamión y registrar la ruta asignada
UPDATE tractocamion
SET estado = 'EN_SERVICIO',
    caracteristicas = caracteristicas || ' | Asignado a ruta Arequipa-Tacna'
WHERE placa = 'V8K-912'
  AND marca = 'VOLVO'
  AND estado = 'DISPONIBLE';

-- C.4 Registrar la entrega de un flete en ruta y sumar recargo por maniobra
UPDATE flete
SET estado        = 'ENTREGADO',
    fecha_llegada = '2026-11-26',
    monto_flete   = monto_flete + 150.00
WHERE id_cliente = (SELECT id_cliente FROM cliente WHERE ruc = '20532987410')
  AND estado = 'EN_RUTA'
  AND peso_tn > 20;

-- Verificación de los cambios
SELECT ruc, telefono, correo, direccion FROM cliente WHERE ruc = '20451289631';
SELECT dni, fecha_venc_licencia, estado FROM chofer WHERE dni = '40771234';
SELECT placa, estado, caracteristicas FROM tractocamion WHERE placa = 'V8K-912';
SELECT id_flete, estado, fecha_llegada, monto_flete FROM flete WHERE descripcion_carga = 'Fertilizantes granulados';
