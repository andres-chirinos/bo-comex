---
type: Reference
title: "Nomenclatura Arancelaria Común (NANDINA)"
description: "Estructura, metodología y jerarquía de 10 dígitos del clasificador arancelario utilizado en la Comunidad Andina y Bolivia."
status: stable
tags:
  - nandina
  - arancel
  - can
  - sistema-armonizado
  - "TLP:CLEAR"
sources:
  - id: ine-comex-portal
    resource: "http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx"
    title: "Portal de Bases de Datos de Comercio Exterior del INE"
    author: "org:ine-bolivia"
  - id: src-var-nandina
    resource: "/variables/nandina.md"
    title: "Variable NANDINA (10 dígitos)"
  - id: src-regla-armonizacion
    resource: "/rules/armonizacion_codigos_ine.md"
    title: "Regla de Armonización de Códigos INE"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Nomenclatura Arancelaria Común (NANDINA)"
      en: "Common Tariff Nomenclature (NANDINA)"
    alt_label:
      es:
        - "Arancel Aduanero de Bolivia"
        - "Subpartida Arancelaria NANDINA"
      en:
        - "Andean Community Tariff Nomenclature"
        - "Bolivia Harmonized System Classification"
  relations:
    - predicate: skos:related
      path: /datasets/exportaciones.md
    - predicate: skos:related
      path: /datasets/importaciones.md
    - predicate: skos:related
      path: /classifications/secciones_sa.md
    - predicate: skos:related
      path: /variables/nandina.md
---

# Nomenclatura Arancelaria Común de la Comunidad Andina (NANDINA)

## Contexto y Marco Normativo

La **NANDINA** es la nomenclatura arancelaria común adoptada por los Países Miembros de la Comunidad Andina (Bolivia, Colombia, Ecuador y Perú), sustentada jurídicamente en las Decisiones de la Comisión de la CAN. Está basada íntegramente en la versión del **Sistema Armonizado de Designación y Codificación de Mercancías (SA)** elaborado por la Organización Mundial de Aduanas (OMA).[^ine-comex-portal]

En Bolivia, el Ministerio de Economía y Finanzas Públicas y la Aduana Nacional promulgan anualmente el *Arancel Aduanero de Importaciones del Estado Plurinacional de Bolivia*, el cual implementa las subpartidas nacionales a diez (10) dígitos.

## Jerarquía de Codificación

La estructura numérica de cada código de 10 dígitos se descompone jerárquicamente de la siguiente forma:

| Posición de Dígitos | Nivel Jerárquico | Origen Normativo | Ejemplo (`1212991000`: Caña de azúcar) |
| :--- | :--- | :--- | :--- |
| **Dígitos 1-2** | Capítulo | Sistema Armonizado (Internacional) | `12`: Semillas y frutos oleaginosos... |
| **Dígitos 1-4** | Partida Arancelaria | Sistema Armonizado (Internacional) | `1212`: Algarrobas, algas, remolacha azucarera y caña de azúcar... |
| **Dígitos 1-6** | Subpartida del SA | Sistema Armonizado (Internacional) | `121299`: Las demás |
| **Dígitos 1-8** | Subpartida NANDINA | Comunidad Andina (Regional CAN) | `12129910`: Caña de azúcar |
| **Dígitos 1-10** | Apertura Nacional | Bolivia (Aduana Nacional / MEFP) | `1212991000`: Subpartida nacional específica |

Adicionalmente, los 97 capítulos del arancel se agrupan en **21 Secciones** estándar del Sistema Armonizado (más la sección auxiliar `23` de mercaderías no clasificadas en exportaciones), detalladas en [Secciones del Sistema Armonizado](../classifications/secciones_sa.md).

## Almacenamiento `int64` y Preservación del Cero Inicial

En los archivos Parquet de `bo-comex`, la columna `nandina` está tipificada como entero de 64 bits (`int64`). Como consecuencia, todos los productos pertenecientes a los **Capítulos `01` a `09`** (animales vivos, carnes, pescados, lácteos, hortalizas, frutas y frutos comestibles como la castaña/nuez del Brasil `0801220000`, café y especias) pierden el cero inicial y se almacenan con **9 dígitos** (`101101000`–`999999999`):

- **Exportaciones (1992–2026):** `34,484` filas (`6.3%` del total) presentan 9 dígitos.
- **Importaciones (1992–2026):** `64,381` filas (`0.7%` del total) presentan 9 dígitos.

Para reconstruir la representación canónica de 10 caracteres antes de extraer capítulos, partidas o cruzar con tablas externas, debe aplicarse relleno a la izquierda con ceros (`LPAD(CAST(nandina AS VARCHAR), 10, '0')`), según se formaliza en la definición de la variable [NANDINA](../variables/nandina.md)[^src-var-nandina] y en la regla de [Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md)[^src-regla-armonizacion].

## Rol en el Ecosistema OKF / ODKN de bo-comex

La NANDINA actúa como el **eje vertebrador de enlace semántico** entre los conjuntos de exportaciones e importaciones. Permite realizar consultas de correspondencia exacta de productos, evaluar dependencias de insumos importados versus materias primas exportadas y analizar cadenas de valor.

## Relación con otros Conceptos

- [Exportaciones](../datasets/exportaciones.md): Clasificación a nivel de 10 dígitos de bienes exportados (`6,440` códigos distintos).
- [Importaciones](../datasets/importaciones.md): Clasificación y cálculo arancelario de bienes importados (`11,063` códigos distintos).
- [Variable NANDINA](../variables/nandina.md): Contrato de campo, rango y formato canónico `nandina_10d`.
- [Secciones del Sistema Armonizado](../classifications/secciones_sa.md): Agrupación superior de capítulos arancelarios.
- [Clasificaciones Económicas](clasificaciones_economicas.md): Equivalencias hacia CUCI, GCE, CIIU y CUODE.

[^ine-comex-portal]: Portal de Bases de Datos de Comercio Exterior del INE.
[^src-var-nandina]: Definición de la variable `nandina` y normalización a 10 dígitos.
[^src-regla-armonizacion]: Regla de armonización de identificadores y relleno de ceros iniciales en `bo-comex`.
