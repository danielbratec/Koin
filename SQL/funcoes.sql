DELIMITER $$

CREATE FUNCTION CalcularTempoVoo(
    p_partida DATETIME, 
    p_chegada DATETIME
) RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(MINUTE, p_partida, p_chegada);
END$$

DELIMITER ;
