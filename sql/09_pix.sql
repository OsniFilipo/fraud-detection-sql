-- Quanto do dinheiro de golpes com Pix volta para a vítima?
-- How much of the money lost to Pix scams goes back to the victim?
SELECT
    ano,
    contestacoes_milhoes,
    ROUND(aceitas / 1000000.0, 2)                                      AS aceitas_milhoes,
    ROUND(valor_aceito_milhoes / 1000.0, 2)                            AS valor_aceito_bilhoes,
    ROUND(100.0 * valor_devolvido_milhoes / valor_aceito_milhoes, 1)   AS devolvido_pct,
    ROUND((valor_aceito_milhoes - valor_devolvido_milhoes) / 1000.0, 2) AS nao_devolvido_bilhoes
FROM pix_med
ORDER BY ano;
