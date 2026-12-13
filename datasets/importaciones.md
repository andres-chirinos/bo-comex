---
type: Dataset
title: Importaciones de Bolivia (1992–2026)
description: Registro histórico mensual de importaciones oficiales de mercancías de Bolivia (1992–2026) valoradas en dólares
  CIF y FOB con liquidación de gravamen arancelario.
resource: /datapackage.json#importaciones
tags:
- importaciones
- bolivia
- comercio-exterior
- cif
- fob
- aranceles
- ine
- aduana
- "TLP:CLEAR"
status: stable
generated:
  by: antigravity/odkn-v0.4
  at: "2026-12-13T04:30:00Z"
sources:
- id: ine-comex
  resource: http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx
  title: Instituto Nacional de Estadística (INE) — Bases de Datos de Comercio Exterior
  author: org:ine-bolivia
- id: contrato-odcs
  resource: /datasets/importaciones.odcs.yaml
  title: Contrato ODCS v3.2.0 de Importaciones de Bolivia
- id: esquema-tabular
  resource: /datasets/importaciones.schema.json
  title: Table Schema v2.0 de Importaciones de Bolivia
- id: reglas-calidad
  resource: /rules/calidad_y_deriva_historica.md
  title: Reglas de Calidad y Deriva Histórica del Comercio Exterior
