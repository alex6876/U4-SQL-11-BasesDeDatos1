# Gestion de Conciertos, Recintos, Compras y Tickets en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema de venta de entradas para espectaculos y conciertos que administra recintos, sectores, conciertos, clientes, compras y tickets emitidos.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `conciertos_entradas_3fn` y de sus 6 tablas (`Recintos`, `Sectores`, `Conciertos`, `Clientes`, `Compras` y `Tickets`), estableciendo claves primarias (`PK`), claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre espacios de espectaculos, ubicaciones y tarifas por sector, fechas y horarios de giras, compradores, ordenes de compra y entradas generadas.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de precios base por sector y montos totales de compra, y eliminacion puntual de registros en `Tickets` manteniendo la coherencia del modelo.




<img width="304" height="92" alt="11" src="https://github.com/user-attachments/assets/33e2362c-5abe-4df2-8e99-c21485cf5704" />
