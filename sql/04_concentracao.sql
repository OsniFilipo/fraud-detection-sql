-- Poucas fraudes grandes concentram o prejuízo?
-- Do a few large frauds account for most of the loss?
WITH ordenadas AS (
    SELECT
        valor,
        NTILE(10) OVER (ORDER BY valor DESC) AS decimo
    FROM transacoes
    WHERE fraude = 1
),
por_decimo AS (
    SELECT decimo, COUNT(*) AS fraudes, MIN(valor) AS menor_valor, SUM(valor) AS prejuizo
    FROM ordenadas
    GROUP BY decimo
)
SELECT
    decimo,
    fraudes,
    menor_valor,
    ROUND(prejuizo, 2) AS prejuizo,
    ROUND(100.0 * SUM(prejuizo) OVER (ORDER BY decimo) / SUM(prejuizo) OVER (), 1) AS pct_acumulado
FROM por_decimo
ORDER BY decimo;
