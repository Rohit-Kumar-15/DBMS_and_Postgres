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

-- SUBQUERY for FROM statement <- valid as long as the inner query is compatable with the outer query  * give alias
-- the inner query should always be assigned an alias using AS for FROM statement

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

-- price > ALL ----------------------------------------------------------------------

SELECT name, department, price
FROM product
WHERE price > ALL (SELECT price FROM products WHERE department = 'Industrial');

-- column > SOME / ANY --------------------------------------------------------------

SELECT name, department, price
FROM product
WHERE price > SOME (SELECT price FROM products WHERE department = 'Industrial');

SELECT name
FROM phones
WHERE price > ALL (SELECT price FROM phones WHERE manufacturer = 'Samsung');

SELECT name, department, price
FROM product
WHERE price IN (SELECT MAX(price) FROM products GROUP BY department);

--C O R E L A T E D   S U B Q U E R I E S

SELECT name, department, price
FROM product AS p1
WHERE price IN (SELECT MAX(price) FROM products AS p2 WHERE p2.department = p1.department);

SELECT name, (SELECT COUNT(*) FROM orders as o WHERE o.product_id = p.id)
FROM product AS p;

-- SELECT WITHOUT FROM
--subquery should only return a single value

SELECT
(SELECT MAX(price) FROM products);

SELECT
(SELECT MAX(price) FROM products) / (SELECT MAX(price) FROM products);

SELECT
(SELECT MAX(price) FROM products) / (SELECT AVG(price) FROM products);

SELECT
(SELECT MAX(price) FROM products), (SELECT AVG(price) FROM products);

-- SELECT without FROM is only valid if the internal subquery only returns a single value

SELECT 
(SELECT MAX(price) FROM phones) AS max_price,
(SELECT MIN(price) FROM phones) AS min_price,
(SELECT AVG(price) FROM phones) AS avg_price ;