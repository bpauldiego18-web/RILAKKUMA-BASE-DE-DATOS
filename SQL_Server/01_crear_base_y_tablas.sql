
CREATE DATABASE DB_Transporte_Rilakkuma;
GO

USE DB_Transporte_Rilakkuma;
GO

-- 1. TABLA CLIENTE
CREATE TABLE CLIENTE (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    razon_social VARCHAR(120) NOT NULL,
    ruc CHAR(11) NOT NULL UNIQUE,
    direccion VARCHAR(150) NOT NULL,
    telefono VARCHAR(15),
    correo VARCHAR(100),
    estado VARCHAR(10) NOT NULL DEFAULT 'ACTIVO',
    CONSTRAINT chk_cliente_ruc
        CHECK (LEN(ruc) = 11 AND ruc NOT LIKE '%[^0-9]%'),
    CONSTRAINT chk_cliente_estado
        CHECK (estado IN ('ACTIVO', 'INACTIVO'))
);
GO

-- 2. TABLA CHOFER
CREATE TABLE CHOFER (
    id_chofer INT IDENTITY(1,1) PRIMARY KEY,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    dni CHAR(8) NOT NULL UNIQUE,
    nro_licencia VARCHAR(12) NOT NULL UNIQUE,
    categoria_licencia VARCHAR(6) NOT NULL,
    fecha_venc_licencia DATE NOT NULL,
    estado VARCHAR(12) NOT NULL DEFAULT 'ACTIVO',
    CONSTRAINT chk_chofer_dni
        CHECK (LEN(dni) = 8 AND dni NOT LIKE '%[^0-9]%'),
    CONSTRAINT chk_chofer_cat
        CHECK (categoria_licencia IN ('A-IIIc', 'A-IIIb')),
    CONSTRAINT chk_chofer_estado
        CHECK (estado IN ('ACTIVO', 'INACTIVO', 'SUSPENDIDO'))
);
GO

-- 3. TABLA TRACTOCAMION
CREATE TABLE TRACTOCAMION (
    id_tractocamion INT IDENTITY(1,1) PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    marca VARCHAR(40) NOT NULL,
    modelo VARCHAR(40) NOT NULL,
    anio SMALLINT,
    caracteristicas VARCHAR(100),
    estado VARCHAR(15) NOT NULL DEFAULT 'DISPONIBLE',
    CONSTRAINT chk_tracto_anio
        CHECK (anio IS NULL OR anio BETWEEN 1995 AND 2030),
    CONSTRAINT chk_tracto_estado
        CHECK (estado IN ('DISPONIBLE', 'EN_SERVICIO',
                          'MANTENIMIENTO', 'BAJA'))
);
GO

-- 4. TABLA SEMIRREMOLQUE
CREATE TABLE SEMIRREMOLQUE (
    id_semirremolque INT IDENTITY(1,1) PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    marca VARCHAR(40),
    modelo VARCHAR(40),
    tipo VARCHAR(40) NOT NULL,
    propiedad VARCHAR(10) NOT NULL,
    proveedor VARCHAR(100),
    estado VARCHAR(15) NOT NULL DEFAULT 'DISPONIBLE',
    CONSTRAINT chk_semi_propiedad
        CHECK (propiedad IN ('PROPIO', 'ALQUILADO')),
    CONSTRAINT chk_semi_proveedor
        CHECK (
            (propiedad = 'PROPIO' AND proveedor IS NULL)
            OR
            (propiedad = 'ALQUILADO' AND proveedor IS NOT NULL)
        ),
    CONSTRAINT chk_semi_estado
        CHECK (estado IN ('DISPONIBLE', 'EN_SERVICIO',
                          'MANTENIMIENTO', 'BAJA'))
);
GO

-- 5. TABLA ACOPLAMIENTO
CREATE TABLE ACOPLAMIENTO (
    id_acoplamiento INT IDENTITY(1,1) PRIMARY KEY,
    id_tractocamion INT NOT NULL,
    id_semirremolque INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    CONSTRAINT fk_acop_tracto
        FOREIGN KEY (id_tractocamion)
        REFERENCES TRACTOCAMION(id_tractocamion),
    CONSTRAINT fk_acop_semi
        FOREIGN KEY (id_semirremolque)
        REFERENCES SEMIRREMOLQUE(id_semirremolque),
    CONSTRAINT chk_acop_fechas
        CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);
GO

