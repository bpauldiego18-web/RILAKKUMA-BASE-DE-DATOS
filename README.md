# Rilakkuma Transporte

Trabajo Final de **Base de Datos II**. Un mismo dominio (gestión de fletes, guías de transportista y viáticos de una empresa de transporte de carga del sur del Perú) implementado en distintos gestores de base de datos.

## Estructura

```
RILAKKUMA-TRANSPORTE/
├── MongoDB/
│   ├── 00_script_completo_original.js   # todo el script en un solo archivo
│   ├── 01_Clientes/
│   ├── 02_Choferes/
│   ├── 03_Vehiculos/
│   └── 04_Acoplamientos/
├── PostgreSQL/
├── SQL_Server/
├── Oracle/
├── Cassandra/
└── README.md
```

## Estado

| Gestor      | Contenido                                                   | Estado                |
|-------------|-------------------------------------------------------------|-----------------------|
| MongoDB     | 4 colecciones: clientes, choferes, vehiculos, acoplamientos | Completo              |
| Oracle      | 9 tablas, trigger y operaciones DML                         | Disponible            |
| Cassandra   | Keyspace, 6 tablas y operaciones DML                        | Disponible (ver nota) |
| PostgreSQL  | 9 tablas, trigger y operaciones DML (probado en PG 16)     | Completo              |
| SQL Server  | 9 tablas, reglas de negocio y operaciones DML (T-SQL)       | Disponible            |

> **Nota Cassandra:** las operaciones DML usan tablas (`clientes_por_ruc`, `choferes_por_licencia`, `tractocamiones_por_placa`, `fletes_por_cliente`, `guias_viaticos_por_flete`, `semirremolques_por_tipo`) que el bloque de creación aún no define. Falta añadir sus `CREATE TABLE`.

## MongoDB

Adaptación parcial: se migran cinco entidades (Cliente, Chofer, Tractocamión, Semirremolque y Acoplamiento) a cuatro colecciones. Tractocamión y Semirremolque comparten la colección `vehiculos`, diferenciados por el campo `tipo`. Cada colección tiene validador `$jsonSchema` e índices únicos (RUC, DNI, número de licencia, placa).

**Ejecución completa** (requiere `mongosh`):

```bash
mongosh --file MongoDB/00_script_completo_original.js
```

**Ejecución por colección**, en este orden (cada carpeta tiene `01_crear_coleccion`, `02_insertar` y `03_consultas`):

1. `01_Clientes`
2. `02_Choferes`
3. `03_Vehiculos`
4. `04_Acoplamientos` (depende de que `vehiculos` ya tenga datos)

```bash
mongosh --file MongoDB/03_Vehiculos/01_crear_coleccion.js
```

Los scripts crean las colecciones, por lo que fallan si ya existen. Para repetir la prueba, descomentar `db.dropDatabase();` en el script completo.

## PostgreSQL

Detalle y pasos de ejecución en [`PostgreSQL/README.md`](PostgreSQL/README.md).

```bash
psql -U postgres -f PostgreSQL/00_script_completo.sql
```

## SQL Server

Detalle y pasos de ejecución en [`SQL_Server/README.md`](SQL_Server/README.md).

## Oracle y Cassandra

```bash
# Oracle: SQL*Plus o SQL Developer, en el esquema de trabajo
@Oracle/oracle_rilakkuma.sql

# Cassandra
cqlsh -f Cassandra/cassandra_rilakkuma.cql
```
