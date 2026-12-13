---
type: Rule
title: "Reglas de Calidad de Datos y Deriva Histórica"
description: "Reglas empíricas documentadas sobre deriva de esquema, nulidad total o parcial, cambios de granularidad, anomalías en importaciones y mojibake CP850 en las 70 particiones Parquet (1992–2026)."
status: stable
tags:
  - rule
  - calidad
  - deriva
  - "TLP:CLEAR"
sources:
  - id: ds-exportaciones
    resource: "/datasets/exportaciones.md"
    title: "Exportaciones de Bolivia (1992–2026)"
  - id: ds-importaciones
    resource: "/datasets/importaciones.md"
    title: "Importaciones de Bolivia (1992–2026)"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Reglas de calidad de datos y deriva histórica"
      en: "Data quality and historical schema-drift rules"
    alt_label:
      es:
        - "Auditoría de calidad Parquet 1992–2026"
        - "Reglas de deriva de esquema bo-comex"
      en:
        - "Historical schema drift and data quality caveats"
  relations:
    - predicate: skos:related
      path: /datasets/exportaciones.md
    - predicate: skos:related
      path: /datasets/importaciones.md
    - predicate: skos:related
      path: /computations/balanza_comercial.md
    - predicate: skos:related
      path: /rules/armonizacion_codigos_ine.md
---

# Reglas de Calidad de Datos y Deriva Histórica

La inspección exhaustiva de las 70 particiones anuales Apache Parquet (35 de [Exportaciones](../datasets/exportaciones.md)[^ds-exportaciones] con `544,635` registros y 35 de [Importaciones](../datasets/importaciones.md)[^ds-importaciones] con `9,606,197` registros, periodo 1992–2026) identifica cinco condiciones obligatorias que todo proceso analítico debe respetar.

## 1. Deriva de Esquema y Nulidad Total en `exportaciones/2020.parquet`

La partición `exportaciones/2020.parquet` (`13,811` registros, meses `1` a `12`) presenta dos rupturas críticas respecto a las otras 34 particiones de exportaciones:

1. **Renombramiento de columna de peso:** utiliza `kilnet` en lugar de `peso_neto_kg`.
2. **Nulidad total en las 10 columnas finales:** las columnas `ciiur3`, `desciiu3`, `clact`, `codact2`, `desact2`, `tnt`, `destnt`, `cltnt`, `kilnet` y `valor` tienen tipo físico Apache Arrow `null` (`100%` valores nulos).

**Reglas obligatorias de consumo:**

- Toda consulta multi-anual que lea `peso_neto_kg` o realice escaneos con patrón glob sobre `exportaciones/*.parquet` DEBE habilitar la unión por nombre de columna: `read_parquet('exportaciones/*.parquet', union_by_name=true)`.
- Toda consulta de saldo o [Balanza Comercial](../computations/balanza_comercial.md) DEBE clasificar explícitamente la gestión `2020` como `SIN_DATO_EXP` (o equivalente cuando `SUM(valor)` sea `NULL`) y NUNCA interpretarla como `DEFICIT` ni reemplazar `NULL` por `0`.

## 2. Cobertura Provisional y Códigos Nulos en `exportaciones/2026.parquet`

La partición `exportaciones/2026.parquet` contiene `3,314` registros provisionales correspondientes exclusivamente al primer trimestre (`mes` en `1`–`3`, total `3,581,669,314.76 USD FOB`).

En esta partición las tres columnas de códigos de clasificaciones económicas internacionales presentan nulidad total (`0 / 3,314` no nulos), mientras que sus columnas descriptivas se encuentran completas (`3,314 / 3,314` no nulos):

- `cuci3`: `100% NULL` (`descuci3` poblada al `100%`).
- `gce3`: `100% NULL` (`desgce3` poblada al `100%`).
- `ciiur3`: `100% NULL` (`desciiu3` poblada al `100%`).

Las comparaciones interanuales deben restringirse al trimestre equivalente (enero–marzo) y los cruces por `cuci3`, `gce3` o `ciiur3` deben contemplar esta nulidad en la gestión provisional 2026.

