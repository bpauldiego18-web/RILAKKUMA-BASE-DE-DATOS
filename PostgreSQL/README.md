# PostgreSQL

Implementación del modelo de nueve entidades (ubigeo, cliente, chofer, tractocamion, semirremolque, acoplamiento, flete, guia_transportista y movimiento_viatico). Probado en PostgreSQL 16; requiere la versión 11 o superior.

| Archivo | Contenido |
|---|---|
| `00_script_completo.sql` | Todo en un solo archivo (01 a 05) |
| `01_crear_base_y_tablas.sql` | Crea la base `rilakkuma_transporte`, las 9 tablas, índices únicos parciales y el trigger |
| `02_insertar.sql` | 9 sentencias `INSERT` con múltiples campos |
| `03_consultas.sql` | 6 consultas con `COUNT`, `SUM`, `AVG`, `JOIN`, `GROUP BY` y funciones de ventana |
| `04_actualizar.sql` | 4 sentencias `UPDATE` con múltiples campos y condiciones |
| `05_eliminar.sql` | 4 sentencias `DELETE` con condiciones que protegen el historial |

## Ejecución

```bash
# Todo de una vez
psql -U postgres -f PostgreSQL/00_script_completo.sql

# O por pasos
psql -U postgres -f PostgreSQL/01_crear_base_y_tablas.sql
psql -U postgres -d rilakkuma_transporte -f PostgreSQL/02_insertar.sql
psql -U postgres -d rilakkuma_transporte -f PostgreSQL/03_consultas.sql
psql -U postgres -d rilakkuma_transporte -f PostgreSQL/04_actualizar.sql
psql -U postgres -d rilakkuma_transporte -f PostgreSQL/05_eliminar.sql
```

En **pgAdmin**: crear la base `rilakkuma_transporte`, abrir el Query Tool sobre ella y ejecutar los archivos desde la sección "1. TABLAS" (las instrucciones `CREATE DATABASE` y `\connect` solo funcionan en `psql`).

## Particularidades de PostgreSQL

- `SERIAL` para los identificadores autoincrementales.
- `CHECK` con expresiones regulares (`~`) para RUC, DNI y UBIGEO.
- Índices únicos parciales (`WHERE fecha_fin IS NULL`) para que un vehículo no tenga dos acoplamientos vigentes.
- Función PL/pgSQL + trigger para validar que la fecha de emisión de la guía no sea posterior a la salida del flete.
- `FILTER (WHERE ...)`, `STRING_AGG` y funciones de ventana en las consultas.
