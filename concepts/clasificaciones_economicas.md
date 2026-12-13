---
type: Reference
title: "Clasificaciones Económicas Internacionales"
description: "Mapeo, descripción y advertencias de calidad de los clasificadores económicos CUCI, GCE, CIIU y CUODE integrados en los microdatos de bo-comex."
status: stable
tags:
  - cuci
  - gce
  - ciiu
  - cuode
  - clasificaciones
  - "TLP:CLEAR"
sources:
  - id: ine-comex-portal
    resource: "http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx"
    title: "Portal de Bases de Datos de Comercio Exterior del INE"
    author: "org:ine-bolivia"
  - id: src-calidad-deriva
    resource: "/rules/calidad_y_deriva_historica.md"
    title: "Regla de Calidad y Deriva Histórica"
generated:
  by: "antigravity/odkn-v0.4"
  at: "2026-12-13T04:30:00Z"
x-odkn:
  labels:
    pref_label:
      es: "Clasificaciones Económicas Internacionales"
      en: "International Economic Classifications"
    alt_label:
      es:
        - "CUCI Rev. 3"
        - "GCE Rev. 3"
        - "CIIU Rev. 3"
        - "CUODE"
      en:
        - "SITC Rev. 3"
        - "BEC Rev. 3"
        - "ISIC Rev. 3"
        - "CUODE"
  relations:
    - predicate: skos:related
      path: /datasets/exportaciones.md
    - predicate: skos:related
      path: /datasets/importaciones.md
    - predicate: skos:related
      path: /classifications/sectores_tnt.md
    - predicate: skos:related
      path: /rules/calidad_y_deriva_historica.md
---

# Clasificaciones Económicas Internacionales en bo-comex

## Contexto y Propósito

Para permitir análisis económicos estructurados sin depender exclusivamente de los 10 dígitos de la [NANDINA](nandina.md), las bases de datos de exportaciones e importaciones del INE[^ine-comex-portal] integran clasificaciones macroeconómicas estandarizadas por la Organización de las Naciones Unidas (ONU) y organismos regionales.

## Clasificadores Incorporados

### 1. Clasificación Uniforme para el Comercio Internacional (CUCI Rev. 3 / SITC)

- **Campos:** `cuci3`, `descuci3` (en [Exportaciones](../datasets/exportaciones.md)); `cucir3`, `descuci` (en [Importaciones](../datasets/importaciones.md)).
- **Propósito:** Clasificación estadística de mercancías por etapas de elaboración y clases de productos para comparabilidad histórica internacional.
- **Secciones Principales:** Alimentos y animales vivos (0), Bebidas y tabaco (1), Materiales crudos no comestibles (2), Combustibles y lubricantes (3), Aceites y grasas (4), Productos químicos (5), Artículos manufacturados (6), Maquinaria y equipo de transporte (7), Artículos manufacturados diversos (8), Mercancías no clasificadas (9).

### 2. Clasificación por Grandes Categorías Económicas (GCE Rev. 3 / BEC)

- **Campos:** `gce3`, `desgce3` (en exportaciones); `gcer3`, `desgce` (en importaciones).
- **Propósito:** Vincula las estadísticas de comercio exterior con el Sistema de Cuentas Nacionales (SCN), agrupando los bienes según su uso final principal.
- **Categorías:** Alimentos y bebidas, Suministros industriales, Combustibles y lubricantes, Bienes de capital (excepto equipo de transporte), Equipo de transporte y sus piezas, Bienes de consumo no especificados en otra parte (además de `'XXX'` para efectos personales).

### 3. Clasificación Industrial Internacional Uniforme (CIIU Rev. 3 / ISIC)

- **Campos:** `ciiur3`, `desciiu3` (en exportaciones); `ciiur3`, `desciiu` (en importaciones).
- **Propósito:** Asocia el producto con la rama de actividad económica de origen o producción (Agricultura, Silvicultura, Pesca, Explotación de Minas y Canteras, Industrias Manufactureras, etc.).

### 4. Clasificación según Uso o Destino Económico (CUODE)

- **Campos:** `cuode`, `descuo` (específico de importaciones).
- **Propósito:** Utilizado por analistas y bancos centrales para estudiar la composición de la demanda interna agregada (Bienes de Consumo no duradero/duradero, Materias Primas para la agricultura e industria, Bienes de Capital para la agricultura, industria y transporte).

## Advertencias de Calidad y Deriva Histórica

La auditoría integral de los 70 archivos Parquet (1992–2026) detectó anomalías documentadas en [Calidad y Deriva Histórica](../rules/calidad_y_deriva_historica.md)[^src-calidad-deriva] que deben considerarse al agrupar por estos clasificadores:

1. **Códigos `NULL` en `exportaciones/2026.parquet`:** En las `3,314` filas del primer trimestre de 2026, las tres columnas de código (`cuci3`, `gce3` y `ciiur3`) son **100% `NULL`**, aunque sus columnas de descripción (`descuci3`, `desgce3`, `desciiu3`) sí se encuentran pobladas. Cualquier agregación por código que incluya 2026 agrupará dichas filas en `NULL` salvo que se utilice la descripción o un mapeo desde `nandina`.
2. **Columnas finales `NULL` en `exportaciones/2020.parquet`:** En la gestión 2020 (`13,811` filas), todas las columnas a partir de `ciiur3` (incluyendo `ciiur3`, `desciiu3`, actividad económica, sector TNT, peso y `valor`) son 100% `NULL`.
3. **Ceros iniciales variables en `cuode` (importaciones):** En gestiones antiguas de `importaciones`, tres códigos omiten el relleno con ceros a la izquierda (`'2'` vs `'002'`, `'3'` vs `'003'`, `'10'` vs `'010'`). Se recomienda normalizar los códigos numéricos `cuode` a 3 caracteres antes de comparar series plurianuales.
4. **Variaciones menores de código y truncamiento:** En `exportaciones`, `gce3` contiene 2 códigos truncados de una sola fila (`'42'`, `'53'`); en `importaciones`, las descripciones `desciiu` de gestiones más antiguas se truncan a 88 caracteres.

## Relación con otros Conceptos

- [Exportaciones](../datasets/exportaciones.md): Cruce de bienes exportados con CUCI, GCE, CIIU y sectores tradicionales/no tradicionales.
- [Importaciones](../datasets/importaciones.md): Cruce de bienes importados con CUCI, GCE, CIIU y CUODE.
- [Sectores Tradicionales y No Tradicionales (TNT)](../classifications/sectores_tnt.md): Clasificación sectorial complementaria específica de exportaciones bolivianas.
- [Nomenclatura NANDINA](nandina.md): Nivel arancelario base a 10 dígitos.
- [Balanza Comercial](../computations/balanza_comercial.md): Indicador macroeconómico agregado resultante.
- [Calidad y Deriva Histórica](../rules/calidad_y_deriva_historica.md): Inventario completo de hallazgos de calidad en los microdatos.

[^ine-comex-portal]: Portal de Bases de Datos de Comercio Exterior del INE.
[^src-calidad-deriva]: Regla de calidad y deriva histórica de `bo-comex`.
