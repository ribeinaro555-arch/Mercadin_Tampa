-- Inserção de dados de exemplo

USE mercadinho_tampa;

-- Clientes
INSERT INTO customers (name, email, type, document) VALUES
('Márcio Henrique', 'marcioh@gmail.com', 'PF', '640.264.510-97'),
('Mercadinho Tampa de Garrafa', 'tampagarr@gmail.com', 'PJ', '640.264.510-97/0001-98');

-- Fornecedores
INSERT INTO suppliers (name, tax_id, contact_email) VALUES
('Hortis Frutas - Giovanna', '042.475.670-63', 'gigidamaca90@gmail.com'),
('Distribuidor Guilherme', '699.523.930-08', 'gui45@gmail.com');

-- Vendedores
INSERT INTO sellers (name, cpf, email) VALUES
('Giovanna', '042.475.670-63', 'gigidamaca90@gmail.com'),
('Guilherme', '699.523.930-08', 'gui45@gmail.com');

-- Produtos
INSERT INTO products (sku, name, description, price) VALUES
('FRU-001', 'Caixa de Maçãs', 'Caixa com maçãs frescas da Hortis', 95.00),
('FRU-002', 'Caixa de Melancias', 'Caixa de melancias selecionadas', 115.00);

-- Relação produtos x fornecedores
INSERT INTO product_suppliers (product_id, supplier_id) VALUES
(1, 1),
(2, 2);

-- Registro de entregas
INSERT INTO deliveries (status, tracking_code, delivery_type) VALUES
('pendente', 'TRK-MACA-001', 'caminhonete'),
('pendente', 'TRK-MELA-002', 'caminhão');

-- Pedidos
INSERT INTO orders (customer_id, delivery_id) VALUES
(1, 1),
(1, 2);

-- Itens do pedido
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 3, 95.00),
(2, 2, 2, 115.00);

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;

SELECT * fROM customers;