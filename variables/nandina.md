---
type: Variable
title: "Partida Arancelaria NANDINA (`nandina`)"
description: "Definición semántica Contract-First del código arancelario NANDINA de 10 dígitos enlazada al contrato físico de exportaciones y a la nomenclatura de la Comunidad Andina."
resource: "/datasets/exportaciones.odcs.yaml#/schema/exportaciones/properties/nandina"
tags:
  - variable
  - nandina
  - arancel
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
  - id: concepto-nandina
    resource: "/concepts/nandina.md"
    title: "Nomenclatura Arancelaria NANDINA"
  - id: clasificacion-secciones
    resource: "/classifications/secciones_sa.md"
    title: "Clasificación de Secciones del Sistema Armonizado (SA)"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Partida Arancelaria NANDINA"
      en: "NANDINA Tariff Subheading Code"
    alt_label:
      es:
        - "código NANDINA"
        - "subpartida arancelaria"
        - "posición arancelaria"
      en:
        - "HS 10-digit code"
        - "Andean tariff code"
  relations:
    - predicate: dct:conformsTo
      path: /concepts/nandina.md
    - predicate: skos:related
      path: /classifications/secciones_sa.md
---

# Partida Arancelaria NANDINA (`nandina`)

Identifica la subpartida arancelaria de mercancía en [Exportaciones de Bolivia](../datasets/exportaciones.md) (`6.440` códigos distintos) e [Importaciones de Bolivia](../datasets/importaciones.md) (`11.063` códigos distintos), con rango numérico `101101000`–`9999000000`.[^contrato-exportaciones][^contrato-importaciones]

El tipo físico, la nulabilidad y las restricciones de almacenamiento residen exclusivamente en los contratos ODCS v3.2. La jerarquía arancelaria (sección, capítulo, partida y subpartida de 10 dígitos) se describe en [Nomenclatura Arancelaria NANDINA](../concepts/nandina.md) y su agrupación superior en [Secciones del Sistema Armonizado](../classifications/secciones_sa.md).[^concepto-nandina][^clasificacion-secciones]

## Advertencia de Almacenamiento `int64` y Ceros Iniciales

En todas las particiones Apache Parquet de ambos datasets, `nandina` se almacena como entero de 64 bits (`int64`), lo que suprime el cero inicial en todos los productos pertenecientes a los Capítulos `01` a `09` del Sistema Armonizado (`34.484` filas o `6,3%` en exportaciones; `64.381` filas o `0,7%` en importaciones aparecen con 9 dígitos).

Antes de extraer prefijos de capítulo (`SUBSTR(..., 1, 2)`), partida (`SUBSTR(..., 1, 4)`) o cruzar con nomenclaturas externas de 10 dígitos, normalice obligatoriamente con relleno a la izquierda:

```sql
LPAD(CAST(nandina AS VARCHAR), 10, '0')
```

Consulte la regla normativa completa en [Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md).

[^contrato-exportaciones]: Contrato físico ODCS v3.2 del dataset de exportaciones (`/datasets/exportaciones.odcs.yaml`).
[^contrato-importaciones]: Contrato físico ODCS v3.2 del dataset de importaciones (`/datasets/importaciones.odcs.yaml`).
[^concepto-nandina]: Referencia metodológica de la Nomenclatura Arancelaria Común de la Comunidad Andina.
[^clasificacion-secciones]: Tabla controlada de las 22 secciones del Sistema Armonizado presentes en exportaciones.