x-odkn:
  labels:
    pref_label:
      es: Importaciones de Bolivia
      en: Bolivia Merchandise Imports
    alt_label:
      es:
      - Importaciones oficiales INE Bolivia
      - Microdatos de importación CIF/FOB Bolivia
      en:
      - Bolivian Official Imports (CIF/FOB)
      - INE Bolivia Import Microdata
  coverage:
    temporal:
      start: "1992-01-01"
      end: "2026-03-31"
      accrual_periodicity: P1M
    spatial_bbox:
    - -69.64
    - -22.9
    - -57.45
    - -9.67
  metadata:
  - standard: datapackage/2.0
    path: /datapackage.json
    sha256: a5009dcb2036b2b4190f82731500c0dd4db6198f2ff9244ebb0d40ef250bd871
    publisher:
      name: Instituto Nacional de Estadística (INE)
      ref: https://www.ine.gob.bo/
    license: CC-BY-4.0
  contracts:
  - standard: odcs/3.2.0
    path: /datasets/importaciones.odcs.yaml
    sha256: c1e0caff6452bbc644d8416128f1df78aaa28ca77738dbace90b8d992032b78d
    format: parquet
  - standard: tableschema/2.0
    path: /datasets/importaciones.schema.json
    sha256: d1c8bfea3777f91c96f44cf1319cfdfa082bc452273840fcb496465518cfe90b
    format: parquet
  distributions:
  - path: /importaciones/1992.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2128877
    sha256: 43441790774a65dabad6af01974174ea6260da987bc4bb8619f86055f66097bd
    title: Importaciones de Bolivia 1992 (Parquet)
  - path: /importaciones/1993.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2230544
    sha256: c1a88986bee17bcd144528d30b959374c8c0a6f4a8ca999791a3f25cc8f981bd
    title: Importaciones de Bolivia 1993 (Parquet)
  - path: /importaciones/1994.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2542429
    sha256: b1fc27cba01adb59c2c800775b0fb10148802dbbdcb9b901b2ffca73698040c6
    title: Importaciones de Bolivia 1994 (Parquet)
  - path: /importaciones/1995.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2468923
    sha256: 8fcddb7cb95a1ea2cffbb27575e16900003e2b3abe769d068cad97cdbe5b0cd5
    title: Importaciones de Bolivia 1995 (Parquet)
  - path: /importaciones/1996.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2323852
    sha256: 4d248fa4186968d8afd69deb80662003c5b706abcf89c8e4df9304244e28a679
    title: Importaciones de Bolivia 1996 (Parquet)
  - path: /importaciones/1997.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2515087
    sha256: da95a0d89cbbea03fe46422737d331ccbfcba265fd89a2d42ccba5bb6e4a8fcb
    title: Importaciones de Bolivia 1997 (Parquet)
  - path: /importaciones/1998.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2784031
    sha256: 150704c6a9aa1d25f1108a5769bc5e36e7edb0e96681bd3e552d20706dedee41
    title: Importaciones de Bolivia 1998 (Parquet)
  - path: /importaciones/1999.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2894081
    sha256: 62addcfe2e123bbe3d21042d471cc2990827cfe672f93b0b835d0a4e3769f29a
    title: Importaciones de Bolivia 1999 (Parquet)
  - path: /importaciones/2000.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 4308781
    sha256: a2308a7f9202fc05a1bf856d67c4e69ecc865bbcf8fbb4d62fead4770edc5b3b
    title: Importaciones de Bolivia 2000 (Parquet)
  - path: /importaciones/2001.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 4177513
    sha256: b9abaccedca1a41fe9ccd85d5d6abde244cd6bf459e41204d96f3a037cf31b01
    title: Importaciones de Bolivia 2001 (Parquet)
  - path: /importaciones/2002.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 4333058
    sha256: b3cb7f1b5d8a015052909cd20729e792cd5ac33d368d43aabb802a506044e697
    title: Importaciones de Bolivia 2002 (Parquet)
  - path: /importaciones/2003.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 4577964
    sha256: d2fa9816c8a5f422f9c67ea4aba1847786979a510de3f2ff873d20266489d8b3
    title: Importaciones de Bolivia 2003 (Parquet)
  - path: /importaciones/2004.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 5079450
    sha256: 7ede63e1eb8bf91e83cb0465f40b405ff0e0890d711029c658dfbce3c7af5832
    title: Importaciones de Bolivia 2004 (Parquet)
  - path: /importaciones/2005.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 5627647
    sha256: c99ffb5ce69ee37bc7945e1fd8056a67a4d20297606e031546271a71d3c9f339
    title: Importaciones de Bolivia 2005 (Parquet)
  - path: /importaciones/2006.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 5909948
    sha256: 898e82bd7b7ddcd0d9860e83aeef71a70970bbfeeb8d5e1a0b7ff5e713d508f9
    title: Importaciones de Bolivia 2006 (Parquet)
  - path: /importaciones/2007.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 6598581
    sha256: 9b5ab59472fabefe7eb1c53c60d8f9bb2e7de51a7f1481bd23d357596aaab75e
    title: Importaciones de Bolivia 2007 (Parquet)
  - path: /importaciones/2008.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 7203846
    sha256: 670823aaa8b3bbbe4123b95c55976fc4484ecb7e8ae54574de48b63fab69b486
    title: Importaciones de Bolivia 2008 (Parquet)
  - path: /importaciones/2009.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 7326632
    sha256: 451705dc5d7ca6512b2a6720931bb20a35ecaf26f53147d09e4403b0ee32656f
    title: Importaciones de Bolivia 2009 (Parquet)
  - path: /importaciones/2010.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 8049455
    sha256: 7f492e2ac176e2f2dad28a01c86d47522640c449318822587968f4f6f9787ec3
    title: Importaciones de Bolivia 2010 (Parquet)
  - path: /importaciones/2011.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 9002636
    sha256: 20fbc8288121eef76eab83c1e344d29c391c14c38aafb017ce30253be14316fc
    title: Importaciones de Bolivia 2011 (Parquet)
  - path: /importaciones/2012.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 9679646
    sha256: 8b1908ad6aff7b842fed124c00c2cea784127a3596566b3ce0409dd6c39b723e
    title: Importaciones de Bolivia 2012 (Parquet)
  - path: /importaciones/2013.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 10137553
    sha256: 2af401c93134a56d23e2c354436189dfa99b09130acf575d38fd9639f07958e7
    title: Importaciones de Bolivia 2013 (Parquet)
  - path: /importaciones/2014.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 10645627
    sha256: f8bf6b7a4ab3a338bfc167e6fcb413c053de707dd23b2c550c6888fd661c01bb
    title: Importaciones de Bolivia 2014 (Parquet)
  - path: /importaciones/2015.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 14423124
    sha256: 8191b309f635de81570233ac3a2ee922ad522177d1e07a9e411d5238b95b6361
    title: Importaciones de Bolivia 2015 (Parquet)
  - path: /importaciones/2016.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 11613971
    sha256: c11d370cd34c6431b76866f7ec95d4a653ee7cb978856f13c4ba99e92afb2e26
    title: Importaciones de Bolivia 2016 (Parquet)
  - path: /importaciones/2017.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 11167433
    sha256: 49441cff70a98f2ef8c849e10379b10f5d83dacdf2c849ec342dee9572bfbbe5
    title: Importaciones de Bolivia 2017 (Parquet)
  - path: /importaciones/2018.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 11270774
    sha256: dc5836a13f373ffb90ed4158a0c724483fc0a5b9cf2d6fc26a0ba5fa8135e375
    title: Importaciones de Bolivia 2018 (Parquet)
  - path: /importaciones/2019.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 11924951
    sha256: e7dbf58bcb59735c74735d3c1ade3406efc0369ca9939d1c01fb0c72f786dee3
    title: Importaciones de Bolivia 2019 (Parquet)
  - path: /importaciones/2020.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 9993677
    sha256: b059a3ae7f1b7725eacb4c1e268e0120753cfb413b5de98b538d0b7f414e6f8e
    title: Importaciones de Bolivia 2020 (Parquet)
  - path: /importaciones/2021.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 12970386
    sha256: d1bd3febc4cd737fbb65f50e4e6eac5158dfd1ca7d3b23e052a686238f896228
    title: Importaciones de Bolivia 2021 (Parquet)
  - path: /importaciones/2022.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 11771908
    sha256: eb8aef3a9782f483f33219283a640f48294f0d2b6fe6ab533481d0fb20f098f2
    title: Importaciones de Bolivia 2022 (Parquet)
  - path: /importaciones/2023.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 11812423
    sha256: c386a4990ef252afd3b759c946fd5026243f20601167ad15ca564a8da91cdc06
    title: Importaciones de Bolivia 2023 (Parquet)
  - path: /importaciones/2024.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 10410598
    sha256: 03d8c2219bf93a219dfb223138e22cccafd08c16ddcb016944780e8513b4a7b1
    title: Importaciones de Bolivia 2024 (Parquet)
  - path: /importaciones/2025.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 10148087
    sha256: 7c760407e61ae09bcdfd380e2bddd33bcd3b3c97818f0334439d685359408375
    title: Importaciones de Bolivia 2025 (Parquet)
  - path: /importaciones/2026.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 2980128
    sha256: 98378165967b5c8e6157fa483613adcf8cdb22004c0c6ebd9e8c6717f081812e
    title: Importaciones de Bolivia 2026 (Parquet)
  lineage:
  - relation: prov:wasDerivedFrom
    ref: https://www.ine.gob.bo/
    engine: python
    job: harmonize_ine_comex_parquet
  - relation: prov:wasDerivedFrom
    ref: https://www.aduana.gob.bo/
    engine: python
    job: harmonize_ine_comex_parquet
  relations:
  - predicate: dct:spatial
    ref: wd:Q750
  - predicate: skos:relatedMatch
    ref: wd:Q166548
  - predicate: skos:related
    path: /datasets/exportaciones.md
  - predicate: skos:related
    path: /concepts/nandina.md
  - predicate: skos:related
    path: /concepts/clasificaciones_economicas.md
  - predicate: skos:related
    path: /concepts/terminos_y_marco_legal.md
  - predicate: skos:related
    path: /rules/calidad_y_deriva_historica.md
