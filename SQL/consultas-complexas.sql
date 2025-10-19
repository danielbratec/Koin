-- Consulta com subselect e função agregada
SELECT 
    c.nome AS Companhia,
    COUNT(v.id) AS TotalVoos,
    AVG(CalcularTempoVoo(v.data_partida, v.data_chegada)) AS TempoMedioMinutos
FROM CompanhiaAerea c
JOIN Aeronave a ON c.id = a.companhia_id
JOIN Voo v ON a.id = v.aeronave_id
GROUP BY c.nome
HAVING TotalVoos > 2
ORDER BY TempoMedioMinutos DESC;
