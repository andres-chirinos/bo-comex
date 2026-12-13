---
type: Dataset
title: Exportaciones de Bolivia (1992–2026)
description: Registro histórico mensual de exportaciones oficiales de mercancías de Bolivia (1992–2026) valoradas en dólares
  estadounidenses FOB.
resource: /datapackage.json#exportaciones
tags:
- exportaciones
- bolivia
- comercio-exterior
- fob
- ine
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
  resource: /datasets/exportaciones.odcs.yaml
  title: Contrato ODCS v3.2.0 de Exportaciones de Bolivia
- id: esquema-tabular
  resource: /datasets/exportaciones.schema.json
  title: Table Schema v2.0 de Exportaciones de Bolivia
- id: reglas-calidad
  resource: /rules/calidad_y_deriva_historica.md
  title: Reglas de Calidad y Deriva Histórica del Comercio Exterior
x-odkn:
  labels:
    pref_label:
      es: Exportaciones de Bolivia
      en: Bolivia Merchandise Exports
    alt_label:
      es:
      - Exportaciones oficiales INE Bolivia
      - Microdatos de exportación FOB Bolivia
      en:
      - Bolivian Official Exports (FOB)
      - INE Bolivia Export Microdata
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
    path: /datasets/exportaciones.odcs.yaml
    sha256: 6b697e607b8b443096391d0bd09abb4455ceee1a0066e6fd7ee60605e641fd1f
    format: parquet
  - standard: tableschema/2.0
    path: /datasets/exportaciones.schema.json
    sha256: e4dcb284ded69faad19bed4679cf8f8ed00b76b6d0b00160c78f37854bebe4d7
    format: parquet
  distributions:
  - path: /exportaciones/1992.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 222785
    sha256: 44b791389953793f3ee1dd71b9ade608b54dc20c01f7c479572ca2809a720b81
    title: Exportaciones de Bolivia 1992 (Parquet)
  - path: /exportaciones/1993.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 240055
    sha256: e4191b176c235a457528e2306bc8ea4ddc344100edfbed134a60abc8ee05ef08
    title: Exportaciones de Bolivia 1993 (Parquet)
  - path: /exportaciones/1994.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 269221
    sha256: 62e65b2806cb7730dfa835ce40810ef5df9fd9beb7ddeb31a2cb7358cf140fa8
    title: Exportaciones de Bolivia 1994 (Parquet)
  - path: /exportaciones/1995.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 298868
    sha256: 16b7aa7d8c1ccf81691eda7e748ac1392c81cd815102005e4883d391e487c30c
    title: Exportaciones de Bolivia 1995 (Parquet)
  - path: /exportaciones/1996.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 332419
    sha256: f33f99aff5f869528a95f758fac55183f58ececf6469de2d7a23e2cfc68dc472
    title: Exportaciones de Bolivia 1996 (Parquet)
  - path: /exportaciones/1997.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 352786
    sha256: 29e4c40ab0b38fee8154dbdbc9c531ddc73a8dcddec7fc8e0c97b9adb45dfafb
    title: Exportaciones de Bolivia 1997 (Parquet)
  - path: /exportaciones/1998.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 370011
    sha256: a4b6a991953225ad5846e9d8293bddd3f6a48f958b92a885eee0721562cb7080
    title: Exportaciones de Bolivia 1998 (Parquet)
  - path: /exportaciones/1999.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 392958
    sha256: 504855a920c894ba89eb2542cf61a4d5a7d36e2c68934f093a6052102f3b7b1b
    title: Exportaciones de Bolivia 1999 (Parquet)
  - path: /exportaciones/2000.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 441455
    sha256: de7fda47e91213f13bf5279b85373a62a92c5138db2eb197248b34628b3cefbc
    title: Exportaciones de Bolivia 2000 (Parquet)
  - path: /exportaciones/2001.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 463725
    sha256: d3a1615cd4fe3a5115c21d51f504c921b242930de305ae922414e0afb74c9cd3
    title: Exportaciones de Bolivia 2001 (Parquet)
  - path: /exportaciones/2002.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 464569
    sha256: 8dec1ca739d4c1ac1a87b16fb5b435d092c910ae1265d31306be9e526a1ae169
    title: Exportaciones de Bolivia 2002 (Parquet)
  - path: /exportaciones/2003.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 505579
    sha256: 470a0f2fd5ad8bf7c904761c7ba21bbd2b46b1fd8feae00400121b42abb57781
    title: Exportaciones de Bolivia 2003 (Parquet)
  - path: /exportaciones/2004.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 566050
    sha256: f812e85594ad16a58a00ffc1e32633b1241de355723b9ee592d713cf554b51fe
    title: Exportaciones de Bolivia 2004 (Parquet)
  - path: /exportaciones/2005.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 634916
    sha256: 45568a2d552b6646c4f9f693436d31c7f66703ac1a751b895455fd987eb801f9
    title: Exportaciones de Bolivia 2005 (Parquet)
  - path: /exportaciones/2006.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 646458
    sha256: ddfcc923e1ce78c66f709906f49741a6a3398536abb81bd6f298dceebdd9ab6e
    title: Exportaciones de Bolivia 2006 (Parquet)
  - path: /exportaciones/2007.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 602577
    sha256: bc53eadc65be2824f57aaa6fbeb77c6a9a391f3720d6fe521641c73c1ab7f00b
    title: Exportaciones de Bolivia 2007 (Parquet)
  - path: /exportaciones/2008.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 607460
    sha256: 26484498870eb52449eb5030bf0eb559e5da66c903d5c316d3f39031dc68c3e6
    title: Exportaciones de Bolivia 2008 (Parquet)
  - path: /exportaciones/2009.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 547021
    sha256: 8f7a45c6b07ea46e380c217c70e153dc287b133a25d496e0c7a11d7b2b6e5d83
    title: Exportaciones de Bolivia 2009 (Parquet)
  - path: /exportaciones/2010.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 611123
    sha256: becd2745880299681fe3907c4e094da8198a79304c43e068a1ca1a77901ae85b
    title: Exportaciones de Bolivia 2010 (Parquet)
  - path: /exportaciones/2011.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 584196
    sha256: 08613c60cef1faa1fbf35a1809f8e1da04c33a014444ada843f307758ff0ca1a
    title: Exportaciones de Bolivia 2011 (Parquet)
  - path: /exportaciones/2012.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 597469
    sha256: 078b991c975480978d6ae1395697dc240200e1c220ff60bd20e1b2550fbd4c93
    title: Exportaciones de Bolivia 2012 (Parquet)
  - path: /exportaciones/2013.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 576888
    sha256: 49c661913626af0bbb9c41b7422b771008988f8d342ea3460dbcc6592fe4287c
    title: Exportaciones de Bolivia 2013 (Parquet)
  - path: /exportaciones/2014.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 578218
    sha256: 8557de01f2ec4af719fc0c7f9a3d7366d278910c148a101d30b2303a2a11b4ee
    title: Exportaciones de Bolivia 2014 (Parquet)
  - path: /exportaciones/2015.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 561920
    sha256: 78300b6a8dd913ac88d9adb345e9525adbae270b3a1f5d40fed78522fcaed927
    title: Exportaciones de Bolivia 2015 (Parquet)
  - path: /exportaciones/2016.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 534935
    sha256: a157f0845c8083a79345b472b7f4d03c52d8f31213d228db4b52a3232a7a26b2
    title: Exportaciones de Bolivia 2016 (Parquet)
  - path: /exportaciones/2017.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 1719768
    sha256: 969728afc7180657c3efff61dd7e68d7f3cd69e43e3f86b5dbca8768f8e3d49a
    title: Exportaciones de Bolivia 2017 (Parquet)
  - path: /exportaciones/2018.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 557571
    sha256: 530eb8d94f253ad4a2f4f22002fd9498957d6ebf3798a5ef543a7acb1cf845aa
    title: Exportaciones de Bolivia 2018 (Parquet)
  - path: /exportaciones/2019.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 530284
    sha256: 6c98e19fb76298603bfa5918e96edb0b3ba9ab5d03ac5b08017ea9e4a62c7b57
    title: Exportaciones de Bolivia 2019 (Parquet)
  - path: /exportaciones/2020.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 276370
    sha256: 9611d0540cc03ee03eb14167a23a8f15594855e7ab2a1752c8b5a0ecfb7bd34a
    title: Exportaciones de Bolivia 2020 (Parquet)
  - path: /exportaciones/2021.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 578557
    sha256: 90ef6b7d998f3e30d4ebf647287eba05802508a32c3aaef88bafa56bcb79230f
    title: Exportaciones de Bolivia 2021 (Parquet)
  - path: /exportaciones/2022.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 543915
    sha256: 93fa5a9fe4818d778b930ba46524a4ad4805851f93b087356acbe369639204b6
    title: Exportaciones de Bolivia 2022 (Parquet)
  - path: /exportaciones/2023.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 509451
    sha256: 9c334d67418a1a6510cd49da2eccb0de0399e48e632cdf4a1a8d0bf5c2bedfc6
    title: Exportaciones de Bolivia 2023 (Parquet)
  - path: /exportaciones/2024.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 534593
    sha256: 3a18ee31b28c7857c894fbd4f0d30675784ba45da174c81244a3ecca173604c5
    title: Exportaciones de Bolivia 2024 (Parquet)
  - path: /exportaciones/2025.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 516563
    sha256: 541c09409c552b1008eaee7cda0750e8141063780a302092bfb6121d9cdb84c3
    title: Exportaciones de Bolivia 2025 (Parquet)
  - path: /exportaciones/2026.parquet
    format: parquet
    media_type: application/vnd.apache.parquet
    byte_size: 175462
    sha256: 69896fb2415bc32cc6f8dbb38fb0a0d868736c82505cf8a0365e07e334b0c8e2
    title: Exportaciones de Bolivia 2026 (Parquet)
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
    ref: wd:Q22881
  - predicate: skos:related
    path: /datasets/importaciones.md
  - predicate: skos:related
    path: /concepts/nandina.md
  - predicate: skos:related
    path: /concepts/clasificaciones_economicas.md
  - predicate: skos:related
    path: /concepts/terminos_y_marco_legal.md
  - predicate: skos:related
    path: /rules/calidad_y_deriva_historica.md
