-- Existe algum valor que se repete demais entre as fraudes?
-- Is there any amount that repeats too often among frauds?
SELECT
    valor,
    SUM(fraude)                                                       AS fraudes,
    COUNT(*)                                                          AS compras_com_esse_valor,
    ROUND(100.0 * SUM(fraude) / COUNT(*), 2)                          AS taxa_fraude_pct,
    ROUND(100.0 * SUM(fraude) / (SELECT SUM(fraude) FROM transacoes), 1) AS pct_das_fraudes
FROM transacoes
GROUP BY valor
HAVING SUM(fraude) >= 5
ORDER BY fraudes DESC;
