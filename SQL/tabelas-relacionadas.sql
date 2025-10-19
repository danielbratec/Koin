-- Tabelas com relacionamentos complexos
CREATE TABLE CompanhiaAerea (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    pais_origem VARCHAR(50),
    fundacao DATE
);

CREATE TABEL Aeronave (
    id INT AUTO_INCREMENT PRIMARY KEY,
    modelo VARCHAR(100) NOT NULL,
    capacidade INT,
    companhia_id INT,
    FOREIGN KEY (companhia_id) REFERENCES CompanhiaAerea(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Voo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(10) UNIQUE NOT NULL,
    origem VARCHAR(50),
    destino VARCHAR(50),
    data_partida DATETIME,
    data_chegada DATETIME,
    aeronave_id INT,
    FOREIGN KEY (aeronave_id) REFERENCES Aeronave(id)
);
