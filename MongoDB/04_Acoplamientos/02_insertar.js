// ==================================================================
// ACOPLAMIENTOS - Registro de acoplamientos vigentes
// REQUISITO: ejecutar antes 03_Vehiculos/02_insertar.js (se buscan los vehículos por placa)
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");   // equivale a: use rilakkuma_transporte;

const tracto1 = db.vehiculos.findOne({
  placa: "V8K-912",
  tipo: "TRACTOCAMION"
});
const tracto2 = db.vehiculos.findOne({
  placa: "V9M-845",
  tipo: "TRACTOCAMION"
});
const semi1 = db.vehiculos.findOne({
  placa: "V1A-981",
  tipo: "SEMIRREMOLQUE"
});
const semi2 = db.vehiculos.findOne({
  placa: "V2B-974",
  tipo: "SEMIRREMOLQUE"
});
// Verificar que los cuatro vehículos existan
if (!tracto1 || !tracto2 || !semi1 || !semi2) {
  throw new Error("No se encontraron todos los vehículos necesarios.");
}

db.acoplamientos.insertMany([
  {
    tractocamion_id: tracto1._id,
    semirremolque_id: semi1._id,
    fecha_inicio: ISODate("2026-12-01"),
    fecha_fin: null
  },
  {
    tractocamion_id: tracto2._id,
    semirremolque_id: semi2._id,
    fecha_inicio: ISODate("2026-12-01"),
    fecha_fin: null
  }
]);
