-- S U B Q U E R Y
-- writting a query inside another query
SELECT name, price
FROM products
WHERE price > (
    SELECT MAX(price)
    FROM product
    WHERE department = 'Toys'
);

-- subqueries can be a source of value, row or column

-- SUBQUERY for SELECT statement <- should be a source of single value [since ever row can have a single value for each column]

SELECT name, price ( SELECT MAX(price) FROM products) 
FROM products
WHERE price > 876;

SELECT name, price ( SELECT price FROM products WHERE id = '3') 
FROM products
WHERE price > 876;

SELECT name, price, (price/(SELECT MAX(price) FROM phones)) AS price_ratio 
FROM phones;

-- SUBQUERY for FROM statement <- valid as long as the inner query is compatable with the outer query
-- the inner query should always be assigned an alias using AS

SELECT name, price_weight_ratio
FROM (SELECT name, price/weight as price_weight_ratio FROM products) AS p --alias is mandatory
WHERE price_weight_ratio > 5;

SELECT *
FROM  (SELECT MAX(price) FROM products) AS p;

SELECT AVG(order_count)
FROM (SELECT user_id, COUNT(*) AS order_count FROM order GROUP BY user_id) as p;

-- SUBQUERY for JOIN statement <- valid as long as the inner query is compatable with the ON clause

SELECT first_name
FROM users
JOIN (SELECT user_id FROM orders WHERE product_id = '3') as o ON o.user_id = users.id

-- SUBQUERY for WHERE clause <- structure of data returned should be compatable with the comparition operator

SELECT id
FROM orders
WHERE product_id IN (SELECT id FROM products WHERE price/weight > 50);

SELECT name
FROM products
WHERE price > (SELECT AVG(price) FROM product);

SELECT name, department
FROM products
WHERE department NOT IN (SELECT department FROM products WHERE price < 100);

SELECT name, department, price
FROM product
WHERE price > (SELECT MAX(price) FROM products WHERE department = 'industrial');

-- price > ALL

SELECT name, department, price
FROM product
WHERE price > ALL (SELECT price FROM products WHERE department = 'industrial');
