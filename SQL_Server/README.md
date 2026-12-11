# SQL Server

Implementación del modelo de nueve entidades en T-SQL (CLIENTE, CHOFER, TRACTOCAMION, SEMIRREMOLQUE, UBIGEO, ACOPLAMIENTO, FLETE, GUIA_TRANSPORTISTA y MOVIMIENTO_VIATICO). Base de datos: `DB_Transporte_Rilakkuma`.

| Archivo | Contenido |
|---|---|
| `00_script_completo.sql` | Todo en un solo archivo (01 a 05) |
| `01_crear_base_y_tablas.sql` | Crea la base de datos (con intercalación `Modern_Spanish_CI_AS`), las 9 tablas, índices filtrados y triggers |
| `02_insertar.sql` | 9 sentencias `INSERT` con múltiples campos |
| `03_consultas.sql` | 4 consultas con `COUNT`, `SUM`, `AVG`, `JOIN` y `GROUP BY` |
| `04_actualizar.sql` | 4 sentencias `UPDATE` |
| `05_eliminar.sql` | 4 sentencias `DELETE` que solo afectan registros sin historial |

## Ejecución

Abrir los archivos en **SQL Server Management Studio** (están guardados en UTF-8 con BOM para que se vean bien las tildes) y ejecutarlos en orden, o usar `sqlcmd`:

```bash
sqlcmd -S . -i SQL_Server/00_script_completo.sql
```

`01_crear_base_y_tablas.sql` elimina y vuelve a crear la base `DB_Transporte_Rilakkuma` si ya existe.

## Reglas de negocio que aplica el motor

| Regla | Mecanismo |
|---|---|
| RN-ACO-02 / RN-ACO-03: una unidad no tiene dos acoplamientos vigentes | Índices únicos filtrados (`WHERE fecha_fin IS NULL`) |
| RN-ACO-06: sin periodos de acoplamiento superpuestos | Trigger `trg_acoplamiento_reglas` |
| RN-TRA-02 / RN-SEM-04: solo unidades DISPONIBLES forman un acoplamiento nuevo | Trigger `trg_acoplamiento_reglas` |
| RN-GUI-06: la guía no se emite después de la salida del flete | Trigger `trg_guia_reglas` |
| RN-GUI-07: el acoplamiento está vigente en la fecha del transporte | Trigger `trg_guia_reglas` |
| RN-GUI-08: chofer ACTIVO con licencia vigente | Trigger `trg_guia_reglas` |
| RN-CLI-03: solo clientes ACTIVOS contratan fletes nuevos | Trigger `trg_flete_cliente_activo` |
| RN-FLE-04 / RN-FLE-05, RN-ACO-04, RN-SEM-03 y los dominios de estado | Restricciones `CHECK` |
| RN-CLI-01, RN-CHO-01 / RN-CHO-02, RN-TRA-01, RN-SEM-01, RN-GUI-02 / RN-GUI-03 | Restricciones `UNIQUE` |

Las reglas de conservación del historial (RN-CLI-04, RN-CHO-07, RN-ACO-08/09, RN-MOV-09) se respetan en los `DELETE`: solo se eliminan registros que no tienen guías, acoplamientos ni movimientos asociados.
