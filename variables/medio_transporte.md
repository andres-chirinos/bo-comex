---
type: Variable
title: "Medio de Transporte (`medio` / `medi`)"
description: "Definición semántica Contract-First del código de medio de transporte aduanero enlazada al contrato físico de importaciones y a la clasificación de vías logísticas."
resource: "/datasets/importaciones.odcs.yaml#/schema/importaciones/properties/medio"
tags:
  - variable
  - transporte
  - logistica
  - comercio-exterior
  - "TLP:CLEAR"
status: stable
sources:
  - id: contrato-importaciones
    resource: "/datasets/importaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Importaciones de Bolivia"
  - id: contrato-exportaciones
    resource: "/datasets/exportaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Exportaciones de Bolivia"
  - id: clasificacion-medios
    resource: "/classifications/medios_transporte.md"
    title: "Clasificación de Medios de Transporte Aduanero"
  - id: regla-armonizacion
    resource: "/rules/armonizacion_codigos_ine.md"
    title: "Armonización de Códigos INE y Reglas de Unión"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Medio de Transporte Aduanero"
      en: "Customs Mode of Transport"
    alt_label:
      es:
        - "medio"
        - "medi"
        - "vía de transporte"
        - "modalidad logística"
      en:
        - "transport mode"
        - "freight mode"
  relations:
    - predicate: dct:conformsTo
      path: /classifications/medios_transporte.md
    - predicate: skos:closeMatch
      path: /classifications/medios_transporte.md
---

# Medio de Transporte (`medio` / `medi`)

Identifica la modalidad física o intermodal de transporte utilizada para el ingreso de mercancías en [Importaciones de Bolivia](../datasets/importaciones.md) (`medio`) y su contraparte en [Exportaciones de Bolivia](../datasets/exportaciones.md) (`medi`).[^contrato-importaciones][^contrato-exportaciones]

El tipo físico reside exclusivamente en los contratos ODCS v3.2. El catálogo canonizado de códigos `1` a `11` (Ferroviario-Marítimo, Carretero-Marítimo, Fluvial, Lacustre, Aérea, Postal, Courrier, Ferroviaria, Carretera, Ductos y Otra-Intermodal/Otros) se documenta en [Medios de Transporte Aduanero](../classifications/medios_transporte.md).[^clasificacion-medios]

## Alineación entre Datasets y Anomalías Detectadas

- **Equivalencia semántica `medio` ↔ `medi`:** Los códigos `1` a `11` son semánticamente equivalentes entre `importaciones.medio` y `exportaciones.medi`, aunque sus columnas descriptivas (`desmed` y `desmedi`) difieren en redacción entre gestiones.
- **Código anómalo `0` (`UEMAETERA`):** En `importaciones/` existe 1 registro histórico con código `medio = 0` y etiqueta corrupta `'UEMAETERA'`, fuera del catálogo oficial `1`–`11`.
- **Intercambios históricos de etiquetas:** En gestiones pasadas se observaron variaciones o cruces textuales en las etiquetas de los códigos `5`, `8`, `9` y `11`. Agrupe y cruce siempre por el código numérico canónico conforme a [Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md).[^regla-armonizacion]

[^contrato-importaciones]: Contrato físico ODCS v3.2 del dataset de importaciones (`/datasets/importaciones.odcs.yaml`).
[^contrato-exportaciones]: Contrato físico ODCS v3.2 del dataset de exportaciones (`/datasets/exportaciones.odcs.yaml`).
[^clasificacion-medios]: Clasificación tabular controlada de los medios de transporte aduanero.
[^regla-armonizacion]: Regla normativa de armonización de códigos y prevención de uniones por texto.
