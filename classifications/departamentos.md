---
type: Classification
title: "Departamentos de Bolivia (INE)"
description: "Lista controlada de los 9 departamentos oficiales de Bolivia más el código residual 10 (Sin Especificar) utilizados por el INE en comercio exterior, con equivalencia ISO 3166-2:BO."
resource: "/classifications/departamentos.csv"
status: stable
tags:
  - clasificador
  - departamentos
  - ine
  - iso-3166-2
  - "TLP:CLEAR"
sources:
  - id: dp-clasificaciones
    resource: "/classifications/datapackage.yaml"
    title: "Data Package de Clasificaciones Oficiales de Comercio Exterior de Bolivia"
  - id: regla-armonizacion
    resource: "/rules/armonizacion_codigos_ine.md"
    title: "Reglas de Armonización de Códigos INE"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Departamentos de Bolivia (INE)"
      en: "Departments of Bolivia (INE)"
    alt_label:
      es:
        - "Catálogo departamental INE"
        - "Códigos departamentales de comercio exterior"
      en:
        - "INE departmental classification"
  metadata:
    - path: /classifications/datapackage.yaml
      sha256: deeb4f5940ff8ba2922b977d9686e9d06bb32dca253a23312c3baceae4b61d09
      standard: datapackage/2.0
  contracts:
    - path: /classifications/departamentos.schema.json
      sha256: 0826a9c9fcf28aa671e2bc317bca13cb5b9c2c36b9b3517e671a45096e0f5630
      standard: tableschema/2.0
  distributions:
    - path: /classifications/departamentos.csv
      sha256: 133b0516bfb8bea03143f9b1a6752e87ec007fbe3cb69c2b90d8eebc4e2fd39f
      media_type: text/csv
      byte_size: 1078
  relations:
    - predicate: dct:spatial
      ref: https://www.wikidata.org/wiki/Q750
    - predicate: skos:related
      path: /crosswalks/departamentos_ine_iso3166.md
    - predicate: skos:related
      path: /variables/departamento.md
    - predicate: skos:related
      path: /rules/armonizacion_codigos_ine.md
---

# Departamentos de Bolivia (INE)

Catálogo tabular controlado de los códigos departamentales empleados por el INE (`code`, `label`, `iso_3166_2`, `valid_from`, `valid_to`, `notes`) en `exportaciones.depart` e `importaciones.depto` desde `1992-01-01`.[^dp-clasificaciones]

- Incluye los 9 departamentos oficiales (`1` Chuquisaca a `9` Pando) con correspondencia `1:1` a ISO 3166-2:BO (`BO-H` a `BO-N`) y el código residual `10` (*Sin Especificar*, sin equivalencia ISO 3166-2).
- Los códigos y metadatos de vigencia viven exclusivamente en `departamentos.csv` y no se duplican en Markdown.
- Para la correspondencia formal `1:1` / `1:0` hacia ISO 3166-2:BO y la regla de cruce por código numérico, consultar [Crosswalk Departamentos INE -> ISO 3166-2](../crosswalks/departamentos_ine_iso3166.md), [Variable Departamento](../variables/departamento.md) y [Reglas de Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md).[^regla-armonizacion]

[^dp-clasificaciones]: Data Package y Table Schema de `departamentos.csv`.
[^regla-armonizacion]: Regla normativa de mapeo departamental INE -> ISO 3166-2:BO y prevención de cruces por texto.
