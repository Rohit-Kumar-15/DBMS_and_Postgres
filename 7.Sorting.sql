-- S O R T I N G

-- ORDER BY <column>  / ORDER BY <column> ASC
-- ORDER BY <column> DESC <- Descending Order

SELECT *
FROM products
ORDER BY price ASC; --DESC

SELECT *
FROM products
ORDER BY name;  --Alphabetical order

SELECT *
FROM products
ORDER BY price, weight;  --first sort by price then sort by weight

--ORDER BY price DESC, weight ASC;

--O F F S E T

-- skip first n records

SELECT *
FROM users
OFFSET 40;

-- L I M I T

-- limit the no of records

SELECT *
FORM users
LIMIT 5;
-- Can specify limit more than no of records

-- by convention LIMIT is used first followed by OFFSET (but the order dosent matter)