---

# Importaciones de Bolivia (1992–2026)

## Contexto de Dominio y Valuación

El conjunto de datos de importaciones compila el ingreso definitivo de mercancías provenientes del mercado internacional a territorio aduanero boliviano, tramitadas mediante Declaraciones Únicas de Importación (DUI / DIM) ante la Aduana Nacional y publicadas mensualmente por el Instituto Nacional de Estadística (INE).[^ine-comex]

Constituye una serie de alta granularidad con **9,606,197 registros** en 35 particiones anuales (`1992.parquet` a `2026.parquet`), acumulando **$192,725.80 millones USD CIF** ($178,777.29 millones USD FOB). Incluye simultáneamente valuación en divisas (**valor CIF y FOB en USD**), liquidación aduanera en moneda nacional (**valor CIF en bolivianos**) y el **Gravamen Arancelario (GA)** liquidado por la Aduana Nacional; véase [Términos y Marco Legal](../concepts/terminos_y_marco_legal.md) y [Valor CIF de Importación](../variables/valor_cif_importacion.md).

## Contrato Tabular y Dimensiones Semánticas

La definición física de las 28 columnas, tipos Arrow/Parquet, restricciones de calidad y el SLA de frescura mensual (`P1M`) residen en el contrato [ODCS v3.2.0](importaciones.odcs.yaml)[^contrato-odcs], el esquema [Table Schema v2.0](importaciones.schema.json)[^esquema-tabular] y el manifiesto [Data Package v2.0](../datapackage.json).

