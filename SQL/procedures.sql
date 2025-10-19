DELIMITER $$

CREATE PROCEDURE RegistrarVoo (
    IN p_codigo VARCHAR(10),
    IN p_origem VARCHAR(50),
    IN p_destino VARCHAR(50),
    IN p_aeronave INT
)
BEGIN
    INSERT INTO Voo (codigo, origem, destino, data_partida, data_chegada, aeronave_id)
    VALUES (p_codigo, p_origem, p_destino, NOW(), DATE_ADD(NOW(), INTERVAL 3 HOUR), p_aeronave);
END$$

DELIMITER ;
