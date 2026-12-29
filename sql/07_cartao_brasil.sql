-- A fraude em cartão no Brasil está caindo? (média dos trimestres; 2025 vai até o 3º)
-- Is card fraud in Brazil falling? (average of quarters; 2025 runs through Q3)
WITH anual AS (
    SELECT
        ano,
        COUNT(*)               AS trimestres,
        AVG(fraude_valor_bps)  AS valor_bps,
        AVG(fraude_por_100mil) AS por_100mil
    FROM cartao_brasil
    GROUP BY ano
)
SELECT
    ano,
    trimestres,
    ROUND(valor_bps, 1)  AS fraude_por_10mil_reais,
    ROUND(por_100mil, 1) AS fraudes_por_100mil_compras,
    ROUND(100.0 * (por_100mil / LAG(por_100mil) OVER (ORDER BY ano) - 1), 1) AS variacao_pct
FROM anual
ORDER BY ano;
