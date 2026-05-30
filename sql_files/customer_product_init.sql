-- このファイルはgeminiにより生成
-- 顧客データ (3名)
INSERT INTO customers (name, email) VALUES
('Alice', 'alice@example.com'),
('Bob', 'bob@example.com'),
('Charlie', 'charlie@example.com');

-- 商品データ (10件)
-- 顧客ID 1(Alice)が4件, 2(Bob)が4件, 3(Charlie)が2件という配分にしています
INSERT INTO products (product_name, price, customer_id) VALUES
('Laptop', 100000, 1),
('Mouse', 2000, 1),
('Keyboard', 5000, 1),
('Monitor', 20000, 1),
('Headset', 8000, 2),
('Webcam', 5000, 2),
('Mic', 3000, 2),
('Desk', 15000, 2),
('Chair', 12000, 3),
('Light', 3000, 3);