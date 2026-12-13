---
okf_version: "0.3"
title: "bo-comex: Comercio Exterior de Bolivia (1992–2026)"
description: "Bundle ODKN v0.4 sobre OKF v0.3 de microdatos oficiales de exportaciones e importaciones de Bolivia (1992–2026) con contratos ODCS/Frictionless, clasificaciones, crosswalks, variables Contract-First y cómputos atestados."
license: "CC-BY-4.0"
x-odkn:
  base_uri: https://github.com/andres-chirinos/bo-comex/
  tlp_ceiling: "TLP:CLEAR"
  trust_policy: gradual
  prefixes:
    bocomex: https://github.com/andres-chirinos/bo-comex/
    ine: https://www.ine.gob.bo/
    dct: http://purl.org/dc/terms/
    dcat: http://www.w3.org/ns/dcat#
    skos: http://www.w3.org/2004/02/skos/core#
    prov: http://www.w3.org/ns/prov#
    wd: http://www.wikidata.org/entity/
    eurovoc: http://eurovoc.europa.eu/
  type_map:
    Classification: data
    Crosswalk: data
---

# bo-comex: Comercio Exterior de Bolivia (1992–2026)

Bundle abierto conforme a **OKF v0.3** y **ODKN v0.4** que documenta y articula más de tres décadas de microdatos aduaneros oficiales de **exportaciones** e **importaciones** del Estado Plurinacional de Bolivia (1992–2026, trimestre I), con contratos físicos ODCS v3.2 y Frictionless Table Schema v2, clasificaciones tabulares, tablas de correspondencia (*crosswalks*), variables semánticas *Contract-First*, cómputos SQL atestados y reglas de calidad y armonización.

Consulte la guía ejecutiva y de inicio rápido en [README.md](README.md), la visualización interactiva del grafo en [viz.html](viz.html) y el historial cronológico de cambios en [log.md](log.md).

## Datasets

* [Catálogo de Datasets](datasets/index.md) — Series históricas en Apache Parquet con contratos ODCS v3.2, esquemas Frictionless v2 y distribuciones verificadas con SHA-256.
  * [Exportaciones de Bolivia (1992–2026)](datasets/exportaciones.md) — 544.635 registros en 35 particiones anuales (`exportaciones/1992.parquet`–`2026.parquet`), valoración en $us FOB y clasificación NANDINA/TNT.
  * [Importaciones de Bolivia (1992–2026)](datasets/importaciones.md) — 9.606.197 registros en 35 particiones anuales (`importaciones/1992.parquet`–`2026.parquet`), valoración en $us CIF/FOB, Bs. CIF y gravamen arancelario.

## Clasificaciones y Correspondencias

* [Clasificaciones Controladas](classifications/index.md) — Listas tabulares de referencia extraídas y saneadas del corpus oficial:
  * [Departamentos de Bolivia (INE)](classifications/departamentos.md) — 10 códigos departamentales alineados entre exportaciones (`depart`) e importaciones (`depto`).
  * [Medios de Transporte Aduanero](classifications/medios_transporte.md) — 11 vías logísticas principales (`medi`/`medio`) y documentación del código anómalo `0`.
  * [Secciones del Sistema Armonizado (SA)](classifications/secciones_sa.md) — 22 secciones arancelarias de comercio exterior (`secc`).
  * [Sectores Tradicional y No Tradicional (TNT)](classifications/sectores_tnt.md) — 26 subsectores `tnt` agrupados en 4 macro-sectores `cltnt`.
* [Tablas de Correspondencia (Crosswalks)](crosswalks/index.md) — Mapeos determinísticos validables vía `odkn check-crosswalk`:
  * [Departamentos INE a ISO 3166-2:BO](crosswalks/departamentos_ine_iso3166.md) — Equivalencia entre códigos numéricos INE y códigos estándar ISO 3166-2.
  * [Flujos de Exportación a Categoría Canónica](crosswalks/flujos_exportacion_canonico.md) — Armonización de las 7 variantes históricas textuales de `flujo` en 3 categorías canónicas.

## Variables (Contract-First)

