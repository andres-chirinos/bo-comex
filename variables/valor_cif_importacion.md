---
type: Variable
title: "Valor CIF de Importación (`valor_cif_sus`)"
description: "Definición semántica Contract-First del valor aduanero de importación en dólares estadounidenses CIF enlazada al contrato físico de importaciones y a la balanza comercial."
resource: "/datasets/importaciones.odcs.yaml#/schema/importaciones/properties/valor_cif_sus"
tags:
  - variable
  - valor-cif
  - importaciones
  - moneda
  - "TLP:CLEAR"
status: stable
sources:
  - id: contrato-importaciones
    resource: "/datasets/importaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Importaciones de Bolivia"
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
      es: "Valor Aduanero de Importación ($us CIF)"
      en: "Customs Import Value (USD CIF)"
    alt_label:
      es:
        - "valor CIF en dólares"
        - "importaciones CIF USD"
        - "valor CIF frontera"
      en:
        - "CIF import value"
        - "cost insurance freight USD"
  relations:
    - predicate: skos:related
      path: /computations/balanza_comercial.md
---

# Valor CIF de Importación (`valor_cif_sus`)

Registra el valor aduanero de las mercancías internadas en dólares estadounidenses bajo incoterm **CIF** (*Cost, Insurance and Freight*, puesto en aduana de frontera o destino nacional) en [Importaciones de Bolivia](../datasets/importaciones.md). El acumulado verificado en las 35 gestiones completas (1992–2026 Q1, sin años faltantes) alcanza **$192.725,80 millones USD**.[^contrato-importaciones]

El tipo físico (`int64`, dólares enteros) reside exclusivamente en el contrato ODCS v3.2. Esta variable constituye el sustraendo principal del cómputo [Balanza Comercial Histórica](../computations/balanza_comercial.md).[^computo-balanza]

## Comparación con Valoración FOB y Moneda Nacional (BOB)

- **CIF USD (`valor_cif_sus`) frente a FOB USD (`valor_fob_sus`):** El valor CIF incluye costo de mercancía, flete internacional y seguro hasta frontera boliviana (`$192.725,80M` acumulados), mientras que `valor_fob_sus` refleja únicamente el valor en puerto de embarque de origen (`$178.777,29M` acumulados; diferencia logística aproximada de `$13.948,51M`).
- **Equivalente en Bolivianos (`valor_cif_bs`):** El dataset registra paralelamente el monto CIF liquidado en moneda nacional (`Bs. 1.331.742,21` millones acumulados, tipo `double`), utilizado como base imponible para el cálculo del gravamen arancelario (`gravamen_aduanero_bs`).
- **Calidad de serie:** Presenta cero deriva de esquema entre 1992 y 2026, cero valores negativos y `5.395` registros con `valor_cif_sus = 0`. La gestión 2026 cubre únicamente el primer trimestre (meses 1–3); véase [Calidad de Datos y Deriva Histórica](../rules/calidad_y_deriva_historica.md).[^regla-calidad]

[^contrato-importaciones]: Contrato físico ODCS v3.2 del dataset de importaciones (`/datasets/importaciones.odcs.yaml`).
[^computo-balanza]: Cómputo atestado del saldo comercial histórico de Bolivia.
[^regla-calidad]: Auditoría de calidad y cobertura temporal sobre las 35 particiones de importaciones.
