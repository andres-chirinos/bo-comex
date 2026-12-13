-- Balanza Comercial Anual Histórica de Bolivia (1992-2026)
-- Fuente: Elaboración propia con Base de Datos de Comercio Exterior del Instituto Nacional de Estadística (INE).
--
-- Notas metodológicas y de calidad:
--   1. Gestión 2020: exportaciones/2020.parquet tiene las 10 columnas finales (incluyendo `valor`)
--      100% NULL en el archivo fuente. Cuando `total_exportaciones_fob_usd` es NULL, el saldo
--      resulta NULL y `estado_balanza` emite 'SIN_DATO_EXP' (nunca se clasifica erróneamente como 'DEFICIT').
--   2. Cobertura de `flujo`: la agregación de exportaciones incluye todos los flujos declarados
--      (Exportaciones, Reexportaciones y Efectos Personales). Para aislar únicamente exportaciones
--      definitivas de mercancías, filtrar por `flujo` usando crosswalks/flujos_exportacion_canonico.csv.
--   3. Gestión 2026: serie parcial correspondiente al primer trimestre (meses 1 a 3).

WITH exportaciones_anuales AS (
    SELECT
        gestion,
        SUM(valor) AS total_exportaciones_fob_usd
    FROM 'exportaciones/*.parquet'
    GROUP BY gestion
),
importaciones_anuales AS (
    SELECT
        gestion,
        SUM(valor_cif_sus) AS total_importaciones_cif_usd,
        SUM(valor_fob_sus) AS total_importaciones_fob_usd
    FROM 'importaciones/*.parquet'
    GROUP BY gestion
)
SELECT
    COALESCE(e.gestion, i.gestion) AS gestion,
    ROUND(e.total_exportaciones_fob_usd / 1e6, 2) AS exp_fob_millones_usd,
    ROUND(i.total_importaciones_cif_usd / 1e6, 2) AS imp_cif_millones_usd,
    ROUND((e.total_exportaciones_fob_usd - i.total_importaciones_cif_usd) / 1e6, 2) AS saldo_comercial_millones_usd,
    CASE
        WHEN e.total_exportaciones_fob_usd IS NULL THEN 'SIN_DATO_EXP'
        WHEN i.total_importaciones_cif_usd IS NULL THEN 'SIN_DATO_IMP'
        WHEN (e.total_exportaciones_fob_usd - i.total_importaciones_cif_usd) >= 0 THEN 'SUPERAVIT'
        ELSE 'DEFICIT'
    END AS estado_balanza
FROM exportaciones_anuales e
FULL OUTER JOIN importaciones_anuales i ON e.gestion = i.gestion
ORDER BY gestion DESC;
