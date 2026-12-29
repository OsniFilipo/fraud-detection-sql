-- Uma regra simples funciona? Alerta para valores suspeitos (1,00 e 99,99) ou de madrugada (horas 2 a 4)
-- Does a simple rule work? Alert on suspicious amounts (1.00 and 99.99) or at night (hours 2 to 4)
WITH regra AS (
    SELECT
        dia,
        fraude,
        CASE WHEN valor IN (1.00, 99.99) OR hora BETWEEN 2 AND 4 THEN 1 ELSE 0 END AS alerta
    FROM transacoes
)
SELECT
    dia,
    SUM(alerta)                                           AS alertas,
    SUM(alerta * fraude)                                  AS fraudes_encontradas,
    SUM(fraude)                                           AS fraudes_no_dia,
    ROUND(100.0 * SUM(alerta * fraude) / SUM(alerta), 2)  AS precisao_pct,
    ROUND(100.0 * SUM(alerta * fraude) / SUM(fraude), 1)  AS recall_pct
FROM regra
GROUP BY dia
ORDER BY dia;
