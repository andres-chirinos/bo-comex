---
type: Rule
title: "Reglas de Armonización de Códigos INE"
description: "Reglas normativas y metodológicas para armonizar códigos departamentales, flujos de exportación, partidas NANDINA de 10 dígitos y códigos numéricos de país en el corpus bo-comex (1992–2026)."
status: stable
tags:
  - rule
  - armonizacion
  - ine
  - "TLP:CLEAR"
sources:
  - id: ds-exportaciones
    resource: "/datasets/exportaciones.md"
    title: "Exportaciones de Bolivia (1992–2026)"
  - id: ds-importaciones
    resource: "/datasets/importaciones.md"
    title: "Importaciones de Bolivia (1992–2026)"
  - id: cw-departamentos
    resource: "/crosswalks/departamentos_ine_iso3166.md"
    title: "Crosswalk Departamentos INE -> ISO 3166-2:BO"
  - id: cw-flujos
    resource: "/crosswalks/flujos_exportacion_canonico.md"
    title: "Crosswalk Flujos de Exportación Canónicos"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Reglas de armonización de códigos INE"
      en: "INE code harmonization rules"
    alt_label:
      es:
        - "Armonización longitudinal bo-comex"
        - "Normalización de catálogos de comercio exterior"
      en:
        - "Bolivia foreign trade code harmonization"
  relations:
    - predicate: skos:related
      path: /crosswalks/departamentos_ine_iso3166.md
    - predicate: skos:related
      path: /crosswalks/flujos_exportacion_canonico.md
    - predicate: skos:related
      path: /variables/nandina.md
    - predicate: skos:related
      path: /variables/pais.md
    - predicate: skos:related
      path: /datasets/exportaciones.md
    - predicate: skos:related
      path: /datasets/importaciones.md
---

# Reglas de Armonización de Códigos INE

Estas cuatro reglas rigen el cruce transversal entre [Exportaciones](../datasets/exportaciones.md)[^ds-exportaciones] e [Importaciones](../datasets/importaciones.md)[^ds-importaciones] y la consistencia longitudinal del corpus histórico 1992–2026.

## 1. Correspondencia de Departamentos INE a ISO 3166-2:BO

Los códigos numéricos departamentales del INE (`exportaciones.depart` e `importaciones.depto`, valores `1` a `10`) se armonizan mediante [Crosswalk Departamentos INE -> ISO 3166-2](../crosswalks/departamentos_ine_iso3166.md):[^cw-departamentos]

- **Mapeo `1:1` (`1`–`9`):** `1` -> `BO-H` (Chuquisaca), `2` -> `BO-L` (La Paz), `3` -> `BO-C` (Cochabamba), `4` -> `BO-O` (Oruro), `5` -> `BO-P` (Potosí), `6` -> `BO-T` (Tarija), `7` -> `BO-S` (Santa Cruz), `8` -> `BO-B` (Beni) y `9` -> `BO-N` (Pando).
- **Mapeo `1:0` (`10` -> `NULL`):** El código residual `10` (`SIN ESPECIFICAR` en exportaciones 1992–2005; `DESCONOCIDO` en importaciones 1992–2017 y `NO ESPECIFI` en importaciones 2018–2022) carece de equivalencia oficial en ISO 3166-2:BO y se modela explícitamente con destino vacío (`cardinality = 1:0`) para evitar descartes silenciosos en cruces geográficos.
- **Clave de cruce obligatoria:** Los cruces territoriales deben realizarse siempre por el código numérico (`depart` / `depto`) y nunca por la descripción textual (`desdep` / `desdepto`), ya que en `exportaciones/2022.parquet` existe un registro con `depart = 7` etiquetado erróneamente como `ORURO`.

## 2. Normalización Canónica de Flujos de Exportación (`N:1`)

La columna `flujo` de `exportaciones/*.parquet` presenta 7 variantes históricas de espaciado, erratas tipográficas y etiquetado que se consolidan en 3 códigos canónicos (`EXP`, `REEXP`, `EFECTOS_PERSONALES`) mediante [Crosswalk Flujos de Exportación](../crosswalks/flujos_exportacion_canonico.md):[^cw-flujos]

