
USE DB_Transporte_Rilakkuma;
GO

-- 1. CLIENTES
SET IDENTITY_INSERT CLIENTE ON;

INSERT INTO CLIENTE
(id_cliente, razon_social, ruc, direccion, telefono, correo, estado)
VALUES
(1, 'CORPORACION ACEROS AREQUIPA S.A.', '20370146994',
 'Av. Enrique Meiggs 297, Parque Industrial, Arequipa',
 '054-381200', 'logistica@acerosarequipa.com', 'ACTIVO'),
(2, 'DISTRIBUIDORA SUR PERU S.A.C.', '20601458921',
 'Parque Industrial Rio Seco Mz. C Lt. 12, Cerro Colorado',
 '959842110', 'despachos@distsurperu.pe', 'ACTIVO'),
(3, 'AGROINDUSTRIAS DEL VALLE TACNA E.I.R.L.', '20532987410',
 'Av. Industrial 1420, Pocollay, Tacna',
 '952410338', 'operaciones@agrovalletacna.com', 'ACTIVO'),
(4, 'CONSTRUCTORA ALTIPLANO S.R.L.', '20455812093',
 'Av. Ejercito 450, Urb. El Siglo, Moquegua',
 '953998877', 'logistica.sur@constaltiplano.pe', 'ACTIVO');

SET IDENTITY_INSERT CLIENTE OFF;
GO

-- 2. CHOFERES
SET IDENTITY_INSERT CHOFER ON;

INSERT INTO CHOFER
(id_chofer, nombres, apellidos, dni, nro_licencia,
 categoria_licencia, fecha_venc_licencia, estado)
VALUES
(1, 'Carlos Alberto', 'Mamani Quispe', '41859632',
 'H41859632', 'A-IIIc', '2028-06-15', 'ACTIVO'),
(2, 'Jorge Luis', 'Condori Huanca', '43920184',
 'H43920184', 'A-IIIc', '2027-11-20', 'ACTIVO'),
(3, 'Miguel Angel', 'Paredes Ticona', '45102938',
 'H45102938', 'A-IIIb', '2027-03-10', 'ACTIVO'),
(4, 'Roberto', 'Choquehuanca Apaza', '40771234',
 'H40771234', 'A-IIIc', '2030-11-24', 'ACTIVO');

SET IDENTITY_INSERT CHOFER OFF;
GO

-- 3. TRACTOCAMIONES
SET IDENTITY_INSERT TRACTOCAMION ON;

INSERT INTO TRACTOCAMION
(id_tractocamion, placa, marca, modelo, anio, caracteristicas, estado)
VALUES
(1, 'V8K-912', 'VOLVO', 'FH 540', 2021,
 'Traccion 6x4, motor 540 HP, freno retardador hidraulico',
 'DISPONIBLE'),
(2, 'V9M-845', 'SCANIA', 'R500 A6x4', 2022,
 'Traccion 6x4, suspension neumatica, litera doble',
 'DISPONIBLE');

SET IDENTITY_INSERT TRACTOCAMION OFF;
GO

-- 4. SEMIRREMOLQUES
SET IDENTITY_INSERT SEMIRREMOLQUE ON;

INSERT INTO SEMIRREMOLQUE
(id_semirremolque, placa, marca, modelo, tipo,
 propiedad, proveedor, estado)
VALUES
(1, 'V1A-981', 'RANDON', 'SR CA 03',
 'Plataforma 3 ejes', 'PROPIO', NULL, 'DISPONIBLE'),
(2, 'V2B-974', 'FACCHINI', 'Furgon Seco 3E',
 'Furgon cerrado', 'PROPIO', NULL, 'DISPONIBLE');

SET IDENTITY_INSERT SEMIRREMOLQUE OFF;
GO

-- 5. ACOPLAMIENTOS
SET IDENTITY_INSERT ACOPLAMIENTO ON;

INSERT INTO ACOPLAMIENTO
(id_acoplamiento, id_tractocamion, id_semirremolque,
 fecha_inicio, fecha_fin)
VALUES
(1, 1, 1, '2026-10-01', NULL),
(2, 2, 2, '2026-10-05', NULL);

SET IDENTITY_INSERT ACOPLAMIENTO OFF;
GO

