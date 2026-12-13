---
type: Crosswalk
title: "Crosswalk Flujos de Exportación Canónicos"
description: "Tabla independiente de correspondencia N:1 que normaliza las 7 variantes históricas de la columna flujo en exportaciones hacia los 3 códigos canónicos EXP, REEXP y EFECTOS_PERSONALES."
resource: "/crosswalks/flujos_exportacion_canonico.csv"
status: stable
tags:
  - crosswalk
  - xkos
  - flujo
  - exportaciones
  - "TLP:CLEAR"
sources:
  - id: dp-crosswalk
    resource: "/crosswalks/datapackage.yaml"
    title: "Data Package de Crosswalks de Armonización de Comercio Exterior"
  - id: regla-armonizacion
    resource: "/rules/armonizacion_codigos_ine.md"
    title: "Reglas de Armonización de Códigos INE"
  - id: ds-exportaciones
    resource: "/datasets/exportaciones.md"
    title: "Exportaciones de Bolivia (1992–2026)"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Crosswalk de flujos de exportación canónicos"
      en: "Canonical export flows crosswalk"
    alt_label:
      es:
        - "Normalización de columna flujo INE"
      en:
        - "Export flow code normalization crosswalk"
  metadata:
    - path: /crosswalks/datapackage.yaml
      sha256: e9bbcba4f4415ba81dc9161fff41c38b00368a0ee5b4d2e643bda0b7c9030a2c
      standard: datapackage/2.0
  contracts:
    - path: /crosswalks/flujos_exportacion_canonico.schema.json
      sha256: dda5fd5741f52ac5fd7b9b73dedb6eafa5251b8a93cd9e221e81e20de3cba0c6
      standard: tableschema/2.0
  distributions:
    - path: /crosswalks/flujos_exportacion_canonico.csv
      sha256: 0986a2b46ca6c1b514376736c165bea7698ef486fc0f6dee7066f4819e00ca68
      media_type: text/csv
      byte_size: 637
  lineage:
    - relation: prov:used
      path: /datasets/exportaciones.md
      title: "Exportaciones de Bolivia (1992–2026)"
  relations:
    - predicate: skos:related
      path: /rules/armonizacion_codigos_ine.md
    - predicate: skos:related
      path: /variables/flujo_exportacion.md
---

# Crosswalk Flujos de Exportación Canónicos

Correspondencia `N:1` (`flujo` crudo -> código canónico) sobre la columna `flujo` de [Exportaciones](../datasets/exportaciones.md), válida desde `1992-01-01` para cubrir la totalidad de las 7 cadenas distintas observadas en las 35 particiones Parquet.[^dp-crosswalk][^ds-exportaciones]

- **`EXP`:** normaliza `1EXPORTACIONES` y `1 EXPORTACIONES`.
- **`REEXP`:** normaliza `2REEXPORTACIONES` y `2 REEXPORTACIONES`.
- **`EFECTOS_PERSONALES`:** normaliza `3EFCTOS PERSONALES`, `3 EFECTOS PRESONALES` (errata tipográfica 2019–2026) y `3 REEXPORTACIONES` (etiqueta anómala de `exportaciones/2018.parquet` cuya auditoría empírica confirma 100% `tnt = 33` / `EFECTOS PERSONALES`), según [Reglas de Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md).[^regla-armonizacion]

Al modelarse como crosswalk independiente, conserva intactos los archivos Parquet históricos y garantiza agregaciones consistentes por tipo de flujo en [Variable Flujo de Exportación](../variables/flujo_exportacion.md).

[^dp-crosswalk]: Data Package y Table Schema de `flujos_exportacion_canonico.csv`.
[^regla-armonizacion]: Regla metodológica de normalización de las 7 variantes históricas de `flujo`.
[^ds-exportaciones]: Distribución empírica de los valores crudos de `flujo` en `exportaciones/1992.parquet` a `exportaciones/2026.parquet`.
