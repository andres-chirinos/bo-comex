# Consultas Analíticas SQL

Este directorio reúne scripts SQL de referencia en formato reproducible para **DuckDB**, ejecutables directamente sobre las particiones Parquet del repositorio (`exportaciones/*.parquet` e `importaciones/*.parquet`):

* [Balanza Comercial Histórica](balanza_comercial_historica.sql) - Serie anual 1992–2026 de exportaciones FOB, importaciones CIF, saldo comercial y estado de balanza (maneja explícitamente el valor `NULL` de exportaciones 2020 como `'SIN_DATO_EXP'`).
* [Socios Comerciales Históricos](socios_comerciales_historicos.sql) - Principales 25 socios comerciales bilaterales (2020–2025) integrados por código numérico INE `pais` con etiqueta canónica.
* [Top 10 Exportaciones Recientes](top_10_exportaciones_recientes.sql) - Ranking de principales subpartidas NANDINA exportadas en la gestión 2025 con relleno a 10 dígitos (`nandina_10d`).
* [Importaciones por Medio de Transporte](importaciones_por_medio_transporte.sql) - Distribución logística de valor CIF, peso bruto y recaudación de gravamen arancelario en la gestión 2024.

## Documentación de Computaciones Atestadas

Las consultas analíticas principales están formalizadas con metadatos de linaje y advertencias metodológicas en [Computaciones Atestadas](../computations/index.md).

*Fuente de datos: Elaboración propia con Base de Datos de Comercio Exterior del Instituto Nacional de Estadística (INE).*
