-- ======================================
-- SEED DATA - KOIN INTEGRATION PROJECT
-- ======================================

-- Limpa tabelas (apenas para ambiente de testes)
TRUNCATE TABLE koin_payments RESTART IDENTITY CASCADE;
TRUNCATE TABLE orders RESTART IDENTITY CASCADE;
TRUNCATE TABLE customers RESTART IDENTITY CASCADE;

-- -------------------------
-- CLIENTES
-- -------------------------
INSERT INTO customers (external_id, name, email, cpf_cnpj)
VALUES 
('CUST001', 'Maria Souza', 'maria.souza@example.com', '12345678901'),
('CUST002', 'João Pereira', 'joao.pereira@example.com', '98765432100'),
('CUST003', 'Ana Lima', 'ana.lima@example.com', '32165498700');

-- -------------------------
-- PEDIDOS
-- -------------------------
INSERT INTO orders (order_reference, customer_id, total_amount_cents, currency, status)
VALUES
('ORD-KOIN-001', 1, 249900, 'BRL', 'PENDING'),
('ORD-KOIN-002', 2, 159900, 'BRL', 'PAID'),
('ORD-KOIN-003', 3, 99900, 'BRL', 'CANCELLED');

-- -------------------------
-- PAGAMENTOS KOIN
-- -------------------------
INSERT INTO koin_payments (order_id, koin_payment_id, reference_id, transaction_id, status, raw_response)
VALUES
(1, 'koin_001', 'ORD-KOIN-001', 'TX001', 'CREATED', '{"status":"CREATED","amount":2499.00,"payer":"Maria Souza"}'),
(2, 'koin_002', 'ORD-KOIN-002', 'TX002', 'PAID', '{"status":"PAID","amount":1599.00,"payer":"João Pereira"}'),
(3, 'koin_003', 'ORD-KOIN-003', 'TX003', 'CANCELLED', '{"status":"CANCELLED","amount":999.00,"payer":"Ana Lima"}');

-- -------------------------
-- VERIFICAÇÃO
-- -------------------------
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM koin_payments;