---

# Exportaciones de Bolivia (1992–2026)

## Contexto de Dominio y Valuación

El conjunto de datos de exportaciones registra la salida legal de mercancías nacionales o nacionalizadas desde el territorio aduanero boliviano hacia el resto del mundo, consolidando las Declaraciones Únicas de Exportación (DUE / DEX) compiladas por la Aduana Nacional y publicadas mensualmente por el Instituto Nacional de Estadística (INE).[^ine-comex]

La serie abarca **544,635 registros** distribuidos en 35 particiones anuales (`1992.parquet` a `2026.parquet`), con un volumen acumulado de **$196,646.52 millones USD FOB** (excluyendo la gestión 2020, cuyas métricas están nulas en la fuente). La valuación oficial se expresa en **dólares estadounidenses FOB** (Free On Board), reflejando el valor de la mercancía puesta en frontera o punto de embarque boliviano sin fletes ni seguros internacionales; véase [Términos y Marco Legal](../concepts/terminos_y_marco_legal.md) y [Valor FOB de Exportación](../variables/valor_fob_exportacion.md).

## Contrato Tabular y Dimensiones Semánticas

La estructura física de las 33 columnas, tipos Arrow/Parquet, reglas de calidad y el SLA de actualización mensual (`P1M`) se definen exclusivamente en el contrato [ODCS v3.2.0](exportaciones.odcs.yaml)[^contrato-odcs], el esquema [Table Schema v2.0](exportaciones.schema.json)[^esquema-tabular] y el manifiesto [Data Package v2.0](../datapackage.json).

