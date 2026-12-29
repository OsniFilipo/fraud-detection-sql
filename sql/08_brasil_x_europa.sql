-- Como o Brasil se compara à Europa em 2024?
-- How does Brazil compare with Europe in 2024?
WITH brasil AS (
    SELECT 'valor_bps' AS medida, AVG(fraude_valor_bps) AS taxa FROM cartao_brasil WHERE ano = 2024
    UNION ALL
    SELECT 'por_100mil', AVG(fraude_por_100mil) FROM cartao_brasil WHERE ano = 2024
)
SELECT
    CASE b.medida
        WHEN 'valor_bps' THEN 'Fraude a cada 10 mil gastos'
        ELSE 'Fraudes a cada 100 mil compras'
    END                          AS medida,
    ROUND(b.taxa, 1)             AS brasil,
    ROUND(e.taxa, 1)             AS europa,
    ROUND(b.taxa / e.taxa, 1)    AS vezes_maior
FROM brasil b
JOIN cartao_europa_2024 e ON e.medida = b.medida;
