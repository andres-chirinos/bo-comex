---
type: Variable
title: "Sector Tradicional / No Tradicional (`tnt`)"
description: "Definición semántica Contract-First del código sectorial de exportaciones tradicionales y no tradicionales (TNT) enlazada al contrato físico y al clasificador sectorial."
resource: "/datasets/exportaciones.odcs.yaml#/schema/exportaciones/properties/tnt"
tags:
  - variable
  - sectores-tnt
  - exportaciones
  - tradicional
  - "TLP:CLEAR"
status: stable
sources:
  - id: contrato-exportaciones
    resource: "/datasets/exportaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Exportaciones de Bolivia"
  - id: clasificacion-tnt
    resource: "/classifications/sectores_tnt.md"
    title: "Clasificación de Sectores Tradicional y No Tradicional (TNT)"
  - id: regla-calidad
    resource: "/rules/calidad_y_deriva_historica.md"
    title: "Calidad de Datos y Deriva Histórica en bo-comex"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Sector Tradicional y No Tradicional (TNT)"
      en: "Traditional and Non-Traditional Export Sector (TNT)"
    alt_label:
      es:
        - "código TNT"
        - "sector exportador tradicional"
        - "exportaciones no tradicionales"
      en:
        - "TNT sector code"
        - "export sector classification"
  relations:
    - predicate: dct:conformsTo
      path: /classifications/sectores_tnt.md
    - predicate: skos:exactMatch
      path: /classifications/sectores_tnt.md
---

# Sector Tradicional / No Tradicional (`tnt`)

Clasifica los productos exportados en [Exportaciones de Bolivia](../datasets/exportaciones.md) según la tipología macroeconómica boliviana de exportaciones tradicionales (minerales e hidrocarburos) frente a no tradicionales y efectos personales.[^contrato-exportaciones]

El tipo físico (`int64`) reside exclusivamente en el contrato ODCS v3.2. El catálogo completo de códigos y descripciones se mantiene en [Sectores Tradicional y No Tradicional (TNT)](../classifications/sectores_tnt.md).[^clasificacion-tnt]

## Estructura Jerárquica (`tnt` → `cltnt`) y Advertencia de 2020

- **26 códigos `tnt`:** Valores numéricos `0`–`21`, `30`, `31`, `33` y `34`, acompañados por la etiqueta descriptiva `destnt`.
- **4 macro-sectores `cltnt`:** Los 26 códigos se agregan en `1MINERALES`, `2HIDROCARBUROS`, `3NO TRADICIONALES` y `4EFECTOS PERSONALES`.
- **Nulidad total en la gestión 2020:** En `exportaciones/2020.parquet`, las columnas `tnt`, `destnt` y `cltnt` forman parte del bloque de 10 columnas finales de tipo Arrow `null` (**100% `NULL`** en sus `13.811` filas). Todo desglose sectorial multi-anual debe excluir o señalizar explícitamente la gestión 2020; véase [Calidad de Datos y Deriva Histórica](../rules/calidad_y_deriva_historica.md).[^regla-calidad]

[^contrato-exportaciones]: Contrato físico ODCS v3.2 del dataset de exportaciones (`/datasets/exportaciones.odcs.yaml`).
[^clasificacion-tnt]: Clasificación tabular controlada de los 26 códigos `tnt` y los 4 macro-sectores `cltnt`.
[^regla-calidad]: Auditoría de nulidad en `exportaciones/2020.parquet` y deriva histórica.