* [Índice de Variables](variables/index.md) — Definiciones semánticas DRY enlazadas determinísticamente a columnas de los contratos `datasets/*.odcs.yaml`:
  * [Partida Arancelaria NANDINA (`nandina`)](variables/nandina.md)
  * [Departamento (`depart` / `depto`)](variables/departamento.md)
  * [Medio de Transporte (`medio` / `medi`)](variables/medio_transporte.md)
  * [País Socio Comercial (`pais`)](variables/pais.md)
  * [Valor FOB de Exportación (`valor`)](variables/valor_fob_exportacion.md)
  * [Valor CIF de Importación (`valor_cif_sus`)](variables/valor_cif_importacion.md)
  * [Flujo de Exportación (`flujo`)](variables/flujo_exportacion.md)
  * [Sector Tradicional / No Tradicional (`tnt`)](variables/sector_tnt.md)

## Conceptos de Dominio y Gobernanza

* [Directorio de Conceptos](concepts/index.md) — Marco normativo, nomenclaturas internacionales y referencias metodológicas:
  * [Términos de Uso y Marco Legal del INE](concepts/terminos_y_marco_legal.md) — D.L. Nº 14100, CPE, D.S. Nº 23318-A y cláusula obligatoria de atribución.
  * [Nomenclatura Arancelaria NANDINA](concepts/nandina.md) — Jerarquía de 10 dígitos de la Comunidad Andina y correspondencia con el Sistema Armonizado.
  * [Clasificaciones Económicas Internacionales](concepts/clasificaciones_economicas.md) — CUCI Rev. 3, GCE Rev. 3, CIIU Rev. 3 y CUODE.

## Cómputos Atestados y Consultas SQL

* [Cómputos Atestados](computations/index.md) — Cálculos analíticos reproducibles bajo OKF §10 sobre DuckDB:
  * [Balanza Comercial Histórica de Bolivia](computations/balanza_comercial.md) — Saldo comercial anual ($us FOB exportaciones menos $us CIF importaciones) con manejo explícito de la gestión 2020 en `NULL`.
  * [Socios Comerciales Históricos de Bolivia](computations/socios_comerciales.md) — Intercambio bilateral agregado uniendo por código numérico `pais`.
* [Catálogo de Consultas SQL](queries/index.md) — Scripts SQL ejecutables en DuckDB para análisis reproductible.

## Reglas Normativas y de Calidad

* [Reglas del Bundle](rules/index.md) — Restricciones de armonización y advertencias metodológicas auditadas sobre las 70 particiones Parquet:
  * [Armonización de Códigos INE y Reglas de Unión](rules/armonizacion_codigos_ine.md) — Relleno de ceros en `nandina`, unión obligatoria por `pais` numérico, saneamiento de `flujo` y etiquetas divergentes.
  * [Calidad de Datos y Deriva Histórica](rules/calidad_y_deriva_historica.md) — Corrupción y columnas 100% `NULL` en `exportaciones/2020.parquet`, cobertura Q1 de 2026, granularidad de 2017 y anomalías de codificación CP850.

## Marco Legal y Cláusula de Atribución Obligatoria (INE)

Los microdatos fuente provienen del portal oficial del **Instituto Nacional de Estadística (INE)** del Estado Plurinacional de Bolivia ([http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx](http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx)), publicados en el marco del **Decreto Ley Nº 14100** (Arts. 8r y 24), la **Constitución Política del Estado** (Arts. 8 y 232) y el **Decreto Supremo Nº 23318-A** (Art. 5).

> Todo estudio, investigación, gráfico, tabla o publicación derivado de estos datos DEBE incluir obligatoriamente la siguiente atribución:
>
> **“Elaboración propia con Base de Datos de Comercio Exterior del Instituto Nacional de Estadística”**

*Deslinde de responsabilidad:* Los cálculos, estimaciones y análisis derivados son de exclusiva responsabilidad de sus autores y no comprometen institucionalmente al INE. Consulte el detalle completo en [Términos de Uso y Marco Legal del INE](concepts/terminos_y_marco_legal.md).
