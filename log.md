# Bundle Changelog

Este libro de contabilidad cronológico registra la trazabilidad, actualizaciones, saneamientos y linaje del paquete de conocimiento `bo-comex` conforme a OKF v0.3 §9.

## 2026-12-13
- **Migración integral a OKF v0.3 y ODKN v0.4 (`antigravity/odkn-v0.4`):**
  - Actualización del manifiesto raíz `index.md` a `okf_version: "0.3"` con bloque `x-odkn` (`base_uri`, `tlp_ceiling: "TLP:CLEAR"`, `trust_policy: gradual`, `prefixes` y `type_map` para `Classification` y `Crosswalk`).
  - Migración de `README.md` a `type: Reference` (`status: stable`, etiqueta `"TLP:CLEAR"`, fuentes verificadas y remoción de `license:` en frontmatter para eliminar `I203`), actualización de estadísticas exactas y ejemplos DuckDB / `odkn` CLI.
  - Creación del directorio `datasets/` con contratos ODCS v3.2 (`exportaciones.odcs.yaml`, `importaciones.odcs.yaml`), esquemas Frictionless Table Schema v2 (`exportaciones.schema.json`, `importaciones.schema.json`), conceptos de dataset y declaración explícita de las 70 distribuciones Apache Parquet (`exportaciones/1992.parquet`–`2026.parquet` e `importaciones/1992.parquet`–`2026.parquet`) con `byte_size` y sumas `sha256` verificadas.
  - Creación de 4 clasificaciones tabulares en `classifications/` (`departamentos.md`, `medios_transporte.md`, `secciones_sa.md`, `sectores_tnt.md`) y 2 tablas de correspondencia en `crosswalks/` (`departamentos_ine_iso3166.md`, `flujos_exportacion_canonico.md`).
  - Creación de 8 variables semánticas *Contract-First* en `variables/` (`nandina`, `departamento`, `medio_transporte`, `pais`, `valor_fob_exportacion`, `valor_cif_importacion`, `flujo_exportacion`, `sector_tnt`) enlazadas determinísticamente a columnas de `datasets/*.odcs.yaml`.
  - Consolidación de conceptos de dominio en `concepts/` (`terminos_y_marco_legal.md`, `nandina.md`, `clasificaciones_economicas.md`), migración de cómputos atestados a `computations/` (`balanza_comercial.md`, `socios_comerciales.md` con `runtime: duckdb`) y creación de reglas normativas y de calidad en `rules/` (`armonizacion_codigos_ine.md`, `calidad_y_deriva_historica.md`).
  - Incorporación de descriptores L0 de acceso y política en `.odkn/access/` y `.odkn/policy/`, creación de `.gitattributes` para finales de línea LF y archivos binarios Parquet, eliminación de frontmatter YAML en todos los `index.md` de subdirectorio (OKF §8) y corrección de consultas SQL en `queries/` (manejo explícito de la gestión 2020 en `NULL` y unión por código numérico `pais`).

## 2026-11-12
- **Incorporación de Marco Legal, Provenance y Términos de Atribución INE:**
  - Registro formal de la URL fuente original: `http://web2.ine.gob.bo:8081/IneComex/BasesComex.aspx`.
  - Creación del concepto de gobernanza `concepts/terminos_y_marco_legal.md` con los antecedentes del Decreto Ley Nº 14100 (Arts. 8r y 24), CPE (Arts. 8 y 232) y D.S. Nº 23318-A (Art. 5).
  - Documentación del compromiso de uso responsable y la cláusula formal de atribución obligatoria del INE (*“Elaboración propia con Base de Datos de Comercio Exterior del Instituto Nacional de Estadística”*).
  - Actualización de `index.md`, `datapackage.json` y `README.md` con referencias cruzadas al marco normativo y términos institucionales.

- **Ajuste y Conformidad OKF v0.2 / ODKF v0.2:**
  - Creación del contrato de datos Frictionless `datapackage.json` con tipado semántico, sumas de verificación SHA-256 e interoperabilidad ontológica (SKOS, Wikidata, QUDT).
  - Creación del manifiesto raíz `index.md` con metadatos W3C DCAT v3 (`type: dcat:Dataset`), descripción de alcance, advertencias metodológicas y ejemplos ejecutables.
  - Creación del árbol de conceptos en `concepts/` con documentos para `exportaciones`, `importaciones`, `nandina`, `balanza_comercial` y `clasificaciones_economicas`.
  - Creación del directorio analítico `queries/` con scripts SQL parametrizados para DuckDB y DataMesh.
  - Normalización de `README.md` con frontmatter YAML compatible.
  - Configuración de exclusiones en `.gitignore` para cachés de `.datamesh` y motores analíticos locales.

## 2026-11-11
- **Ingesta y Particionamiento Inicial:**
  - Descarga y compilación de microdatos aduaneros desde las bases oficiales del Instituto Nacional de Estadística (INE) y Aduana Nacional de Bolivia.
  - Conversión de series históricas anuales a particiones columnares Apache Parquet (`1992.parquet` a `2026.parquet`) optimizadas con compresión Snappy en `exportaciones/` e `importaciones/`.
