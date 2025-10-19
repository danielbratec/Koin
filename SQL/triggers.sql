DELIMITER $$

-- Trigger que registra auditoria automática de voos
CREATE TABLE AuditoriaVoo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    voo_id INT,
    acao VARCHAR(20),
    data_evento DATETIME DEFAULT NOW()
);

CREATE TRIGGER trg_voo_insert
AFTER INSERT ON Voo
FOR EACH ROW
BEGIN
    INSERT INTO AuditoriaVoo (voo_id, acao)
    VALUES (NEW.id, 'INSERIDO');
END$$

DELIMITER ;