Las dimensiones clave se enlazan con sus especificaciones canónicas:

- **Producto y uso económico:** subpartida de 10 dígitos en [Variable NANDINA](../variables/nandina.md) ([Nomenclatura NANDINA](../concepts/nandina.md)) y [Clasificaciones Económicas](../concepts/clasificaciones_economicas.md) — incluyendo CUODE (bienes de consumo, materias primas y productos intermedios, bienes de capital, combustibles y lubricantes), GCE Rev. 3, CIIU Rev. 3 y CUCI Rev. 3.
- **Geografía, aduanas y logística:** aduanas interiores, fronterizas, aeroportuarias y de zonas francas (`aduana`, `desadu`), [Departamento](../variables/departamento.md) ([Clasificación de Departamentos](../classifications/departamentos.md) y [Crosswalk INE–ISO 3166-2](../crosswalks/departamentos_ine_iso3166.md)), [País](../variables/pais.md) y [Medio de Transporte](../variables/medio_transporte.md) ([Clasificación de Medios de Transporte](../classifications/medios_transporte.md)).

## Advertencias Históricas y Calidad

- **Gestión 2026 preliminar:** `importaciones/2026.parquet` contiene 98,728 registros correspondientes únicamente a enero–marzo de 2026.[^reglas-calidad]
- **Gravamen arancelario y descripciones:** `gravamen_aduanero_bs` presenta 4,504 valores nulos y ajustes negativos puntuales (mínimo `-3,960` Bs.) derivados de rectificaciones aduaneras; `desnan` registra 5 valores nulos en la serie histórica. Además, los nombres de columna geográficos y logísticos difieren de [Exportaciones de Bolivia](exportaciones.md) (`depto` vs. `depart`, `medio` vs. `medi`, `despai` vs. `despais`); consultar [Reglas de Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md) y [Calidad y Deriva Histórica](../rules/calidad_y_deriva_historica.md).[^reglas-calidad]

## Inicio Rápido con DuckDB

```sql
-- Principales categorías de importación por CUODE en la última gestión completa (2025)
SELECT
    descuo AS clasificacion_cuode,
    COUNT(*) AS total_despachos,
    ROUND(SUM(valor_cif_sus) / 1e6, 2) AS total_cif_musd,
    ROUND(SUM(valor_fob_sus) / 1e6, 2) AS total_fob_musd,
    ROUND(SUM(gravamen_aduanero_bs) / 1e6, 2) AS gravamen_mbs
FROM 'importaciones/2025.parquet'
GROUP BY descuo
ORDER BY total_cif_musd DESC;
```

Para contrastar flujos con [Exportaciones de Bolivia](exportaciones.md), utilizar las computaciones atestadas [Balanza Comercial](../computations/balanza_comercial.md) y [Socios Comerciales](../computations/socios_comerciales.md).

[^ine-comex]: Instituto Nacional de Estadística (INE), Bases de Datos de Comercio Exterior de Bolivia.
[^contrato-odcs]: Contrato ODCS v3.2.0 (`datasets/importaciones.odcs.yaml`) con especificación de columnas, reglas de calidad y SLA `P1M`.
[^esquema-tabular]: Frictionless Table Schema v2.0 (`datasets/importaciones.schema.json`).
[^reglas-calidad]: Reglas de calidad y advertencias sobre deriva histórica (`rules/calidad_y_deriva_historica.md`).
