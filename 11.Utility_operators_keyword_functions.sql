-- U T I L I T Y  F U N C T I O N S

--GREATEST
--LEAST


SELECT name, weight, GREATEST(30, 2*weight)
FROM products;

SELECT name, price, LEAST(price*0.5, 400)
FROM products;

-- C A S E   K E Y W O R D
-- Like switch case

SELECT
 name,
 price,
 CASE
    WHEN price > 600 THEN 'high'
    WHEN price > 300 THEN 'medium'
 ELSE 'cheap'                             --else is not mandatory if condition not satisfied then null is returned
FROM products;