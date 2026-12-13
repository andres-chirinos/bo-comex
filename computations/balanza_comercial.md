---
type: Attested Computation
title: "Balanza Comercial Anual de Bolivia"
description: "Cómputo atestado de la balanza comercial anual de Bolivia (1992–2026) calculado como la diferencia entre Exportaciones FOB e Importaciones CIF."
runtime: "duckdb"
computation: "/queries/balanza_comercial_historica.sql"
status: stable
tags:
  - balanza-comercial
  - computation
  - macroeconomia
  - duckdb
  - "TLP:CLEAR"
sources:
  - id: src-exportaciones
    resource: "/datasets/exportaciones.md"
    title: "Exportaciones de Bolivia (1992–2026)"
  - id: src-importaciones
    resource: "/datasets/importaciones.md"
    title: "Importaciones de Bolivia (1992–2026)"
  - id: src-sql-balanza
    resource: "/queries/balanza_comercial_historica.sql"
    title: "Consulta SQL: Balanza Comercial Histórica"
  - id: src-calidad-deriva
    resource: "/rules/calidad_y_deriva_historica.md"
    title: "Regla de Calidad y Deriva Histórica"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Balanza Comercial Anual de Bolivia"
      en: "Bolivia Annual Trade Balance"
    alt_label:
      es:
        - "Saldo Comercial Anual de Bolivia"
        - "Balanza Comercial FOB-CIF"
      en:
        - "Bolivia Merchandise Trade Balance"
        - "FOB-CIF Annual Trade Balance"
  lineage:
    - relation: prov:used
      path: /datasets/exportaciones.md
      engine: "sql"
      job: "balanza_comercial_historica"
    - relation: prov:used
      path: /datasets/importaciones.md
      engine: "sql"
      job: "balanza_comercial_historica"
  relations:
    - predicate: skos:related
      path: /rules/calidad_y_deriva_historica.md
    - predicate: skos:related
      path: /concepts/terminos_y_marco_legal.md
---

# Balanza Comercial Anual de Bolivia

## Contexto y Definición Económica

La **Balanza Comercial** es la cuenta del sector externo que registra el saldo neto de las transacciones de bienes entre los residentes de Bolivia y el resto del mundo durante un período determinado (mensual o anual). Constituye un componente central de la balanza en cuenta corriente del Balance de Pagos publicado por el Banco Central de Bolivia (BCB) y el Instituto Nacional de Estadística (INE):

$$\text{Balanza Comercial} = \sum \text{Valor FOB}_{\text{Exportaciones}} - \sum \text{Valor CIF}_{\text{Importaciones}}$$

- **Superávit Comercial (`SUPERAVIT`):** Saldo mayor o igual a cero ($\text{Exportaciones FOB} \ge \text{Importaciones CIF}$), indicando entrada neta de divisas por concepto de bienes.
- **Déficit Comercial (`DEFICIT`):** Saldo negativo ($\text{Importaciones CIF} > \text{Exportaciones FOB}$), implicando una demanda de divisas superior al ingreso de exportación.
- **Sin Dato de Exportaciones (`SIN_DATO_EXP`) o Importaciones (`SIN_DATO_IMP`):** Estado explícito emitido cuando cualquiera de los dos agregados anuales resulta `NULL`, evitando clasificaciones falsas de déficit o superávit.

## Metodología y Script Reproducible

El cómputo se implementa de forma determinística en el script SQL [balanza_comercial_historica.sql](../queries/balanza_comercial_historica.sql)[^src-sql-balanza] para el motor `duckdb`, agregando anualmente `SUM(valor)` desde [Exportaciones](../datasets/exportaciones.md)[^src-exportaciones] y `SUM(valor_cif_sus)` desde [Importaciones](../datasets/importaciones.md)[^src-importaciones], unidos mediante `FULL OUTER JOIN` por `gestion` y expresados en millones de dólares estadounidenses (USD).

*(En este paquete sin firma criptográfica de ejecutor, los campos `executor` y `attester` se omiten intencionalmente; `validate.py --strict` emite únicamente el aviso informativo `I205`.)*

## Advertencias de Calidad y Cobertura

Al interpretar la serie 1992–2026 deben observarse tres condiciones documentadas en [Calidad y Deriva Histórica](../rules/calidad_y_deriva_historica.md)[^src-calidad-deriva]:

1. **Gestión 2020 (`SIN_DATO_EXP`):** El archivo `exportaciones/2020.parquet` (`13,811` filas) presenta sus 10 columnas finales —incluido `valor`— **100% `NULL`** en la fuente original. El script detecta `total_exportaciones_fob_usd IS NULL`, deja `exp_fob_millones_usd` y `saldo_comercial_millones_usd` como `NULL`, y etiqueta la gestión como `'SIN_DATO_EXP'` (frente a `6,955.26` millones USD de importaciones CIF).
2. **Inclusión de todos los flujos de exportación (`flujo`):** La suma directa de `valor` en `exportaciones/*.parquet` incluye exportaciones definitivas (`193,029.71` M USD), reexportaciones (`3,555.05` M USD) y efectos personales (`61.76` M USD) en las 34 gestiones pobladas. Para restringir el saldo exclusivamente a exportaciones definitivas de mercancías, debe filtrarse por `flujo` mediante el [Crosswalk de Flujos de Exportación](../crosswalks/flujos_exportacion_canonico.md).
3. **Cobertura parcial de 2026:** Los archivos `2026.parquet` cubren únicamente el primer trimestre (meses 1 a 3).

## Referencia de Resultados Verificados (2020–2026)

| Gestión | Exportaciones FOB (M USD) | Importaciones CIF (M USD) | Saldo Comercial (M USD) | Estado |
| :---: | :---: | :---: | :---: | :---: |
| 2026 (Q1) | 3,581.67 | 2,313.64 | +1,268.03 | `SUPERAVIT` |
| 2025 | 9,702.12 | 10,063.71 | -361.59 | `DEFICIT` |
| 2024 | 9,059.17 | 9,904.45 | -845.28 | `DEFICIT` |
| 2023 | 10,918.69 | 11,489.29 | -570.60 | `DEFICIT` |
| 2022 | 13,924.18 | 11,895.85 | +2,028.34 | `SUPERAVIT` |
| 2021 | 11,259.46 | 9,120.78 | +2,138.68 | `SUPERAVIT` |
| 2020 | `NULL` | 6,955.26 | `NULL` | `SIN_DATO_EXP` |

## Relación con otros Conceptos

- [Exportaciones](../datasets/exportaciones.md): Flujo agregador de valores FOB.
- [Importaciones](../datasets/importaciones.md): Flujo agregador de valores CIF.
- [Calidad y Deriva Histórica](../rules/calidad_y_deriva_historica.md): Detalle de la anomalía de 2020 y granularidad histórica.
- [Términos de Uso y Marco Legal (INE)](../concepts/terminos_y_marco_legal.md): Cláusula de atribución obligatoria.
- [Nomenclatura NANDINA](../concepts/nandina.md): Desagregación arancelaria a nivel de producto.

[^src-exportaciones]: Dataset de Exportaciones de Bolivia (`exportaciones/*.parquet`).
[^src-importaciones]: Dataset de Importaciones de Bolivia (`importaciones/*.parquet`).
[^src-sql-balanza]: Consulta SQL reproducible `queries/balanza_comercial_historica.sql`.
[^src-calidad-deriva]: Regla de calidad y deriva histórica de `bo-comex`.
