-- Quantas compras são fraude, e quanto dinheiro elas representam?
-- How many purchases are fraud, and how much money do they represent?
SELECT
    COUNT(*)                                                        AS compras,
    SUM(fraude)                                                     AS fraudes,
    ROUND(100.0 * SUM(fraude) / COUNT(*), 3)                        AS taxa_fraude_pct,
    ROUND(SUM(valor), 2)                                            AS valor_total,
    ROUND(SUM(CASE WHEN fraude = 1 THEN valor ELSE 0 END), 2)       AS valor_fraudado,
    ROUND(AVG(CASE WHEN fraude = 1 THEN valor END), 2)              AS media_fraude,
    ROUND(AVG(CASE WHEN fraude = 0 THEN valor END), 2)              AS media_normal
FROM transacoes;