## 3. Granularidad Desagregada en `exportaciones/2017.parquet`

La partición `exportaciones/2017.parquet` registra `64,870` filas, aproximadamente cuatro veces el volumen de registros de las gestiones adyacentes (`15,933` filas en 2016 y `16,725` filas en 2018), porque conserva granularidad más fina a nivel de declaración o envío sin agregación mensual previa.

Sin embargo, los montos aditivos son consistentes con la serie histórica: `SUM(valor)` asciende a `8,367,078,520.09 USD FOB` (aproximadamente `USD 8,367.08 millones`), en línea con 2016 (`USD 7,258.71 millones`) y 2018 (`USD 9,110.36 millones`). En consecuencia, los consumidores NO DEBEN utilizar `COUNT(*)` como indicador de cantidad de tuplas únicas mes-producto-ruta ni comparar conteos de filas entre 2017 y otros años.

## 4. Uniformidad de Esquema y Anomalías Menores en `importaciones/*.parquet`

Las 35 particiones de `importaciones/*.parquet` mantienen un esquema uniforme de 28 columnas entre 1992 y 2026. No obstante, existen tres anomalías acotadas que deben tratarse explícitamente en controles de calidad:

- **Gravamen aduanero negativo:** `19` registros presentan `gravamen_aduanero_bs < 0`, concentrados íntegramente en la gestión `2000` (valor mínimo `-3,960` Bs.), atribuibles a reliquidaciones o devoluciones arancelarias.
- **Nulos dispersos en `gravamen_aduanero_bs` y `desnan`:** `gravamen_aduanero_bs` presenta valores `NULL` en `4,504` registros (`2018`: 220; `2021`: 4,199; `2022`: 13; `2023`: 10; `2024`: 19; `2025`: 40; `2026`: 3) y la descripción `desnan` presenta `5` registros `NULL` (`2025`: 4; `2026`: 1).
- **Código anómalo de medio de transporte (`medio = 0`):** existe `1` registro atípico en `importaciones/2013.parquet` (`mes = 9`, `aduana = 701` Interior Santa Cruz, `depto = 7`, `pais = 399` Japón, `nandina = 7017900000`) con `medio = 0` y etiqueta corrupta `desmed = 'UEMAETERA'`. Este código queda excluido de la lista controlada [Medios de Transporte](../classifications/medios_transporte.md).

## 5. Mojibake Histórico CP850 en Columnas Textuales

Diversas columnas descriptivas heredan caracteres corruptos por decodificación histórica inconsistente entre páginas de códigos DOS CP850 y Latin-1/UTF-8:

- **`exportaciones`:** `dessec` (`MERCADER═AS NO CLASIFICADAS` en sección `23`), `clact` (`2EXTRACCIËN DE HIDROCARBUROS`, `3EXTRACCIËN DE MINERALES`) y `desact2` (`Casta±a`, `Energ¡a Electrica`).
- **`importaciones`:** `deszon` (`MERCADO COM┌N DE AFRICA MERIDIONAL Y ORIENTAL`), `desadu` (`ADUANA FRONTERA SAN MAT═AS`, `Interior Potos¡`, `Frontera Guayaramer¡n`, `Zona Franca Comercial San Mat¡`) y `despai` (`ESPAÐA`, `ESPAðA`, `RUSIA, FEDERACIaN DE`).

Para visualización limpia y agrupaciones estables, las consultas deben agrupar por código numérico y resolver las etiquetas UTF-8 depuradas desde los catálogos de [Clasificaciones](../classifications/index.md) y las reglas de [Armonización de Códigos INE](armonizacion_codigos_ine.md).

[^ds-exportaciones]: Auditoría estructural sobre las 35 particiones anuales de `exportaciones/*.parquet` (1992–2026).
[^ds-importaciones]: Auditoría estructural sobre las 35 particiones anuales de `importaciones/*.parquet` (1992–2026).