-- 6. TABLA UBIGEO
CREATE TABLE UBIGEO (
    id_ubigeo CHAR(6) PRIMARY KEY,
    departamento VARCHAR(60) NOT NULL,
    provincia VARCHAR(60) NOT NULL,
    distrito VARCHAR(60) NOT NULL,
    catalogo_oficial VARCHAR(40) NOT NULL DEFAULT 'INEI_PERU',
    CONSTRAINT chk_ubigeo_cod
        CHECK (LEN(id_ubigeo) = 6
               AND id_ubigeo NOT LIKE '%[^0-9]%')
);
GO

-- 7. TABLA FLETE
CREATE TABLE FLETE (
    id_flete INT IDENTITY(1,1) PRIMARY KEY,
    id_cliente INT NOT NULL,
    distancia_km DECIMAL(7,2) NOT NULL,
    fecha_salida DATE NOT NULL,
    fecha_llegada DATE NULL,
    descripcion_carga VARCHAR(150) NOT NULL,
    peso_tn DECIMAL(6,2) NOT NULL,
    monto_flete DECIMAL(10,2) NOT NULL,
    estado VARCHAR(15) NOT NULL DEFAULT 'PROGRAMADO',
    CONSTRAINT fk_flete_cliente
        FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    CONSTRAINT chk_flete_dist CHECK (distancia_km > 0),
    CONSTRAINT chk_flete_peso CHECK (peso_tn > 0),
    CONSTRAINT chk_flete_monto CHECK (monto_flete > 0),
    CONSTRAINT chk_flete_fechas
        CHECK (fecha_llegada IS NULL OR fecha_llegada >= fecha_salida),
    CONSTRAINT chk_flete_estado
        CHECK (estado IN ('PROGRAMADO', 'EN_TRANSITO',
                          'ENTREGADO', 'ANULADO'))
);
GO

-- 8. TABLA GUIA_TRANSPORTISTA
CREATE TABLE GUIA_TRANSPORTISTA (
    id_guia INT IDENTITY(1,1) PRIMARY KEY,
    id_flete INT NOT NULL UNIQUE,
    id_chofer INT NOT NULL,
    id_acoplamiento INT NOT NULL,
    serie CHAR(4) NOT NULL,
    numero INT NOT NULL,
    fecha_emision DATE NOT NULL,
    id_ubigeo_partida CHAR(6) NOT NULL,
    direccion_partida VARCHAR(150) NOT NULL,
    id_ubigeo_llegada CHAR(6) NOT NULL,
    direccion_llegada VARCHAR(150) NOT NULL,
    motivo_traslado VARCHAR(60) NOT NULL,
    estado VARCHAR(10) NOT NULL DEFAULT 'EMITIDA',

    CONSTRAINT uq_guia_serie_num UNIQUE (serie, numero),
    CONSTRAINT fk_guia_flete
        FOREIGN KEY (id_flete) REFERENCES FLETE(id_flete),
    CONSTRAINT fk_guia_chofer
        FOREIGN KEY (id_chofer) REFERENCES CHOFER(id_chofer),
    CONSTRAINT fk_guia_acop
        FOREIGN KEY (id_acoplamiento)
        REFERENCES ACOPLAMIENTO(id_acoplamiento),
    CONSTRAINT fk_guia_ubigeo_part
        FOREIGN KEY (id_ubigeo_partida)
        REFERENCES UBIGEO(id_ubigeo),
    CONSTRAINT fk_guia_ubigeo_lleg
        FOREIGN KEY (id_ubigeo_llegada)
        REFERENCES UBIGEO(id_ubigeo),
    CONSTRAINT chk_guia_num CHECK (numero > 0),
    CONSTRAINT chk_guia_estado
        CHECK (estado IN ('EMITIDA', 'ANULADA'))
);
GO

-- 9. TABLA MOVIMIENTO_VIATICO
CREATE TABLE MOVIMIENTO_VIATICO (
    id_movimiento INT IDENTITY(1,1) PRIMARY KEY,
    id_flete INT NOT NULL,
    tipo VARCHAR(15) NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    fecha DATE NOT NULL,
    lugar VARCHAR(80),
    comprobante VARCHAR(30),
    observacion VARCHAR(150),
    CONSTRAINT fk_viatico_flete
        FOREIGN KEY (id_flete) REFERENCES FLETE(id_flete),
    CONSTRAINT chk_viatico_monto CHECK (monto > 0),
    CONSTRAINT chk_viatico_tipo
        CHECK (tipo IN ('ADELANTO', 'PEAJE',
                        'COMBUSTIBLE', 'OTRO'))
);
GO
