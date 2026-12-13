-- Top 10 Productos de Exportación (Gestión 2025)
-- Fuente: Elaboración propia con Base de Datos de Comercio Exterior del Instituto Nacional de Estadística (INE).
-- Clasificación NANDINA formateada a 10 dígitos (`nandina_10d`) para preservar el cero inicial de Capítulos 01-09.

SELECT
    LPAD(CAST(nandina AS VARCHAR), 10, '0') AS nandina_10d,
    desnan,
    cltnt AS sector_analitico,
    ROUND(SUM(valor) / 1e6, 2) AS total_fob_millones_usd,
    ROUND(SUM(peso_neto_kg) / 1e3, 2) AS volumen_toneladas
FROM 'exportaciones/2025.parquet'
GROUP BY nandina, desnan, cltnt
ORDER BY total_fob_millones_usd DESC
LIMIT 10;
