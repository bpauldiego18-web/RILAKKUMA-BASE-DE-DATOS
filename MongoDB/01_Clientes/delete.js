
// D.1 Eliminar un cliente inactivo
db.clientes.deleteOne({
    ruc: "20455812093",
    estado: "INACTIVO"
});


// D.2 Eliminar un chofer suspendido
db.choferes.deleteOne({
    dni: "40771234",
    estado: "SUSPENDIDO"
});


// D.3 Eliminar semirremolques dados de baja
db.vehiculos.deleteMany({
    tipo: "SEMIRREMOLQUE",
    estado: "BAJA"
});


// D.4 Eliminar acoplamientos finalizados
db.acoplamientos.deleteMany({
    fecha_fin: { $ne: null }
});
