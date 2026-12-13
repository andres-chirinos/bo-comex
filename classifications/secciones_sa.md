---
type: Classification
title: "Secciones del Sistema Armonizado (SA)"
description: "Lista controlada de las 21 secciones del Sistema Armonizado (1–21) más el código residual INE 23 (Mercaderías no clasificadas) extraídos de exportaciones con etiquetas UTF-8 depuradas."
resource: "/classifications/secciones_sa.csv"
status: stable
tags:
  - clasificador
  - sistema-armonizado
  - nandina
  - exportaciones
  - "TLP:CLEAR"
sources:
  - id: dp-clasificaciones
    resource: "/classifications/datapackage.yaml"
    title: "Data Package de Clasificaciones Oficiales de Comercio Exterior de Bolivia"
  - id: ds-exportaciones
    resource: "/datasets/exportaciones.md"
    title: "Exportaciones de Bolivia (1992–2026)"
  - id: regla-calidad
    resource: "/rules/calidad_y_deriva_historica.md"
    title: "Reglas de Calidad de Datos y Deriva Histórica"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Secciones del Sistema Armonizado (SA)"
      en: "Harmonized System (HS) Sections"
    alt_label:
      es:
        - "Secciones arancelarias SA / NANDINA"
        - "Catálogo secc INE"
      en:
        - "HS tariff sections"
  metadata:
    - path: /classifications/datapackage.yaml
      sha256: deeb4f5940ff8ba2922b977d9686e9d06bb32dca253a23312c3baceae4b61d09
      standard: datapackage/2.0
  contracts:
    - path: /classifications/secciones_sa.schema.json
      sha256: c345183f86369be20de943797ccf8a793e3870b749859e3dd8d9fdd0c2eb6fde
      standard: tableschema/2.0
  distributions:
    - path: /classifications/secciones_sa.csv
      sha256: bd2ea8fa03f5998e3705548a215e98d808e46141f263ca488a364383cd1871ae
      media_type: text/csv
      byte_size: 3866
  relations:
    - predicate: skos:related
      path: /concepts/nandina.md
    - predicate: skos:related
      path: /variables/nandina.md
    - predicate: skos:related
      path: /datasets/exportaciones.md
    - predicate: skos:related
      path: /rules/calidad_y_deriva_historica.md
---

# Secciones del Sistema Armonizado (SA)

Catálogo tabular controlado de los 22 códigos de sección (`code`, `label`, `valid_from`, `valid_to`, `notes`) presentes en la columna `secc` de [Exportaciones](../datasets/exportaciones.md): las 21 secciones estándar del Sistema Armonizado (`1` a `21`) más el código residual del INE `23` (*Mercaderías no clasificadas*).[^dp-clasificaciones][^ds-exportaciones]

- **Depuración UTF-8 y completitud textual:** En los archivos Parquet fuente la columna `dessec` presenta truncamiento a 180 caracteres en las secciones `8`, `12`, `16` y `18`, así como mojibake CP850 en el código `23` (`MERCADER═AS NO CLASIFICADAS`).[^regla-calidad] El archivo `secciones_sa.csv` provee denominaciones completas en UTF-8 limpio.
- Los códigos y etiquetas viven exclusivamente en `secciones_sa.csv` y no se duplican en Markdown. Para la jerarquía completa de 10 dígitos, consultar [Nomenclatura NANDINA](../concepts/nandina.md) y [Variable NANDINA](../variables/nandina.md).

[^dp-clasificaciones]: Data Package y Table Schema de `secciones_sa.csv`.
[^ds-exportaciones]: Distribución empírica de los códigos `secc` observados en `exportaciones/1992.parquet` a `exportaciones/2026.parquet`.
[^regla-calidad]: Documentación de mojibake CP850 en columnas descriptivas históricas.
