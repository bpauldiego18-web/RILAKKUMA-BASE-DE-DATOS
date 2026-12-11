// ==================================================================
// CHOFERES - Consultas
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");  

// Choferes activos
db.choferes.find({
  estado: "ACTIVO"
});

// Buscar chofer por DNI
db.choferes.findOne({
  dni: "41859632"
});

// Licencias próximas a vencer
db.choferes.find({
  "licencia.fecha_vencimiento": {
    $lte: ISODate("2027-01-01")
  }
});