Las dimensiones analíticas clave se documentan en sus conceptos de variable y clasificación:

- **Producto y clasificaciones económicas:** subpartida de 10 dígitos en [Variable NANDINA](../variables/nandina.md) ([Nomenclatura NANDINA](../concepts/nandina.md)), [Secciones del Sistema Armonizado](../classifications/secciones_sa.md), [Clasificaciones Económicas](../concepts/clasificaciones_economicas.md) (CUCI Rev. 3, GCE Rev. 3, CIIU Rev. 3) y [Sector TNT](../variables/sector_tnt.md) ([Sectores Tradicional y No Tradicional](../classifications/sectores_tnt.md): minería, hidrocarburos y productos no tradicionales como soya, castaña, quinua y manufacturas).
- **Flujo aduanero:** [Flujo de Exportación](../variables/flujo_exportacion.md), armonizado mediante el [Crosswalk de Flujos de Exportación](../crosswalks/flujos_exportacion_canonico.md) y [Reglas de Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md).
- **Geografía y logística:** [Departamento](../variables/departamento.md) ([Clasificación de Departamentos](../classifications/departamentos.md) y [Crosswalk INE–ISO 3166-2](../crosswalks/departamentos_ine_iso3166.md)), [País](../variables/pais.md) y [Medio de Transporte](../variables/medio_transporte.md) ([Clasificación de Medios de Transporte](../classifications/medios_transporte.md)).

