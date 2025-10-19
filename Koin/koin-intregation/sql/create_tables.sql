CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  external_id VARCHAR(100),
  name VARCHAR(200) NOT NULL,
  email VARCHAR(200) NOT NULL,
  cpf_cnpj VARCHAR(20),
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  order_reference VARCHAR(100) UNIQUE NOT NULL,
  customer_id INT REFERENCES customers(id),
  total_amount_cents BIGINT NOT NULL,
  currency VARCHAR(3) DEFAULT 'BRL',
  status VARCHAR(50) DEFAULT 'PENDING',
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE koin_payments (
  id SERIAL PRIMARY KEY,
  order_id INT REFERENCES orders(id),
  koin_payment_id VARCHAR(100) UNIQUE,
  reference_id VARCHAR(100),
  transaction_id VARCHAR(100),
  status VARCHAR(50),
  raw_response TEXT,
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now()
);
