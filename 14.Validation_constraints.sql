-- add validation to rows
--while creating table or can alter afterwards

CREATE TABLE products(
    id SERIAL INTEGER,
    name VARCHAR(50),
    department VARCHAR(50),
    price INTEGER NOT NULL,
    weight INTEGER
);

ALTER TABLE products
ALTER COLUMN price
SET NOT NULL;                       --first deal with all the null values first

UPDATE products
SET price = 9999
WHERE price IS NULL;


--ADDING DEFAULT VALUES

CREATE TABLE products(
    id SERIAL INTEGER,
    name VARCHAR(50),
    department VARCHAR(50),
    price INTEGER DEFAULT 999,
    weight INTEGER
);

ALTER TABLE products
ALTER COLUMN price
SET DEFAULT 999;    


--ADDING DEFAULT VALUES

CREATE TABLE products(
    id SERIAL INTEGER,
    name VARCHAR(50) UNIQUE,
    department VARCHAR(50),
    price INTEGER DEFAULT 999,
    weight INTEGER
);

ALTER TABLE products
ADD UNIQUE(name);                 --already should unique

ALTER TABLE products
ADD UNIQUE(name,department);


ALTER TABLE products
DROP CONSTRAINT proudct_name_key;    -- drop constarints


--CHECK VALIDATION

--can ony work on rows cannot check subqueries
CREATE TABLE products(
    id SERIAL INTEGER,
    name VARCHAR(50),
    department VARCHAR(50),
    price INTEGER CHECK (price > 0),
    weight INTEGER
);

ALTER TABLE products
ADD CHECK(price > 0);                  --already satisfy condition


CREATE TABLE orders(
    id SERIAL INTEGER,
    name VARCHAR(50),
    created_at TIMESTAMP NOT NULL,
    est_delivry TIMESTAMP NOT NULL,
    CHECK (created_at < est_delivry)          --multi row check
);