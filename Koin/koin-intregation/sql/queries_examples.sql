-- ======================================
-- QUERIES EXAMPLES - KOIN INTEGRATION
-- ======================================

-- 1️⃣ Listar todos os pedidos com dados do cliente e pagamento
SELECT 
  o.id AS order_id,
  o.order_reference,
  c.name AS customer_name,
  c.email,
  o.total_amount_cents / 100.0 AS total_amount,
  o.status AS order_status,
  kp.status AS payment_status,
  kp.koin_payment_id,
  kp.transaction_id
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.id
LEFT JOIN koin_payments kp ON kp.order_id = o.id
ORDER BY o.created_at DESC;

-- 2️⃣ Buscar todos os pagamentos com erro ou cancelados
SELECT * FROM koin_payments
WHERE status IN ('CANCELLED', 'FAILED')
ORDER BY updated_at DESC;

-- 3️⃣ Contar pedidos por status
SELECT status, COUNT(*) AS total
FROM orders
GROUP BY status;

-- 4️⃣ Reconciliar pagamentos (ordens pendentes sem pagamento)
SELECT o.order_reference, o.total_amount_cents, c.name
FROM orders o
JOIN customers c ON o.customer_id = c.id
LEFT JOIN koin_payments kp ON kp.order_id = o.id
WHERE kp.id IS NULL AND o.status = 'PENDING';

-- 5️⃣ Atualizar status do pedido após pagamento
UPDATE orders
SET status = 'PAID'
WHERE order_reference = 'ORD-KOIN-001';

UPDATE koin_payments
SET status = 'PAID', updated_at = now()
WHERE reference_id = 'ORD-KOIN-001';

-- 6️⃣ Gerar relatório de vendas por cliente
SELECT 
  c.name AS cliente,
  COUNT(o.id) AS total_pedidos,
  SUM(o.total_amount_cents) / 100.0 AS valor_total
FROM customers c
JOIN orders o ON o.customer_id = c.id
GROUP BY c.name
ORDER BY valor_total DESC;

-- 7️⃣ Exportar JSON das respostas da Koin para auditoria
SELECT json_pretty(raw_response::json)
FROM koin_payments
ORDER BY created_at DESC;

-- 8️⃣ Últimos pagamentos criados nos últimos 7 dias
SELECT * FROM koin_payments
WHERE created_at >= now() - interval '7 days'
ORDER BY created_at DESC;

-- 9️⃣ Buscar transações com divergência de status
SELECT o.order_reference, o.status AS order_status, kp.status AS payment_status
FROM orders o
JOIN koin_payments kp ON kp.order_id = o.id
WHERE o.status != kp.status;

-- 🔟 Excluir registros de teste (sandbox)
DELETE FROM koin_payments WHERE koin_payment_id LIKE 'test_%';
DELETE FROM orders WHERE order_reference LIKE 'TEST-%';
