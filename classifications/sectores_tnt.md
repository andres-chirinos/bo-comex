---
type: Classification
title: "Sectores Tradicionales y No Tradicionales (TNT)"
description: "Lista controlada de los 26 códigos de productos/sectores tnt observados en exportaciones de Bolivia (1992–2026), mapeados a sus 4 macrosectores canónicos (cltnt)."
resource: "/classifications/sectores_tnt.csv"
status: stable
tags:
  - clasificador
  - tnt
  - exportaciones
  - sectores
  - "TLP:CLEAR"
sources:
  - id: dp-clasificaciones
    resource: "/classifications/datapackage.yaml"
    title: "Data Package de Clasificaciones Oficiales de Comercio Exterior de Bolivia"
  - id: ds-exportaciones
    resource: "/datasets/exportaciones.md"
    title: "Exportaciones de Bolivia (1992–2026)"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Sectores tradicionales y no tradicionales (TNT)"
      en: "Traditional and non-traditional export sectors (TNT)"
    alt_label:
      es:
        - "Clasificación TNT de exportaciones INE"
        - "Macrosectores cltnt de Bolivia"
      en:
        - "Bolivia TNT export sector classification"
  metadata:
    - path: /classifications/datapackage.yaml
      sha256: deeb4f5940ff8ba2922b977d9686e9d06bb32dca253a23312c3baceae4b61d09
      standard: datapackage/2.0
  contracts:
    - path: /classifications/sectores_tnt.schema.json
      sha256: 026ddd3045a418dc3c25191aa6df69d87bcb47600408409789a95823f574cd63
      standard: tableschema/2.0
  distributions:
    - path: /classifications/sectores_tnt.csv
      sha256: 7c5ac57b7aa7ac97b929662937d802ac8fb5c600757bdf6fd288dd140e7edcac
      media_type: text/csv
      byte_size: 2575
  relations:
    - predicate: dct:spatial
      ref: https://www.wikidata.org/wiki/Q750
    - predicate: skos:related
      path: /variables/sector_tnt.md
    - predicate: skos:related
      path: /concepts/clasificaciones_economicas.md
    - predicate: skos:related
      path: /datasets/exportaciones.md
---

# Sectores Tradicionales y No Tradicionales (TNT)

Catálogo tabular controlado de los 26 códigos `tnt` distintos registrados en [Exportaciones](../datasets/exportaciones.md) entre 1992 y 2026 (`code`, `label`, `macro_sector_code`, `macro_sector_label`, `valid_from`, `valid_to`, `notes`).[^dp-clasificaciones][^ds-exportaciones]

- Agrupa cada rubro de exportación en su macrosector canónico derivado de `cltnt`: `1` (*Minerales*), `2` (*Hidrocarburos*), `3` (*No Tradicionales*) y `4` (*Efectos Personales*).
- En `exportaciones/2020.parquet` las columnas `tnt`, `destnt` y `cltnt` son `100% NULL` debido a la deriva de esquema documentada en [Reglas de Calidad de Datos y Deriva Histórica](../rules/calidad_y_deriva_historica.md). Asimismo, el código `34` (*Otros Productos*) presenta 37 registros históricos (2007–2012) etiquetados bajo `1MINERALES` en el Parquet crudo frente a su macrosector canónico `3` (*No Tradicionales*).
- Los códigos y sus macrosectores viven exclusivamente en `sectores_tnt.csv` y no se duplican en Markdown. Para la vinculación con la columna física, consultar [Variable Sector TNT](../variables/sector_tnt.md).

[^dp-clasificaciones]: Data Package y Table Schema de `sectores_tnt.csv`.
[^ds-exportaciones]: Extracción exhaustiva de códigos `tnt`, `destnt` y `cltnt` sobre `exportaciones/1992.parquet` a `exportaciones/2026.parquet`.
