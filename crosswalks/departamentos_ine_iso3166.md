---
type: Crosswalk
title: "Crosswalk Departamentos INE -> ISO 3166-2:BO"
description: "Tabla independiente de correspondencia entre códigos numéricos departamentales del INE (1–9 y 10 Sin Especificar) y el estándar ISO 3166-2:BO (BO-H a BO-N)."
resource: "/crosswalks/departamentos_ine_iso3166.csv"
status: stable
tags:
  - crosswalk
  - xkos
  - departamentos
  - iso-3166-2
  - "TLP:CLEAR"
sources:
  - id: dp-crosswalk
    resource: "/crosswalks/datapackage.yaml"
    title: "Data Package de Crosswalks de Armonización de Comercio Exterior"
  - id: regla-armonizacion
    resource: "/rules/armonizacion_codigos_ine.md"
    title: "Reglas de Armonización de Códigos INE"
  - id: cls-departamentos
    resource: "/classifications/departamentos.md"
    title: "Departamentos de Bolivia (INE)"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Crosswalk Departamentos INE a ISO 3166-2:BO"
      en: "INE Departments to ISO 3166-2:BO Crosswalk"
    alt_label:
      es:
        - "Correspondencia departamental INE / ISO 3166-2"
      en:
        - "Bolivia department code crosswalk"
  metadata:
    - path: /crosswalks/datapackage.yaml
      sha256: e9bbcba4f4415ba81dc9161fff41c38b00368a0ee5b4d2e643bda0b7c9030a2c
      standard: datapackage/2.0
  contracts:
    - path: /crosswalks/departamentos_ine_iso3166.schema.json
      sha256: 87fdb4bf542cd120a68cb1d76880c5f3a95bbf13babf4a290e398183f727c47d
      standard: tableschema/2.0
  distributions:
    - path: /crosswalks/departamentos_ine_iso3166.csv
      sha256: bd2eca350d72f97808c8f0dab6746ad2873d52f8f13915a3f95b5615a02b6b2d
      media_type: text/csv
      byte_size: 659
  lineage:
    - relation: prov:used
      path: /classifications/departamentos.md
      title: "Departamentos de Bolivia (INE)"
  relations:
    - predicate: dct:spatial
      ref: https://www.wikidata.org/wiki/Q750
    - predicate: skos:related
      path: /rules/armonizacion_codigos_ine.md
    - predicate: skos:related
      path: /variables/departamento.md
---

# Crosswalk Departamentos INE -> ISO 3166-2:BO

Correspondencia direccional (`INE -> ISO 3166-2:BO`) sobre la lista controlada [Departamentos de Bolivia (INE)](../classifications/departamentos.md) válida desde `1992-01-01`.[^dp-crosswalk][^cls-departamentos]

- **Correspondencias `1:1` (`1`–`9` -> `BO-H`..`BO-N`):** Vincula cada uno de los nueve departamentos oficiales de Bolivia con su código ISO 3166-2:BO (`1` -> `BO-H`, `2` -> `BO-L`, `3` -> `BO-C`, `4` -> `BO-O`, `5` -> `BO-P`, `6` -> `BO-T`, `7` -> `BO-S`, `8` -> `BO-B`, `9` -> `BO-N`).
- **Correspondencia `1:0` (`10` -> `NULL`):** Registra explícitamente la ausencia de equivalencia ISO 3166-2:BO para el código `10` (*Sin Especificar* / *Desconocido*), evitando pérdidas silenciosas en cruces geográficos conforme a [Reglas de Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md).[^regla-armonizacion]

[^dp-crosswalk]: Data Package y Table Schema de `departamentos_ine_iso3166.csv`.
[^regla-armonizacion]: Justificación normativa y operativa del mapeo `1:1` / `1:0`.
[^cls-departamentos]: Lista controlada de códigos departamentales INE de origen.
