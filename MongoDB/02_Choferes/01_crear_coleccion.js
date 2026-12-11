// ==================================================================
// CHOFERES - Creación de colección e índices únicos (DNI y licencia)
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");   

db.createCollection("choferes", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "nombres",
        "apellidos",
        "dni",
        "licencia",
        "estado"
      ],
      properties: {
        nombres: {
          bsonType: "string"
        },
        apellidos: {
          bsonType: "string"
        },
        dni: {
          bsonType: "string",
          pattern: "^[0-9]{8}$"
        },
        licencia: {
          bsonType: "object",
          required: [
            "numero",
            "categoria",
            "fecha_vencimiento"
          ],
          properties: {
            numero: {
              bsonType: "string"
            },
            categoria: {
              enum: ["A-IIIb", "A-IIIc"]
            },
            fecha_vencimiento: {
              bsonType: "date"
            }
          }
        },
        estado: {
          enum: [
            "ACTIVO",
            "INACTIVO",
            "SUSPENDIDO"
          ]
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// Índices para que dos conductores no tengan el mismo DNI ni la misma licencia
db.choferes.createIndex(
  { dni: 1 },
  { unique: true }
);

db.choferes.createIndex(
  { "licencia.numero": 1 },
  { unique: true }
);
