
USE DB_Transporte_Rilakkuma;
GO

-- 1. Mostrar todos los clientes
SELECT * FROM CLIENTE;
GO

-- 2. Mostrar los choferes activos
SELECT nombres, apellidos, dni, nro_licencia
FROM CHOFER
WHERE estado = 'ACTIVO';
GO

-- 3. Mostrar los fletes con sus respectivos clientes
SELECT
    F.id_flete,
    C.razon_social,
    F.descripcion_carga,
    F.peso_tn,
    F.distancia_km,
    F.monto_flete,
    F.estado
FROM FLETE F
INNER JOIN CLIENTE C
    ON F.id_cliente = C.id_cliente;
GO

-- 4. Mostrar las guias con chofer y datos del flete
SELECT
    G.numero,
    G.serie,
    C.razon_social,
    CH.nombres,
    CH.apellidos,
    G.fecha_emision,
    G.estado
FROM GUIA_TRANSPORTISTA G
INNER JOIN FLETE F ON G.id_flete = F.id_flete
INNER JOIN CLIENTE C ON F.id_cliente = C.id_cliente
INNER JOIN CHOFER CH ON G.id_chofer = CH.id_chofer;
GO

-- 5. Mostrar los vehiculos que forman cada acoplamiento
SELECT
    A.id_acoplamiento,
    T.placa AS tractocamion,
    S.placa AS semirremolque,
    T.marca,
    S.tipo
FROM ACOPLAMIENTO A
INNER JOIN TRACTOCAMION T
    ON A.id_tractocamion = T.id_tractocamion
INNER JOIN SEMIRREMOLQUE S
    ON A.id_semirremolque = S.id_semirremolque;
GO

-- 6. Calcular el total de viaticos por flete
SELECT
    id_flete,
    SUM(monto) AS total_viaticos
FROM MOVIMIENTO_VIATICO
GROUP BY id_flete;
GO

-- 7. Mostrar los fletes entregados
SELECT *
FROM FLETE
WHERE estado = 'ENTREGADO';
GO

-- 8. Mostrar el total facturado por cliente
SELECT
    C.razon_social,
    SUM(F.monto_flete) AS total_fletes
FROM CLIENTE C
INNER JOIN FLETE F ON C.id_cliente = F.id_cliente
GROUP BY C.razon_social;
GO
