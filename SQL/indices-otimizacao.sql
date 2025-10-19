-- Índices para melhorar performance
CREATE INDEX idx_voo_destino ON Voo(destino);
CREATE INDEX idx_aeronave_modelo ON Aeronave(modelo);
CREATE INDEX idx_companhia_nome ON CompanhiaAerea(nome);
