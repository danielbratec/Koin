-- Criação de banco avançado para sistema de aviação
CREATE DATABASE IF NOT EXISTS AeroDB;
USE AeroDB;

-- Usuários com privelégios específicos
CREATE USER 'analista'@'localhost' IDENTIFIED BY 'B747JUMBOJET';
GRANT SELECT, EXECUTE ON AeroDB.* TO 'analista'@'localhost';