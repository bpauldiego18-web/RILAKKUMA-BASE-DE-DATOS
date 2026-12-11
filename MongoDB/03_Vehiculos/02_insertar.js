// ==================================================================
// VEHICULOS - Inserción de 2 tractocamiones y 4 semirremolques
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");  

db.vehiculos.insertMany([
  // TRACTOCAMIONES
  {
    tipo: "TRACTOCAMION",
    placa: "V8K-912",
    marca: "VOLVO",
    modelo: "FH 540",
    anio: 2021,
    estado: "DISPONIBLE",
    caracteristicas: {
      traccion: "6x4",
      potencia_hp: 540,
      kilometraje_km: 185200.5,
      freno_auxiliar: "Retardador Hidraulico VEB+"
    }
  },
  {
    tipo: "TRACTOCAMION",
    placa: "V9M-845",
    marca: "SCANIA",
    modelo: "R500 A6x4",
    anio: 2022,
    estado: "DISPONIBLE",
    caracteristicas: {
      traccion: "6x4",
      potencia_hp: 500,
      kilometraje_km: 142100.0,
      freno_auxiliar: "Scania Retarder Opticruise"
    }
  },
  // SEMIRREMOLQUES
  {
    tipo: "SEMIRREMOLQUE",
    placa: "V1A-981",
    marca: "RANDON",
    modelo: "SR CA 03",
    anio: 2021,
    estado: "DISPONIBLE",
    tipo_semirremolque: "Plataforma",
    propiedad: "PROPIO",
    especificaciones: {
      capacidad_carga_tn: 32,
      ejes: 3
    }
  },
  {
    tipo: "SEMIRREMOLQUE",
    placa: "V2B-974",
    marca: "FACCHINI",
    modelo: "Furgon Seco 3E",
    anio: 2022,
    estado: "DISPONIBLE",
    tipo_semirremolque: "Furgon cerrado",
    propiedad: "PROPIO",
    especificaciones: {
      capacidad_carga_tn: 30,
      ejes: 3
    }
  },
  {
    tipo: "SEMIRREMOLQUE",
    placa: "C4T-990",
    marca: "LIBRELATO",
    modelo: "Tolva Granelera",
    anio: 2023,
    estado: "DISPONIBLE",
    tipo_semirremolque: "Tolva encapsulada",
    propiedad: "ALQUILADO",
    especificaciones: {
      capacidad_carga_tn: 35,
      ejes: 3
    },
    proveedor: {
      razon_social: "ALQUILERES DEL SUR S.A.C.",
      ruc: "20501984512"
    }
  },
  {
    tipo: "SEMIRREMOLQUE",
    placa: "B8P-965",
    marca: "GUERRA",
    modelo: "Cama Baja 3E",
    anio: 2020,
    estado: "BAJA",
    tipo_semirremolque: "Cama baja maquinaria",
    propiedad: "ALQUILADO",
    especificaciones: {
      capacidad_carga_tn: 40,
      ejes: 3
    },
    proveedor: {
      razon_social: "MAQUINARIAS Y REMOLQUES MISTI E.I.R.L.",
      ruc: "20489123410"
    }
  }
]);