- **`EXP` (Exportaciones definitivas):** agrupa `1EXPORTACIONES` (1992–2017; 333,684 registros) y `1 EXPORTACIONES` (2018–2026; 97,598 registros).
- **`REEXP` (Reexportaciones):** agrupa `2REEXPORTACIONES` (1992–2017; 72,093 registros) y `2 REEXPORTACIONES` (2018–2026; 28,436 registros).
- **`EFECTOS_PERSONALES` (Efectos personales):** agrupa `3EFCTOS PERSONALES` (1992–2017; 10,912 registros), `3 EFECTOS PRESONALES` (2019–2026; 1,627 registros con errata tipográfica) y `3 REEXPORTACIONES` (exclusivo de `exportaciones/2018.parquet`; 285 registros). La auditoría empírica de 2018 confirma que el 100% de los 285 registros etiquetados `3 REEXPORTACIONES` corresponden a `tnt = 33` (`destnt = 'EFECTOS PERSONALES'`, `cltnt = '4EFECTOS PERSONALES'`), por lo que pertenecen inequívocamente al código canónico `EFECTOS_PERSONALES`.

## 3. Formato Canónico de 10 Dígitos para `nandina`

En ambos conjuntos de datos la subpartida arancelaria [NANDINA](../variables/nandina.md) se almacena físicamente como entero de 64 bits (`int64`). Como consecuencia, todos los productos pertenecientes a los Capítulos `01` a `09` pierden su cero inicial al almacenarse como enteros menores a `1000000000`:

- **Exportaciones:** `34,484` registros afectados (`nandina` entre `101101000` y `910999000`).
- **Importaciones:** `64,381` registros afectados (`nandina` entre `101101000` y `910999000`).

Todo consumidor que realice extracción de capítulos (2 dígitos), partidas (4 dígitos), subpartidas del Sistema Armonizado (6 dígitos) o cruces de texto DEBE aplicar relleno izquierdo con ceros:

```sql
LPAD(CAST(nandina AS VARCHAR), 10, '0') AS nandina_10d
```

## 4. Cruces Bilaterales por Código Numérico `pais`

Los cruces entre exportaciones e importaciones por socio comercial DEBEN efectuarse estrictamente sobre el código numérico entero `pais` (ver [Variable País](../variables/pais.md) y [Socios Comerciales](../computations/socios_comerciales.md)) y NUNCA mediante igualdad textual entre `exportaciones.despais` e `importaciones.despai`.

El cruce por texto fragmenta socios comerciales relevantes por discrepancias de puntuación, tildes y mojibake histórico:

- **Corea del Sur (`pais = 190`):** `COREA (SUR). REPUBLICA DE` en exportaciones frente a `COREA (SUR), REPUBLICA DE` y `COREA (SUR). REPUBLICA DE` en importaciones.
- **España (`pais = 245`):** `ESPANA` y `ESPAÐA` en exportaciones frente a `ESPAÐA`, `ESPAðA` y `ESPAÑA` en importaciones.
- **Rusia (`pais = 676`):** `RUSIA FEDERACION DE` y `RUSIA, FEDERACIÓN DE` en exportaciones frente a `RUSIA`, `RUSIA, FEDERACIÓN DE`, `RUSIA, FEDERACIaN DE`, `RUSIA, FEDERACION DE` y `RUSIA. FEDERACION DE` en importaciones.

[^ds-exportaciones]: Serie histórica de exportaciones de Bolivia (`exportaciones/1992.parquet` a `exportaciones/2026.parquet`, 544,635 registros).
[^ds-importaciones]: Serie histórica de importaciones de Bolivia (`importaciones/1992.parquet` a `importaciones/2026.parquet`, 9,606,197 registros).
[^cw-departamentos]: Tabla de correspondencia `departamentos_ine_iso3166.csv` con cardinalidades `1:1` y `1:0`.
[^cw-flujos]: Tabla de correspondencia `flujos_exportacion_canonico.csv` con cardinalidad `N:1` para las 7 variantes históricas de `flujo`.
