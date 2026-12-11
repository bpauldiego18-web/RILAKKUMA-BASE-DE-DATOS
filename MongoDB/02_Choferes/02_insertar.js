// ==================================================================
// CHOFERES - Inserción de documentos
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");   
db.choferes.insertMany([
  {
    nombres: "Carlos Alberto",
    apellidos: "Mamani Quispe",
    dni: "41859632",
    licencia: {
      numero: "H41859632",
      categoria: "A-IIIc",
      fecha_vencimiento: ISODate("2028-06-15")
    },
    estado: "ACTIVO"
  },
  {
    nombres: "Jorge Luis",
    apellidos: "Condori Huanca",
    dni: "43920184",
    licencia: {
      numero: "H43920184",
      categoria: "A-IIIc",
      fecha_vencimiento: ISODate("2027-11-20")
    },
    estado: "ACTIVO"
  },
  {
    nombres: "Miguel Angel",
    apellidos: "Paredes Ticona",
    dni: "45102938",
    licencia: {
      numero: "H45102938",
      categoria: "A-IIIb",
      fecha_vencimiento: ISODate("2027-03-10")
    },
    estado: "ACTIVO"
  },
  {
    nombres: "Roberto",
    apellidos: "Choquehuanca Apaza",
    dni: "40771234",
    licencia: {
      numero: "H40771234",
      categoria: "A-IIIc",
      fecha_vencimiento: ISODate("2026-12-30")
    },
    estado: "SUSPENDIDO"
  }
]);
