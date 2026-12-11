// ==================================================================
// CLIENTES - Inserción de documentos
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");   
db.clientes.insertMany([
  {
    razon_social: "DISTRIBUIDORA SUR PERU S.A.C.",
    ruc: "20451289631",
    contacto: {
      direccion: "Parque Industrial Rio Seco Mz C Lt 12",
      departamento: "Arequipa",
      telefono: "959842110",
      correo: "despachos@distsurperu.pe"
    },
    estado: "ACTIVO",
    fecha_registro: ISODate("2024-03-10")
  },
  {
    razon_social: "AGROINDUSTRIAS DEL VALLE TACNA E.I.R.L.",
    ruc: "20532987410",
    contacto: {
      direccion: "Av. Industrial 1420, Pocollay",
      departamento: "Tacna",
      telefono: "952410338",
      correo: "operaciones@agrovalletacna.com"
    },
    estado: "ACTIVO",
    fecha_registro: ISODate("2024-05-22")
  },
  {
    razon_social: "CONSTRUCTORA ALTIPLANO S.R.L.",
    ruc: "20455812093",
    contacto: {
      direccion: "Calle Los Alamos 310",
      departamento: "Moquegua",
      telefono: "953774120",
      correo: "compras@constaltiplano.pe"
    },
    estado: "INACTIVO",
    fecha_registro: ISODate("2023-11-05")
  }
]);
