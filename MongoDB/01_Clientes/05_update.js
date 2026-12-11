
// C.1 Actualizar el teléfono de un cliente
db.clientes.updateOne(
    { ruc: "20451289631" },
    { $set: { "contacto.telefono": "987654321" } }
);

// C.2 Cambiar el estado de un chofer
db.choferes.updateOne(
    { dni: "41859632" },
    { $set: { estado: "INACTIVO" } }
);

// C.3 Incrementar el kilometraje de un tractocamión
db.vehiculos.updateOne(
    { placa: "V8K-912" },
    { $inc: { "caracteristicas.kilometraje_km": 1000 } }
);

// C.4 Cambiar el estado de los semirremolques disponibles
db.vehiculos.updateMany(
    { tipo: "SEMIRREMOLQUE", estado: "DISPONIBLE" },
    { $set: { estado: "EN_SERVICIO" } }
);