-- 6. UBIGEO
INSERT INTO UBIGEO
(id_ubigeo, departamento, provincia, distrito, catalogo_oficial)
VALUES
('040102', 'AREQUIPA', 'AREQUIPA', 'ALTO SELVA ALEGRE', 'INEI_PERU'),
('040104', 'AREQUIPA', 'AREQUIPA', 'CERRO COLORADO', 'INEI_PERU'),
('040701', 'AREQUIPA', 'ISLAY', 'MOLLENDO', 'INEI_PERU'),
('180101', 'MOQUEGUA', 'MARISCAL NIETO', 'MOQUEGUA', 'INEI_PERU'),
('180301', 'MOQUEGUA', 'ILO', 'ILO', 'INEI_PERU'),
('230101', 'TACNA', 'TACNA', 'TACNA', 'INEI_PERU');
GO

-- 7. FLETES
SET IDENTITY_INSERT FLETE ON;

INSERT INTO FLETE
(id_flete, id_cliente, distancia_km, fecha_salida,
 fecha_llegada, descripcion_carga, peso_tn, monto_flete, estado)
VALUES
(1, 1, 415.50, '2026-11-02', '2026-11-03',
 'Varillas de acero corrugado 1/2 pulgada',
 28.50, 4800.00, 'ENTREGADO'),
(2, 2, 225.00, '2026-11-08', '2026-11-08',
 'Abarrotes y bebidas embotelladas paletizadas',
 22.00, 2950.00, 'ENTREGADO'),
(3, 3, 420.00, '2026-11-15', '2026-11-16',
 'Insumos agricolas y fertilizantes en sacos',
 26.80, 4650.00, 'ENTREGADO'),
(4, 4, 245.00, '2026-11-22', '2026-11-23',
 'Estructuras metalicas prefabricadas',
 24.00, 3550.00, 'ENTREGADO');

SET IDENTITY_INSERT FLETE OFF;
GO

-- 8. GUIAS DE TRANSPORTISTA
SET IDENTITY_INSERT GUIA_TRANSPORTISTA ON;

INSERT INTO GUIA_TRANSPORTISTA
(id_guia, id_flete, id_chofer, id_acoplamiento,
 serie, numero, fecha_emision,
 id_ubigeo_partida, direccion_partida,
 id_ubigeo_llegada, direccion_llegada,
 motivo_traslado, estado)
VALUES
(1, 1, 1, 1, 'EG01', 1001, '2026-11-02',
 '040104', 'Parque Industrial Rio Seco, Arequipa',
 '230101', 'Av. Celestino Vargas 850, Tacna',
 'Traslado de mercancia por venta', 'EMITIDA'),

(2, 2, 2, 2, 'EG01', 1002, '2026-11-08',
 '040104', 'Almacen Central Cerro Colorado, Arequipa',
 '180101', 'Av. Balta 412, Moquegua',
 'Distribucion comercial regional', 'EMITIDA'),

(3, 3, 1, 1, 'EG01', 1003, '2026-11-15',
 '040701', 'Terminal Portuario Matarani / Mollendo',
 '230101', 'Av. Industrial 1420, Tacna',
 'Importacion trasladada a almacen destino', 'EMITIDA'),

(4, 4, 3, 2, 'EG01', 1004, '2026-11-22',
 '040102', 'Base Operativa Alto Selva Alegre, Arequipa',
 '180301', 'Zona Industrial Pampa Inalambrica, Ilo',
 'Traslado de materiales de construccion', 'EMITIDA');

SET IDENTITY_INSERT GUIA_TRANSPORTISTA OFF;
GO

-- 9. MOVIMIENTOS DE VIATICOS
SET IDENTITY_INSERT MOVIMIENTO_VIATICO ON;

INSERT INTO MOVIMIENTO_VIATICO
(id_movimiento, id_flete, tipo, monto, fecha,
 lugar, comprobante, observacion)
VALUES
(1, 1, 'ADELANTO', 800.00, '2026-11-02',
 'Arequipa', 'VALE-0041',
 'Viaticos iniciales viaje Arequipa - Tacna'),

(2, 1, 'COMBUSTIBLE', 1150.50, '2026-11-02',
 'El Fiscal - Cocachacra', 'F001-008492',
 'Abastecimiento 75 galones Diesel B5 S50'),

(3, 1, 'PEAJE', 142.00, '2026-11-02',
 'Peaje Uchumayo / Tomasiri', 'B002-001928',
 'Peajes ruta sur ida'),

(4, 2, 'COMBUSTIBLE', 680.00, '2026-11-08',
 'La Joya - Arequipa', 'F003-004120',
 'Abastecimiento ruta Arequipa - Moquegua'),

(5, 3, 'COMBUSTIBLE', 1210.00, '2026-11-15',
 'Mollendo', 'F001-009104',
 'Tanque lleno salida puerto');

SET IDENTITY_INSERT MOVIMIENTO_VIATICO OFF;
GO
