// ==================================================================
// VEHICULOS - Creación de colección (tractocamiones y semirremolques) e índice único de placa
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");  
db.createCollection("vehiculos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "tipo",
        "placa",
        "marca",
        "modelo",
        "estado"
      ],
      properties: {
        tipo: {
          enum: ["TRACTOCAMION", "SEMIRREMOLQUE"]
        },
        placa: {
          bsonType: "string",
          description: "Placa única del vehículo"
        },
        marca: {
          bsonType: "string"
        },
        modelo: {
          bsonType: "string"
        },
        anio: {
          bsonType: "int"
        },
        estado: {
          enum: [
            "DISPONIBLE",
            "EN_SERVICIO",
            "MANTENIMIENTO",
            "BAJA"
          ]
        },
        caracteristicas: {
          bsonType: "object",
          required: [
            "traccion",
            "potencia_hp",
            "kilometraje_km",
            "freno_auxiliar"
          ],
          properties: {
            traccion: {
              bsonType: "string"
            },
            potencia_hp: {
              bsonType: "int"
            },
            kilometraje_km: {
              bsonType: ["double", "int", "long", "decimal"]
            },
            freno_auxiliar: {
              bsonType: "string"
            }
          }
        },
        tipo_semirremolque: {
          bsonType: "string"
        },
        propiedad: {
          enum: ["PROPIO", "ALQUILADO"]
        },
        especificaciones: {
          bsonType: "object",
          required: [
            "capacidad_carga_tn",
            "ejes"
          ],
          properties: {
            capacidad_carga_tn: {
              bsonType: ["double", "int", "decimal"]
            },
            ejes: {
              bsonType: "int"
            }
          }
        },
        proveedor: {
          bsonType: "object",
          required: [
            "razon_social",
            "ruc"
          ],
          properties: {
            razon_social: {
              bsonType: "string"
            },
            ruc: {
              bsonType: "string",
              pattern: "^[0-9]{11}$"
            }
          }
        }
      },
      oneOf: [
        {
          properties: {
            tipo: {
              enum: ["TRACTOCAMION"]
            }
          },
          required: ["caracteristicas"]
        },
        {
          properties: {
            tipo: {
              enum: ["SEMIRREMOLQUE"]
            }
          },
          required: [
            "tipo_semirremolque",
            "propiedad",
            "especificaciones"
          ],
          oneOf: [
            {
              properties: {
                propiedad: {
                  enum: ["PROPIO"]
                }
              },
              not: {
                required: ["proveedor"]
              }
            },
            {
              properties: {
                propiedad: {
                  enum: ["ALQUILADO"]
                }
              },
              required: ["proveedor"]
            }
          ]
        }
      ]
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// Índice único para las placas
db.vehiculos.createIndex(
  { placa: 1 },
  { unique: true }
);
