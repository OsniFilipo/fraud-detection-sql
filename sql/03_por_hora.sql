-- Em que horas a taxa de fraude sobe? (hora contada a partir da primeira compra)
-- At what hours does the fraud rate rise? (hours counted from the first purchase)
SELECT
    hora,
    COUNT(*)                                   AS compras,
    SUM(fraude)                                AS fraudes,
    ROUND(100.0 * SUM(fraude) / COUNT(*), 3)   AS taxa_fraude_pct,
    RANK() OVER (ORDER BY 1.0 * SUM(fraude) / COUNT(*) DESC) AS posicao
FROM transacoes
GROUP BY hora
ORDER BY hora;
