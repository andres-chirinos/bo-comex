---
type: Variable
title: "Valor FOB de Exportación (`valor`)"
description: "Definición semántica Contract-First del valor oficial de exportación en dólares estadounidenses FOB enlazada al contrato físico de exportaciones y a la balanza comercial."
resource: "/datasets/exportaciones.odcs.yaml#/schema/exportaciones/properties/valor"
tags:
  - variable
  - valor-fob
  - exportaciones
  - moneda
  - "TLP:CLEAR"
status: stable
sources:
  - id: contrato-exportaciones
    resource: "/datasets/exportaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Exportaciones de Bolivia"
  - id: computo-balanza
    resource: "/computations/balanza_comercial.md"
    title: "Cómputo Atestado de Balanza Comercial Histórica"
  - id: regla-calidad
    resource: "/rules/calidad_y_deriva_historica.md"
    title: "Calidad de Datos y Deriva Histórica en bo-comex"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Valor Oficial de Exportación ($us FOB)"
      en: "Official Export Value (USD FOB)"
    alt_label:
      es:
        - "valor FOB"
        - "exportaciones en dólares"
        - "valor oficial de exportación"
      en:
        - "FOB export value"
        - "free on board export USD"
  relations:
    - predicate: skos:related
      path: /computations/balanza_comercial.md
---

# Valor FOB de Exportación (`valor`)

Registra el valor oficial en dólares estadounidenses bajo incoterm **FOB** (*Free On Board*, puesto en frontera o puerto de salida boliviano) en [Exportaciones de Bolivia](../datasets/exportaciones.md). El acumulado verificado en las 34 gestiones pobladas (1992–2019 y 2021–2026 Q1) asciende a **$196.646,52 millones USD**.[^contrato-exportaciones]

El tipo físico (`double`) reside exclusivamente en el contrato ODCS v3.2. Esta variable es el minuendo principal del cómputo [Balanza Comercial Histórica](../computations/balanza_comercial.md).[^computo-balanza]

## Advertencias Metodológicas y de Calidad

1. **Gestión 2020 100% `NULL` (`exportaciones/2020.parquet`):** En las `13.811` filas del archivo fuente de 2020, la columna `valor` tiene tipo Arrow `null` y carece de montos registrados. En consecuencia, `SUM(valor)` para 2020 devuelve `NULL` (no cero) y cualquier indicador derivado debe distinguir explícitamente `SIN_DATO_EXP` en lugar de clasificar el año como déficit. Véase [Calidad de Datos y Deriva Histórica](../rules/calidad_y_deriva_historica.md).[^regla-calidad]
2. **Inclusión de tipos de `flujo`:** La suma sin filtrar sobre `valor` agrega tres categorías de [Flujo de Exportación](flujo_exportacion.md): Exportaciones definitivas (`$193.029,71M`), Reexportaciones (`$3.555,05M`) y Efectos Personales (`$61,76M`). Si su análisis requiere únicamente exportaciones netas sin reexportaciones ni efectos personales, armonice y filtre vía [Crosswalk de Flujos de Exportación](../crosswalks/flujos_exportacion_canonico.md).
3. **Cobertura 2026 y ceros:** La gestión 2026 cubre únicamente el primer trimestre (meses 1–3). Fuera de 2020 no existen montos negativos y solo 1 registro presenta `valor = 0`.

[^contrato-exportaciones]: Contrato físico ODCS v3.2 del dataset de exportaciones (`/datasets/exportaciones.odcs.yaml`).
[^computo-balanza]: Cómputo atestado del saldo comercial histórico de Bolivia.
[^regla-calidad]: Auditoría de nulidad en 2020, cobertura Q1 2026 y deriva histórica de esquemas.
