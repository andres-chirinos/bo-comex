---
type: Variable
title: "Departamento (`depart` / `depto`)"
description: "Definición semántica Contract-First del código numérico de departamento boliviano enlazada al contrato físico de exportaciones y a la clasificación departamental del INE."
resource: "/datasets/exportaciones.odcs.yaml#/schema/exportaciones/properties/depart"
tags:
  - variable
  - departamentos
  - territorio
  - bolivia
  - "TLP:CLEAR"
status: stable
sources:
  - id: contrato-exportaciones
    resource: "/datasets/exportaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Exportaciones de Bolivia"
  - id: contrato-importaciones
    resource: "/datasets/importaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Importaciones de Bolivia"
  - id: clasificacion-departamentos
    resource: "/classifications/departamentos.md"
    title: "Clasificación de Departamentos de Bolivia (INE)"
  - id: crosswalk-iso3166
    resource: "/crosswalks/departamentos_ine_iso3166.md"
    title: "Crosswalk de Departamentos INE a ISO 3166-2:BO"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Código de Departamento de Bolivia"
      en: "Bolivian Department Code"
    alt_label:
      es:
        - "depart"
        - "depto"
        - "departamento de origen"
        - "departamento de destino"
      en:
        - "department code"
        - "subnational region code"
  relations:
    - predicate: dct:conformsTo
      path: /classifications/departamentos.md
    - predicate: skos:exactMatch
      path: /classifications/departamentos.md
---

# Departamento (`depart` / `depto`)

Identifica el departamento boliviano de origen de la mercancía en [Exportaciones de Bolivia](../datasets/exportaciones.md) (`depart`) y el departamento de destino aduanero en [Importaciones de Bolivia](../datasets/importaciones.md) (`depto`).[^contrato-exportaciones][^contrato-importaciones]

El tipo físico reside exclusivamente en los contratos ODCS v3.2. El dominio controlado de los 10 códigos numéricos (`1` Chuquisaca a `9` Pando, más `10` Sin especificar / Desconocido) está definido en [Departamentos de Bolivia (INE)](../classifications/departamentos.md).[^clasificacion-departamentos]

## Alineación entre Datasets y Correspondencia ISO 3166-2:BO

- **Alineación numérica exacta:** Los códigos `1` a `10` coinciden de forma idéntica entre `exportaciones.depart` e `importaciones.depto`, permitiendo uniones territoriales directas por entero.
- **Interoperabilidad internacional:** Para cruces cartográficos o estadísticos internacionales, utilice el mapeo determinístico hacia códigos `BO-*` en [Departamentos INE a ISO 3166-2:BO](../crosswalks/departamentos_ine_iso3166.md).[^crosswalk-iso3166]
- **Anomalía puntual de etiqueta:** Se registró 1 fila histórica anómala en exportaciones con código `depart = 7` etiquetado como `'ORURO'` en `desdep` (en lugar de `'SANTA CRUZ'`), y múltiples etiquetas para el código `10` (`SIN ESPECIFICAR`, `DESCONOCIDO`, `NO ESPECIFI`). Utilice siempre el código numérico y consulte [Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md).

[^contrato-exportaciones]: Contrato físico ODCS v3.2 del dataset de exportaciones (`/datasets/exportaciones.odcs.yaml`).
[^contrato-importaciones]: Contrato físico ODCS v3.2 del dataset de importaciones (`/datasets/importaciones.odcs.yaml`).
[^clasificacion-departamentos]: Clasificación tabular controlada de los 10 códigos departamentales del INE.
[^crosswalk-iso3166]: Tabla de correspondencia determinística entre códigos INE y estándar ISO 3166-2:BO.
