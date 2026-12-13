---
type: Classification
title: "Medios de Transporte (INE)"
description: "Lista controlada de los 11 códigos canónicos de medios de transporte alineados entre exportaciones (medi) e importaciones (medio) en Bolivia (1992–2026)."
resource: "/classifications/medios_transporte.csv"
status: stable
tags:
  - clasificador
  - transporte
  - logistica
  - ine
  - "TLP:CLEAR"
sources:
  - id: dp-clasificaciones
    resource: "/classifications/datapackage.yaml"
    title: "Data Package de Clasificaciones Oficiales de Comercio Exterior de Bolivia"
  - id: regla-calidad
    resource: "/rules/calidad_y_deriva_historica.md"
    title: "Reglas de Calidad de Datos y Deriva Histórica"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Medios de transporte (INE)"
      en: "Modes of transport (INE)"
    alt_label:
      es:
        - "Catálogo de vías y medios de transporte"
        - "Códigos medi / medio INE"
      en:
        - "INE transport mode classification"
  metadata:
    - path: /classifications/datapackage.yaml
      sha256: deeb4f5940ff8ba2922b977d9686e9d06bb32dca253a23312c3baceae4b61d09
      standard: datapackage/2.0
  contracts:
    - path: /classifications/medios_transporte.schema.json
      sha256: 955c34a8d7ae8fc2712ce8b7a0570c951e5964c354f05c732697999a16efac9c
      standard: tableschema/2.0
  distributions:
    - path: /classifications/medios_transporte.csv
      sha256: 700dafe7cf615c40c746f8918e60141b2c364f132f417a672af255abdbf2398f
      media_type: text/csv
      byte_size: 1239
  relations:
    - predicate: dct:spatial
      ref: https://www.wikidata.org/wiki/Q750
    - predicate: skos:related
      path: /variables/medio_transporte.md
    - predicate: skos:related
      path: /rules/calidad_y_deriva_historica.md
    - predicate: skos:related
      path: /datasets/exportaciones.md
    - predicate: skos:related
      path: /datasets/importaciones.md
---

# Medios de Transporte (INE)

Catálogo tabular controlado de los 11 códigos canónicos de medios de transporte (`code`, `label`, `valid_from`, `valid_to`, `notes`) compartidos entre `exportaciones.medi` e `importaciones.medio` desde `1992-01-01`.[^dp-clasificaciones]

- Armoniza las variaciones históricas de etiquetas entre exportaciones e importaciones (por ejemplo, código `1` *Ferroviario-Marítimo* / *MARITIMA -FERROVIARIA*, código `2` *Carretero-Marítimo* / *MARITIMA-CARRETERA* y código `11` *OTRA-INTERMODAL* / *OTROS*).
- **Exclusión del código anómalo `0`:** En `importaciones/2013.parquet` existe un único registro corrupto con `medio = 0` y etiqueta `UEMAETERA` (mes `9`, aduana `701`), documentado en [Reglas de Calidad de Datos y Deriva Histórica](../rules/calidad_y_deriva_historica.md) y excluido deliberadamente de esta lista controlada.[^regla-calidad]
- Los códigos y sus notas de cobertura viven exclusivamente en `medios_transporte.csv`. Para el enlace con las columnas físicas, consultar [Variable Medio de Transporte](../variables/medio_transporte.md).

[^dp-clasificaciones]: Data Package y Table Schema de `medios_transporte.csv`.
[^regla-calidad]: Documentación empírica del registro atípico `medio = 0` (`UEMAETERA`) en `importaciones/2013.parquet`.
