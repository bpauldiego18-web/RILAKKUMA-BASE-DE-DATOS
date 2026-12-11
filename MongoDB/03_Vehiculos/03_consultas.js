// ==================================================================
// VEHICULOS - Consultas
// ==================================================================


// Todos los vehículos
db.vehiculos.find();

// Solo tractocamiones
db.vehiculos.find({
  tipo: "TRACTOCAMION"
}).pretty();

// Solo semirremolques
db.vehiculos.find({
  tipo: "SEMIRREMOLQUE"
}).pretty();

// Vehículos disponibles
db.vehiculos.find({
  estado: "DISPONIBLE"
}).pretty();
