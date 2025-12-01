USE mercadinho_tampa;

-- Listar todos os clientes
SELECT * FROM customers;

-- Produtos + fornecedores
SELECT p.id AS product_id,
       p.sku,
       p.name AS produto,
       s.id AS supplier_id,
       s.name AS fornecedor,
       p.price
FROM products p
JOIN product_suppliers ps ON p.id = ps.product_id
JOIN suppliers s ON s.id = ps.supplier_id;

-- Total gasto por cliente (exemplo: Márcio Henrique)
SELECT 
    c.name AS cliente,
    SUM(oi.unit_price * oi.quantity) AS total_gasto
FROM customers c
JOIN orders o ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id = o.id
WHERE c.name = 'Márcio Henrique'
GROUP BY c.name;

-- Pedidos com itens e total por pedido
SELECT
    o.id AS pedido_id,
    c.name AS cliente,
    SUM(oi.unit_price * oi.quantity) AS total_pedido,
    COUNT(oi.id) AS itens_no_pedido,
    o.created_at
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id, c.name, o.created_at
ORDER BY o.created_at;

-- Produtos sem fornecedor (se houver)
SELECT p.*
FROM products p
LEFT JOIN product_suppliers ps ON p.id = ps.product_id
WHERE ps.supplier_id IS NULL;

SELECT * FROM customers;
SELECT * FROM order_items;
SELECT * FROM orders;
