---
type: Attested Computation
title: "Socios Comerciales Bilaterales de Bolivia (2020–2025)"
description: "Cómputo atestado de los principales 25 socios comerciales bilaterales de Bolivia integrando exportaciones FOB e importaciones CIF mediante código numérico INE de país."
runtime: "duckdb"
computation: "/queries/socios_comerciales_historicos.sql"
status: stable
tags:
  - socios-comerciales
  - computation
  - comercio-bilateral
  - duckdb
  - "TLP:CLEAR"
sources:
  - id: src-exportaciones
    resource: "/datasets/exportaciones.md"
    title: "Exportaciones de Bolivia (1992–2026)"
  - id: src-importaciones
    resource: "/datasets/importaciones.md"
    title: "Importaciones de Bolivia (1992–2026)"
  - id: src-sql-socios
    resource: "/queries/socios_comerciales_historicos.sql"
    title: "Consulta SQL: Socios Comerciales Históricos"
  - id: src-regla-armonizacion
    resource: "/rules/armonizacion_codigos_ine.md"
    title: "Regla de Armonización de Códigos INE"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Socios Comerciales Bilaterales de Bolivia"
      en: "Bolivia Bilateral Trading Partners"
    alt_label:
      es:
        - "Comercio Bilateral por País"
        - "Principales Destinos y Orígenes Comerciales"
      en:
        - "Bilateral Trade by Partner Country"
        - "Top Export Destinations and Import Origins"
  lineage:
    - relation: prov:used
      path: /datasets/exportaciones.md
      engine: "sql"
      job: "socios_comerciales_historicos"
    - relation: prov:used
      path: /datasets/importaciones.md
      engine: "sql"
      job: "socios_comerciales_historicos"
  relations:
    - predicate: skos:related
      path: /variables/pais.md
    - predicate: skos:related
      path: /rules/armonizacion_codigos_ine.md
---

# Socios Comerciales Bilaterales de Bolivia (2020–2025)

## Contexto y Objetivo Analítico

Este cómputo cuantifica el intercambio bilateral acumulado de mercancías entre Bolivia y sus principales 25 socios comerciales en la ventana `2020–2025`, integrando el valor de destino FOB de [Exportaciones](../datasets/exportaciones.md)[^src-exportaciones] con el valor de origen CIF de [Importaciones](../datasets/importaciones.md)[^src-importaciones] y calculando el saldo bilateral neto por país.

## Metodología de Armonización por Código Numérico

La lógica determinística reside en [socios_comerciales_historicos.sql](../queries/socios_comerciales_historicos.sql)[^src-sql-socios] para el motor `duckdb`:

1. **Clave de unión numérica (`pais`):** Las series de exportaciones e importaciones se unen mediante `FULL OUTER JOIN` sobre el identificador numérico INE `pais` —y nunca sobre etiquetas textuales (`despais = despai`)—, conforme a la [Regla de Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md)[^src-regla-armonizacion] y la definición de la variable [País](../variables/pais.md). Esto elimina la fragmentación histórica de socios cuyas descripciones difieren en puntuación o codificación entre archivos:
   - **Corea del Sur (`190`):** `'COREA (SUR). REPUBLICA DE'` vs `'COREA (SUR), REPUBLICA DE'` — ahora consolidado (`2,335.97` M USD exp / `366.62` M USD imp).
   - **España (`245`):** `'ESPANA'` vs `'ESPAÐA'`/`'ESPAðA'`/`'ESPAÑA'` — ahora consolidado (`599.66` M USD exp / `712.67` M USD imp).
   - **Rusia (`676`):** `'RUSIA FEDERACION DE'` vs `'RUSIA, FEDERACION DE'` — ahora consolidado (`66.73` M USD exp / `613.29` M USD imp).
2. **Etiqueta canónica de socio:** Se selecciona la denominación más reciente de `despais` (`arg_max(despais, gestion)`) con respaldo en `arg_max(despai, gestion)` cuando el socio solo registra importaciones.
3. **Ordenamiento:** Los resultados se ordenan de mayor a menor volumen bilateral total (`exportaciones_fob_millones + importaciones_cif_millones`), exponiendo los 25 principales socios.

*(En este paquete sin firma criptográfica de ejecutor, los campos `executor` y `attester` se omiten intencionalmente; `validate.py --strict` emite únicamente el aviso informativo `I205`.)*

## Advertencia de Cobertura en Gestión 2020

Debido a que `exportaciones/2020.parquet` tiene la columna `valor` **100% `NULL`** (véase [Calidad y Deriva Histórica](../rules/calidad_y_deriva_historica.md)), el acumulado de la ventana `2020–2025` combina **5 gestiones pobladas de exportaciones (2021–2025)** frente a **6 gestiones pobladas de importaciones (2020–2025)**. Por ello, los saldos bilaterales acumulados del sexenio reflejan un sesgo conservador a la baja en exportaciones equivalente al año 2020 omitido en fuente.

## Ejemplos de Resultados Verificados (2020–2025)

| Código INE (`pais`) | Socio Comercial | Exportaciones FOB (M USD) | Importaciones CIF (M USD) | Saldo Bilateral (M USD) |
| :---: | :--- | :---: | :---: | :---: |
| `215` | CHINA | 5,832.43 | 13,240.48 | -7,408.05 |
| `105` | BRASIL | 7,694.87 | 9,593.10 | -1,898.23 |
| `63` | ARGENTINA | 4,498.58 | 6,120.81 | -1,622.23 |
| `361` | INDIA | 6,922.36 | 1,235.90 | +5,686.46 |
| `190` | COREA (SUR). REPUBLICA DE | 2,335.97 | 366.62 | +1,969.35 |
| `245` | ESPANA | 599.66 | 712.67 | -113.01 |
| `676` | RUSIA FEDERACION DE | 66.73 | 613.29 | -546.56 |

## Relación con otros Conceptos

- [Variable País](../variables/pais.md): Especificación del identificador numérico INE `pais` y variantes textuales.
- [Regla de Armonización de Códigos INE](../rules/armonizacion_codigos_ine.md): Normas obligatorias de cruce numérico y saneamiento de etiquetas.
- [Balanza Comercial Anual de Bolivia](balanza_comercial.md): Cómputo agregado macroeconómico por gestión.
- [Exportaciones](../datasets/exportaciones.md) e [Importaciones](../datasets/importaciones.md): Conjuntos de datos fuente.

[^src-exportaciones]: Dataset de Exportaciones de Bolivia (`exportaciones/*.parquet`).
[^src-importaciones]: Dataset de Importaciones de Bolivia (`importaciones/*.parquet`).
[^src-sql-socios]: Consulta SQL reproducible `queries/socios_comerciales_historicos.sql`.
[^src-regla-armonizacion]: Regla de armonización de códigos y claves de unión en `bo-comex`.
