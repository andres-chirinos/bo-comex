# Variables

Definiciones semánticas selectivas bajo el patrón **Contract-First DRY** de ODKN v0.4: cada variable enlaza determinísticamente a su columna física en `datasets/*.odcs.yaml` mediante `resource:` y documenta exclusivamente semántica de dominio, alineaciones entre datasets y advertencias de calidad sin duplicar tipos físicos.

* [Partida Arancelaria NANDINA (`nandina`)](nandina.md) — Subpartida arancelaria de 10 dígitos almacenada como `int64` (requiere relleno `LPAD(..., 10, '0')`).
* [Departamento (`depart` / `depto`)](departamento.md) — 10 códigos departamentales INE alineados entre exportaciones e importaciones y mapeados a ISO 3166-2:BO.
* [Medio de Transporte (`medio` / `medi`)](medio_transporte.md) — 11 vías logísticas aduaneras y documentación del código anómalo `0` (`UEMAETERA`).
* [País Socio Comercial (`pais`)](pais.md) — Código numérico compartido de país y regla obligatoria de unión frente a etiquetas divergentes (`despais`/`despai`).
* [Valor FOB de Exportación (`valor`)](valor_fob_exportacion.md) — Valoración oficial en $us FOB, advertencia de `exportaciones/2020.parquet` 100% `NULL` e inclusión de `flujo`.
* [Valor CIF de Importación (`valor_cif_sus`)](valor_cif_importacion.md) — Valoración aduanera en $us CIF contrastada con `valor_fob_sus` y `valor_cif_bs`.
* [Flujo de Exportación (`flujo`)](flujo_exportacion.md) — Armonización de las 7 variantes históricas textuales (incluyendo `3 EFECTOS PRESONALES` y `3 REEXPORTACIONES`).
* [Sector Tradicional / No Tradicional (`tnt`)](sector_tnt.md) — 26 códigos sectoriales `tnt` agrupados en 4 macro-sectores `cltnt` y advertencia de nulidad en 2020.

## Schema Index

