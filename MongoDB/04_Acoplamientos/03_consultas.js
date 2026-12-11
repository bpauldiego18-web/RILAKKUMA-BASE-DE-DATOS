// ==================================================================
// ACOPLAMIENTOS - Consultas
// ==================================================================

db = db.getSiblingDB("rilakkuma_transporte");   // equivale a: use rilakkuma_transporte;

// Acoplamientos registrados
db.acoplamientos.find().pretty();
