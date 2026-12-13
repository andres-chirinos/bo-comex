---
type: Reference
title: "bo-comex: Comercio Exterior de Bolivia (1992–2026)"
description: "Bundle ODKN v0.4 sobre OKF v0.3 de microdatos oficiales de exportaciones e importaciones de Bolivia (1992–2026) a nivel de partida arancelaria NANDINA."
tags:
  - comercio-exterior
  - bolivia
  - exportaciones
  - importaciones
  - ine
  - aduana
  - nandina
  - odkn
  - "TLP:CLEAR"
status: stable
sources:
  - id: ine-comex-portal
    resource: "http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx"
    title: "Portal de Bases de Datos de Comercio Exterior del Instituto Nacional de Estadística"
    author: "org:ine-bolivia"
  - id: marco-legal
    resource: "/concepts/terminos_y_marco_legal.md"
    title: "Términos de Uso y Marco Legal del INE"
  - id: calidad-datos
    resource: "/rules/calidad_y_deriva_historica.md"
    title: "Calidad de Datos y Deriva Histórica en bo-comex"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
---

# bo-comex: Comercio Exterior de Bolivia (1992–2026)

[![OKF v0.3](https://img.shields.io/badge/OKF-v0.3-00C853?style=flat-square)](index.md)
[![ODKN v0.4](https://img.shields.io/badge/ODKN-v0.4-0070F3?style=flat-square)](https://github.com/andres-chirinos/odkn)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-lightgrey.svg?style=flat-square)](https://creativecommons.org/licenses/by/4.0/)

Repositorio de microdatos y paquete de conocimiento abierto (**OKF v0.3 / ODKN v0.4**) del comercio exterior de Bolivia, cubriendo 35 gestiones (1992 a 2026, primer trimestre) de transacciones aduaneras oficiales de **Exportaciones** e **Importaciones** a nivel mensual y de partida arancelaria NANDINA de 10 dígitos.[^ine-comex-portal]

Consulte el manifiesto raíz y mapa completo del grafo de conocimiento en [index.md](index.md), la visualización interactiva en [viz.html](viz.html) y el registro cronológico de cambios en [log.md](log.md).

---

## Fuente Oficial y Cláusula de Atribución Obligatoria

Los microdatos originales proceden del portal oficial del **Instituto Nacional de Estadística (INE)** del Estado Plurinacional de Bolivia:[^ine-comex-portal]

- **Descarga Oficial:** [http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx](http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx)
- **Marco Legal:** Decreto Ley Nº 14100 (Arts. 8r y 24), Constitución Política del Estado (Arts. 8 y 232) y Decreto Supremo Nº 23318-A (Art. 5).[^marco-legal]

> ### Cláusula de Cita Requerida por el INE
> Todo cuadro, gráfico, modelo o investigación que utilice esta base de datos debe citar obligatoriamente:
>
> > **“Elaboración propia con Base de Datos de Comercio Exterior del Instituto Nacional de Estadística”**
>
> *Deslinde:* Los procesos y cálculos realizados son de exclusiva responsabilidad del autor y no comprometen al INE. Consulte el detalle completo en [concepts/terminos_y_marco_legal.md](concepts/terminos_y_marco_legal.md).[^marco-legal]

---

## Estructura del Repositorio

El repositorio implementa la especificación **Open Knowledge Format (OKF v0.3)** y el perfil **Open Data Knowledge Network (ODKN v0.4)**:

```text
bo-comex/
  ├── .gitattributes                 # Fin de línea LF y marcado binario para Parquet
  ├── .odkn/                         # Descriptores de acceso L0 y política TLP:CLEAR
  │   ├── access/                    # *.access.json (tabular-descriptor con límites)
  │   └── policy/                    # *.policy.json (authoritative: false, guardrails LLM)
  ├── datapackage.json               # Contrato Frictionless raíz del bundle
  ├── index.md                       # Manifiesto raíz OKF v0.3 / ODKN v0.4
  ├── log.md                         # Registro cronológico inmutable (OKF §9)
  ├── README.md                      # Documentación ejecutiva y quickstart
  ├── viz.html                       # Visualización interactiva del grafo de conocimiento
  ├── datasets/                      # Datasets y contratos físicos (ODCS v3.2 + Table Schema v2)
  │   ├── index.md
  │   ├── exportaciones.md
  │   ├── exportaciones.odcs.yaml
  │   ├── exportaciones.schema.json
  │   ├── importaciones.md
  │   ├── importaciones.odcs.yaml
  │   └── importaciones.schema.json
  ├── classifications/               # Clasificaciones tabulares controladas (CSV + MD)
  │   ├── index.md
  │   ├── departamentos.md
  │   ├── medios_transporte.md
  │   ├── secciones_sa.md
  │   └── sectores_tnt.md
  ├── crosswalks/                    # Tablas de correspondencia determinísticas (CSV + MD)
  │   ├── index.md
  │   ├── departamentos_ine_iso3166.md
  │   └── flujos_exportacion_canonico.md
  ├── variables/                     # 8 variables semánticas Contract-First DRY
  │   ├── index.md
  │   ├── nandina.md
  │   ├── departamento.md
  │   ├── medio_transporte.md
  │   ├── pais.md
  │   ├── valor_fob_exportacion.md
  │   ├── valor_cif_importacion.md
  │   ├── flujo_exportacion.md
  │   └── sector_tnt.md
  ├── concepts/                      # Conceptos de dominio y gobernanza
  │   ├── index.md
  │   ├── terminos_y_marco_legal.md
  │   ├── nandina.md
  │   └── clasificaciones_economicas.md
  ├── computations/                  # Cómputos atestados (OKF §10)
  │   ├── index.md
  │   ├── balanza_comercial.md
  │   └── socios_comerciales.md
  ├── rules/                         # Reglas de armonización y auditoría de calidad
  │   ├── index.md
  │   ├── armonizacion_codigos_ine.md
  │   └── calidad_y_deriva_historica.md
  ├── queries/                       # Consultas analíticas SQL para DuckDB
  │   ├── index.md
  │   ├── balanza_comercial_historica.sql
  │   ├── top_10_exportaciones_recientes.sql
  │   ├── socios_comerciales_historicos.sql
  │   └── importaciones_por_medio_transporte.sql
  ├── exportaciones/                 # 35 particiones Parquet anuales (1992.parquet–2026.parquet)
  └── importaciones/                 # 35 particiones Parquet anuales (1992.parquet–2026.parquet)
```

---

## Volumen y Resumen Estadístico

Cifras verificadas directamente sobre las 70 particiones Apache Parquet del repositorio:[^calidad-datos]

| Flujo | Registros | Cobertura Temporal | Valuación Principal Acumulada | Particiones y Tamaño |
| :--- | :--- | :--- | :--- | :--- |
| **Exportaciones** | **544.635** filas | 1992–2026 (Q1: meses 1–3; **2020 en `NULL`**) | **$us FOB:** $196.646,52 millones (34 gestiones pobladas; incluye reexportaciones y efectos personales) | 35 archivos Parquet (17,95 MB / 17,11 MiB) |
| **Importaciones** | **9.606.197** filas | 1992–2026 (Q1: meses 1–3; serie completa) | **$us CIF:** $192.725,80 millones ($178.777,29 millones FOB; Bs. 1.331.742,21 millones CIF) | 35 archivos Parquet (253,03 MB / 241,31 MiB) |

### Advertencias Metodológicas Críticas

- **Gestión 2020 en Exportaciones (`exportaciones/2020.parquet`):** Las 10 columnas finales (`ciiur3`, `desciiu3`, `clact`, `codact2`, `desact2`, `tnt`, `destnt`, `cltnt`, `kilnet` en lugar de `peso_neto_kg`, y `valor`) son de tipo Arrow `null` y contienen **100% `NULL`** en sus 13.811 registros. En consecuencia, las exportaciones de 2020 no son cero sino faltantes en el archivo fuente, y cualquier lectura multi-anual que proyecte `peso_neto_kg` debe usar `union_by_name=true`.[^calidad-datos]
- **Gestión 2026 (Provisional Q1):** Tanto exportaciones como importaciones cubren únicamente el primer trimestre (**meses 1 a 3**). Adicionalmente, en `exportaciones/2026.parquet` los códigos `cuci3`, `gce3` y `ciiur3` son `NULL` aunque sus descripciones sí están pobladas.[^calidad-datos]
- **Uniones y Códigos:** Para unir exportaciones e importaciones por país socio utilice siempre el código numérico `pais` (las etiquetas `despais` y `despai` divergen por puntuación y codificación CP850); para partidas arancelarias aplique `LPAD(CAST(nandina AS VARCHAR), 10, '0')`. Véase [rules/armonizacion_codigos_ine.md](rules/armonizacion_codigos_ine.md) y [rules/calidad_y_deriva_historica.md](rules/calidad_y_deriva_historica.md).

---

## Quickstart

### 1. Consulta Analítica con Python y DuckDB (Manejo Seguro de 2020 `NULL`)

```python
import duckdb

con = duckdb.connect()

# Balanza comercial anual 2020-2026 (2026 corresponde a Q1: meses 1-3)
query = """
WITH exp AS (
    SELECT gestion, SUM(valor) AS exp_usd
    FROM read_parquet('exportaciones/*.parquet', union_by_name=true)
    WHERE gestion BETWEEN 2020 AND 2026
    GROUP BY gestion
),
imp AS (
    SELECT gestion, SUM(valor_cif_sus) AS imp_usd
    FROM read_parquet('importaciones/*.parquet')
    WHERE gestion BETWEEN 2020 AND 2026
    GROUP BY gestion
)
SELECT
    i.gestion,
    ROUND(COALESCE(e.exp_usd, 0) / 1e6, 2) AS exportaciones_fob_m_usd_coalesced,
    ROUND(e.exp_usd / 1e6, 2) AS exportaciones_fob_m_usd,
    ROUND(i.imp_usd / 1e6, 2) AS importaciones_cif_m_usd,
    ROUND((e.exp_usd - i.imp_usd) / 1e6, 2) AS saldo_m_usd,
    CASE
        WHEN e.exp_usd IS NULL THEN 'SIN_DATO_EXP'
        WHEN e.exp_usd >= i.imp_usd THEN 'SUPERAVIT'
        ELSE 'DEFICIT'
    END AS estado
FROM imp i
LEFT JOIN exp e ON i.gestion = e.gestion
ORDER BY i.gestion DESC;
"""

con.sql(query).show()
```

### 2. Validación y Consumo con `odkn` CLI

```bash
# Validar conformidad ODKN v0.4, contratos ODCS/Frictionless, crosswalks y variables
odkn validate --strict --check-crosswalk .

# Servir el bundle por MCP para agentes de IA y consumidores semánticos
odkn mcp serve --bundle .
```

---

## Fuentes y Licencia

- **Instituto Nacional de Estadística (INE) del Estado Plurinacional de Bolivia:** Bases de datos oficiales de comercio exterior. [http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx](http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx)
- **Aduana Nacional de Bolivia:** Administración tributaria aduanera. [https://www.aduana.gob.bo](https://www.aduana.gob.bo)

Licencia del bundle: [Creative Commons Atribución 4.0 Internacional (CC-BY-4.0)](https://creativecommons.org/licenses/by/4.0/), declarada normativamente en [index.md](index.md) y sujeta a la cláusula obligatoria de atribución del INE descrita en [concepts/terminos_y_marco_legal.md](concepts/terminos_y_marco_legal.md).

[^ine-comex-portal]: Portal oficial de descarga de microdatos de comercio exterior del Instituto Nacional de Estadística (INE).
[^marco-legal]: Marco legal (D.L. Nº 14100, CPE, D.S. Nº 23318-A) y cláusula obligatoria de atribución del INE.
[^calidad-datos]: Auditoría exhaustiva de las 70 particiones Parquet (esquemas, nulidad en 2020, cobertura Q1 2026 y granularidad de 2017).