| Resource | Column | Type | Local Variable | Relation |
| :--- | :--- | :--- | :--- | :--- |
| `departamentos` | `code` | `string` | — | — |
| `departamentos` | `iso_3166_2` | `string` | — | — |
| `departamentos` | `label` | `string` | — | — |
| `departamentos` | `notes` | `string` | — | — |
| `departamentos` | `valid_from` | `date` | — | — |
| `departamentos` | `valid_to` | `date` | — | — |
| `departamentos_ine_iso3166` | `cardinality` | `string` | — | — |
| `departamentos_ine_iso3166` | `rule_ref` | `string` | — | — |
| `departamentos_ine_iso3166` | `source_code` | `string` | — | — |
| `departamentos_ine_iso3166` | `target_code` | `string` | — | — |
| `departamentos_ine_iso3166` | `valid_from` | `date` | — | — |
| `departamentos_ine_iso3166` | `valid_to` | `date` | — | — |
| `departamentos_ine_iso3166` | `weight` | `number` | — | — |
| `exportaciones` | `area` | `integer` | — | — |
| `exportaciones` | `cap` | `integer` | — | — |
| `exportaciones` | `ciiur3` | `string` | — | — |
| `exportaciones` | `clact` | `string` | — | — |
| `exportaciones` | `cltnt` | `string` | — | — |
| `exportaciones` | `codact2` | `string` | — | — |
| `exportaciones` | `cuci3` | `string` | — | — |
| `exportaciones` | `depart` | `integer` | [departamento.md](departamento.md) | `dct:conformsTo` -> `/classifications/departamentos.md`; `skos:exactMatch` -> `/classifications/departamentos.md` |
| `exportaciones` | `desact2` | `string` | — | — |
| `exportaciones` | `desarea` | `string` | — | — |
| `exportaciones` | `descap` | `string` | — | — |
| `exportaciones` | `desciiu3` | `string` | — | — |
| `exportaciones` | `descuci3` | `string` | — | — |
| `exportaciones` | `desdep` | `string` | — | — |
| `exportaciones` | `desgce3` | `string` | — | — |
| `exportaciones` | `desmedi` | `string` | — | — |
| `exportaciones` | `desnan` | `string` | — | — |
| `exportaciones` | `despais` | `string` | — | — |
| `exportaciones` | `dessec` | `string` | — | — |
| `exportaciones` | `destnt` | `string` | — | — |
| `exportaciones` | `desvia` | `string` | — | — |
| `exportaciones` | `flujo` | `string` | [flujo_exportacion.md](flujo_exportacion.md) | `skos:closeMatch` -> `/crosswalks/flujos_exportacion_canonico.md` |
| `exportaciones` | `gce3` | `string` | — | — |
| `exportaciones` | `gestion` | `integer` | — | — |
| `exportaciones` | `medi` | `integer` | — | — |
| `exportaciones` | `mes` | `integer` | — | — |
| `exportaciones` | `nandina` | `integer` | [nandina.md](nandina.md) | `dct:conformsTo` -> `/concepts/nandina.md` |
| `exportaciones` | `pais` | `integer` | [pais.md](pais.md) | `skos:closeMatch` -> `wd:Q6256` |
| `exportaciones` | `peso_neto_kg` | `number` | — | — |
| `exportaciones` | `secc` | `integer` | — | — |
| `exportaciones` | `tnt` | `integer` | [sector_tnt.md](sector_tnt.md) | `dct:conformsTo` -> `/classifications/sectores_tnt.md`; `skos:exactMatch` -> `/classifications/sectores_tnt.md` |
| `exportaciones` | `valor` | `number` | [valor_fob_exportacion.md](valor_fob_exportacion.md) | — |
| `exportaciones` | `viasal` | `integer` | — | — |
| `flujos_exportacion_canonico` | `cardinality` | `string` | — | — |
| `flujos_exportacion_canonico` | `rule_ref` | `string` | — | — |
| `flujos_exportacion_canonico` | `source_code` | `string` | — | — |
| `flujos_exportacion_canonico` | `target_code` | `string` | — | — |
| `flujos_exportacion_canonico` | `valid_from` | `date` | — | — |
| `flujos_exportacion_canonico` | `valid_to` | `date` | — | — |
| `flujos_exportacion_canonico` | `weight` | `number` | — | — |
| `importaciones` | `aduana` | `integer` | — | — |
| `importaciones` | `ciiur3` | `string` | — | — |
| `importaciones` | `cucir3` | `string` | — | — |
| `importaciones` | `cuode` | `string` | — | — |
| `importaciones` | `depto` | `integer` | — | — |
| `importaciones` | `desadu` | `string` | — | — |
| `importaciones` | `desciiu` | `string` | — | — |
| `importaciones` | `descuci` | `string` | — | — |
| `importaciones` | `descuo` | `string` | — | — |
| `importaciones` | `desdepto` | `string` | — | — |
| `importaciones` | `desgce` | `string` | — | — |
| `importaciones` | `desmed` | `string` | — | — |
| `importaciones` | `desnan` | `string` | — | — |
| `importaciones` | `despai` | `string` | — | — |
| `importaciones` | `desvia` | `string` | — | — |
| `importaciones` | `deszon` | `string` | — | — |
| `importaciones` | `gcer3` | `string` | — | — |
| `importaciones` | `gestion` | `integer` | — | — |
| `importaciones` | `gravamen_aduanero_bs` | `integer` | — | — |
| `importaciones` | `medio` | `integer` | [medio_transporte.md](medio_transporte.md) | `dct:conformsTo` -> `/classifications/medios_transporte.md`; `skos:closeMatch` -> `/classifications/medios_transporte.md` |
| `importaciones` | `mes` | `integer` | — | — |
| `importaciones` | `nandina` | `integer` | — | — |
| `importaciones` | `pais` | `integer` | — | — |
| `importaciones` | `peso_bruto_kg` | `integer` | — | — |
| `importaciones` | `valor_cif_bs` | `number` | — | — |
| `importaciones` | `valor_cif_sus` | `integer` | [valor_cif_importacion.md](valor_cif_importacion.md) | — |
| `importaciones` | `valor_fob_sus` | `integer` | — | — |
| `importaciones` | `via` | `integer` | — | — |
| `medios_transporte` | `code` | `string` | — | — |
| `medios_transporte` | `label` | `string` | — | — |
| `medios_transporte` | `notes` | `string` | — | — |
| `medios_transporte` | `valid_from` | `date` | — | — |
| `medios_transporte` | `valid_to` | `date` | — | — |
| `secciones_sa` | `code` | `string` | — | — |
| `secciones_sa` | `label` | `string` | — | — |
| `secciones_sa` | `notes` | `string` | — | — |
| `secciones_sa` | `valid_from` | `date` | — | — |
| `secciones_sa` | `valid_to` | `date` | — | — |
| `sectores_tnt` | `code` | `string` | — | — |
| `sectores_tnt` | `label` | `string` | — | — |
| `sectores_tnt` | `macro_sector_code` | `string` | — | — |
| `sectores_tnt` | `macro_sector_label` | `string` | — | — |
| `sectores_tnt` | `notes` | `string` | — | — |
| `sectores_tnt` | `valid_from` | `date` | — | — |
| `sectores_tnt` | `valid_to` | `date` | — | — |
