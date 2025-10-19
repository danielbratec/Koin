-- View consolidada para relatórios de voos
CREATE VIEW vw_voos_companhias AS
SELECT 
    v.codigo AS CodigoVoo,
    c.nome AS Companhia,
    a.modelo AS Aeronave,
    v.origem, v.destino, v.data_partida
FROM Voo v
JOIN Aeronave a ON v.aeronave_id = a.id
JOIN CompanhiaAerea c ON a.companhia_id = c.id;
