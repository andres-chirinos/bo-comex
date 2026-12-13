---
type: Variable
title: "País Socio Comercial (`pais`)"
description: "Definición semántica Contract-First del código numérico de país socio comercial enlazada al contrato físico de exportaciones y a la regla obligatoria de unión numérica."
resource: "/datasets/exportaciones.odcs.yaml#/schema/exportaciones/properties/pais"
tags:
  - variable
  - pais
  - socios-comerciales
  - comercio-exterior
  - "TLP:CLEAR"
status: stable
sources:
  - id: contrato-exportaciones
    resource: "/datasets/exportaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Exportaciones de Bolivia"
  - id: contrato-importaciones
    resource: "/datasets/importaciones.odcs.yaml"
    title: "Contrato ODCS v3.2 de Importaciones de Bolivia"
  - id: regla-armonizacion
    resource: "/rules/armonizacion_codigos_ine.md"
    title: "Armonización de Códigos INE y Reglas de Unión"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Código Numérico de País Socio Comercial"
      en: "Trading Partner Country Code"
    alt_label:
      es:
        - "código de país INE"
        - "país de destino"
        - "país de origen"
      en:
        - "partner country code"
        - "country identifier"
  relations:
    - predicate: skos:closeMatch
      ref: wd:Q6256
---

# País Socio Comercial (`pais`)

Identifica numéricamente al país de destino en [Exportaciones de Bolivia](../datasets/exportaciones.md) (`210` códigos distintos) y al país de origen en [Importaciones de Bolivia](../datasets/importaciones.md) (`265` códigos distintos).[^contrato-exportaciones][^contrato-importaciones]

El tipo físico (`int64`) reside exclusivamente en los contratos ODCS v3.2 de ambos datasets.

## Regla Obligatoria de Unión Numérica frente a Etiquetas Divergentes

Aunque el código entero `pais` es compartido y consistente entre exportaciones e importaciones, las columnas descriptivas textuales (`despais` en exportaciones y `despai` en importaciones) **no coinciden exactamente** debido a diferencias de puntuación y codificación heredada CP850:

- Código `190`: `'COREA (SUR). REPUBLICA DE'` (exportaciones) frente a `'COREA (SUR), REPUBLICA DE'` (importaciones).
- Código `245`: `'ESPANA'` (exportaciones) frente a `'ESPAÐA'` (importaciones, mojibake CP850).
- Código `676`: `'RUSIA FEDERACION DE'` (exportaciones) frente a `'RUSIA, FEDERACION DE'` (importaciones).

Cualquier consulta bilateral entre ambos flujos **DEBE** unirse por el entero `pais` (nunca por `despais = despai`), tal como prescriben [Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md) y el cómputo [Socios Comerciales Históricos](../computations/socios_comerciales.md).[^regla-armonizacion]

[^contrato-exportaciones]: Contrato físico ODCS v3.2 del dataset de exportaciones (`/datasets/exportaciones.odcs.yaml`).
[^contrato-importaciones]: Contrato físico ODCS v3.2 del dataset de importaciones (`/datasets/importaciones.odcs.yaml`).
[^regla-armonizacion]: Regla normativa de unión por código numérico `pais` y tratamiento de etiquetas divergentes.
