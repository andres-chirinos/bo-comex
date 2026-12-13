---
type: Variable
title: "Flujo de Exportación (`flujo`)"
description: "Definición semántica Contract-First del tipo de flujo aduanero de salida enlazada al contrato físico de exportaciones y al crosswalk de armonización de variantes textuales."
resource: "/datasets/exportaciones.odcs.yaml#/schema/exportaciones/properties/flujo"
tags:
  - variable
  - flujo
  - exportaciones
  - armonizacion
  - "TLP:CLEAR"
status: stable
sources:
  - id: contrato-exportaciones
    resource: "/datasets/exportaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Exportaciones de Bolivia"
  - id: crosswalk-flujos
    resource: "/crosswalks/flujos_exportacion_canonico.md"
    title: "Crosswalk de Flujos de Exportación a Categoría Canónica"
  - id: regla-armonizacion
    resource: "/rules/armonizacion_codigos_ine.md"
    title: "Armonización de Códigos INE y Reglas de Unión"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Tipo de Flujo de Exportación"
      en: "Export Trade Flow Type"
    alt_label:
      es:
        - "flujo aduanero"
        - "régimen de salida"
        - "exportación / reexportación / efectos personales"
      en:
        - "export flow category"
        - "customs exit flow"
  relations:
    - predicate: skos:closeMatch
      path: /crosswalks/flujos_exportacion_canonico.md
---

# Flujo de Exportación (`flujo`)

Distingue el régimen de salida aduanera de cada registro en [Exportaciones de Bolivia](../datasets/exportaciones.md) entre exportaciones definitivas, reexportaciones y efectos personales.[^contrato-exportaciones]

El tipo físico (`string`) reside exclusivamente en el contrato ODCS v3.2.

## Variantes Textuales Históricas y Armonización Canónica

A lo largo de las 35 gestiones (1992–2026), la columna `flujo` acumula **7 cadenas crudas distintas** por cambios de espaciado, erratas tipográficas y un código prefijado atípico en 2018:

- `1EXPORTACIONES` y `1 EXPORTACIONES` → Categoría canónica **Exportaciones** (`431.282` filas; `$193.029,71M` FOB).
- `2REEXPORTACIONES`, `2 REEXPORTACIONES` y `3 REEXPORTACIONES` (solo gestión 2018) → Categoría canónica **Reexportaciones** (`100.814` filas; `$3.555,05M` FOB).
- `3EFCTOS PERSONALES` y `3 EFECTOS PRESONALES` (errata tipográfica histórica) → Categoría canónica **Efectos Personales** (`12.539` filas; `$61,76M` FOB).

No agrupe ni filtre por igualdad literal contra una sola cadena ni únicamente por el primer dígito (falla con `3 REEXPORTACIONES`). Utilice obligatoriamente [Crosswalk de Flujos de Exportación a Categoría Canónica](../crosswalks/flujos_exportacion_canonico.md) y siga [Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md).[^crosswalk-flujos][^regla-armonizacion]

[^contrato-exportaciones]: Contrato físico ODCS v3.2 del dataset de exportaciones (`/datasets/exportaciones.odcs.yaml`).
[^crosswalk-flujos]: Tabla de correspondencia determinística de las 7 cadenas crudas hacia las 3 categorías canónicas.
[^regla-armonizacion]: Regla normativa de armonización de códigos y cadenas históricas del INE.
