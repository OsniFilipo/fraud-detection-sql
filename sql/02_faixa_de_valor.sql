-- Em quais faixas de valor a fraude é mais comum?
-- In which price ranges is fraud most common?
WITH faixas AS (
    SELECT
        fraude,
        valor,
        CASE
            WHEN valor <= 1   THEN '1) 0 a 1'
            WHEN valor <= 10  THEN '2) 1 a 10'
            WHEN valor <= 50  THEN '3) 10 a 50'
            WHEN valor <= 100 THEN '4) 50 a 100'
            WHEN valor <= 500 THEN '5) 100 a 500'
            ELSE                   '6) mais de 500'
        END AS faixa
    FROM transacoes
)
SELECT
    faixa,
    COUNT(*)                                                             AS compras,
    SUM(fraude)                                                          AS fraudes,
    ROUND(100.0 * SUM(fraude) / COUNT(*), 3)                             AS taxa_fraude_pct,
    ROUND(100.0 * SUM(fraude) / SUM(SUM(fraude)) OVER (), 1)             AS pct_das_fraudes,
    ROUND(100.0 * SUM(fraude * valor) / SUM(SUM(fraude * valor)) OVER (), 1) AS pct_do_prejuizo
FROM faixas
GROUP BY faixa
ORDER BY faixa;
