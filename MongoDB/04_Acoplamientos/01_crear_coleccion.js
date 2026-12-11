// ==================================================================
// ACOPLAMIENTOS - Creación de colección e índices únicos parciales
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");   // equivale a: use rilakkuma_transporte;

db.createCollection("acoplamientos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "tractocamion_id",
        "semirremolque_id",
        "fecha_inicio",
        "fecha_fin"
      ],
      properties: {
        tractocamion_id: {
          bsonType: "objectId",
          description: "Referencia al documento del tractocamion"
        },
        semirremolque_id: {
          bsonType: "objectId",
          description: "Referencia al documento del semirremolque"
        },
        fecha_inicio: {
          bsonType: "date"
        },
        fecha_fin: {
          bsonType: ["date", "null"]
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// Un tractocamión no puede tener dos acoplamientos vigentes (fecha_fin: null) a la vez
db.acoplamientos.createIndex(
  { tractocamion_id: 1 },
  {
    unique: true,
    partialFilterExpression: {
      fecha_fin: null
    }
  }
);

// Un semirremolque tampoco puede estar acoplado a dos tractocamiones a la vez
db.acoplamientos.createIndex(
  { semirremolque_id: 1 },
  {
    unique: true,
    partialFilterExpression: {
      fecha_fin: null
    }
  }
);
