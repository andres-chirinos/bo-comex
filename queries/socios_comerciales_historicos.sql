-- Principales Socios Comerciales Bilaterales de Bolivia (2020 - 2025)
-- Fuente: Elaboración propia con Base de Datos de Comercio Exterior del Instituto Nacional de Estadística (INE).
--
-- Notas metodológicas y de calidad:
--   1. Unión por código numérico `pais`: se cruza `exportaciones` e `importaciones` mediante la clave
--      numérica INE `pais` y NO por texto (`despais = despai`), evitando la fragmentación de socios con
--      variantes tipográficas o mojibake entre archivos (p. ej. Corea del Sur `190`, España `245`, Rusia `676`).
--   2. Etiqueta canónica: se selecciona la denominación más reciente de `despais` (exportaciones) y,
--      en ausencia de exportaciones, la más reciente de `despai` (importaciones).
--   3. Gestión 2020: exportaciones/2020.parquet tiene `valor` 100% NULL; por lo tanto, el acumulado
--      de exportaciones refleja 5 gestiones pobladas (2021-2025) frente a 6 gestiones de importaciones (2020-2025).

WITH top_destinos AS (
    SELECT
        pais AS codigo_pais,
        arg_max(despais, gestion) AS etiqueta_pais,
        ROUND(SUM(valor) / 1e6, 2) AS exp_millones_usd
    FROM 'exportaciones/*.parquet'
    WHERE gestion >= 2020 AND gestion <= 2025
    GROUP BY pais
),
top_origenes AS (
    SELECT
        pais AS codigo_pais,
        arg_max(despai, gestion) AS etiqueta_pais,
        ROUND(SUM(valor_cif_sus) / 1e6, 2) AS imp_cif_millones_usd
    FROM 'importaciones/*.parquet'
    WHERE gestion >= 2020 AND gestion <= 2025
    GROUP BY pais
)
SELECT
    COALESCE(d.codigo_pais, o.codigo_pais) AS codigo_pais,
    COALESCE(d.etiqueta_pais, o.etiqueta_pais) AS socio_comercial,
    COALESCE(d.exp_millones_usd, 0) AS exportaciones_fob_millones,
    COALESCE(o.imp_cif_millones_usd, 0) AS importaciones_cif_millones,
    ROUND(COALESCE(d.exp_millones_usd, 0) - COALESCE(o.imp_cif_millones_usd, 0), 2) AS saldo_bilateral_millones
FROM top_destinos d
FULL OUTER JOIN top_origenes o ON d.codigo_pais = o.codigo_pais
ORDER BY (COALESCE(d.exp_millones_usd, 0) + COALESCE(o.imp_cif_millones_usd, 0)) DESC
LIMIT 25;