## Advertencias Históricas y Calidad

- **Gestión 2020 (deriva de esquema y métricas nulas):** `exportaciones/2020.parquet` (13,811 filas) conserva el nombre pre-normalizado `kilnet` en lugar de `peso_neto_kg`, y presenta valores completamente nulos en `ciiur3`, `desciiu3`, `clact`, `codact2`, `desact2`, `tnt`, `destnt`, `cltnt`, `kilnet` y `valor`. Al leer múltiples gestiones con DuckDB es obligatorio pasar `union_by_name=true` y filtrar `gestion != 2020` en agregaciones monetarias o de peso.[^reglas-calidad]
- **Gestión 2026 preliminar:** `exportaciones/2026.parquet` cubre únicamente enero–marzo de 2026 (3,314 filas) y tiene valores nulos en `cuci3`, `gce3` y `ciiur3`.[^reglas-calidad]
- Para detalles completos de calidad, normalización de códigos y deriva histórica, consultar [Calidad y Deriva Histórica](../rules/calidad_y_deriva_historica.md).

## Inicio Rápido con DuckDB

```sql
-- Exportaciones anuales por sector analítico (usando union_by_name=true para tolerar 2020)
SELECT
    gestion,
    cltnt,
    ROUND(SUM(valor) / 1e6, 2) AS valor_fob_musd,
    ROUND(SUM(peso_neto_kg) / 1e3, 2) AS peso_neto_toneladas
FROM read_parquet('exportaciones/*.parquet', union_by_name=true)
WHERE gestion >= 2021
GROUP BY gestion, cltnt
ORDER BY gestion DESC, valor_fob_musd DESC;
```

Para cálculos oficiales que combinan exportaciones e [Importaciones de Bolivia](importaciones.md), utilizar las computaciones atestadas [Balanza Comercial](../computations/balanza_comercial.md) y [Socios Comerciales](../computations/socios_comerciales.md).

[^ine-comex]: Instituto Nacional de Estadística (INE), Bases de Datos de Comercio Exterior de Bolivia.
[^contrato-odcs]: Contrato ODCS v3.2.0 (`datasets/exportaciones.odcs.yaml`) con especificación de columnas, reglas de calidad y SLA `P1M`.
[^esquema-tabular]: Frictionless Table Schema v2.0 (`datasets/exportaciones.schema.json`).
[^reglas-calidad]: Reglas de calidad y advertencias sobre deriva histórica (`rules/calidad_y_deriva_historica.md`).
