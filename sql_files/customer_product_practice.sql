-- JOINの練習
SELECT customers.name, products.product_name
FROM customers INNER JOIN products ON customers.id = products.customer_id;

-- JOINとWHEREの練習
SELECT customers.name, products.product_name
FROM customers INNER JOIN products ON customers.id = products.customer_id
WHERE products.price >= 10000;

-- GROUP BYの練習
SELECT customers.name, SUM(products.price) || '円' AS total_price
FROM customers INNER JOIN products ON customers.id = products.customer_id
GROUP BY customers.name;

-- 最初のJOINしたSQLでビューを作れば冗長なSQL文を減らせそうな気がする
-- 今回は練習だから、JOINを一つずつ書いていった

SELECT c.name, COALESCE(SUM(p.price), 0) || '円' AS total_price
FROM customers AS c LEFT OUTER JOIN products AS p ON c.id = p.customer_id
GROUP BY c.name;
