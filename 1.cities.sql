-- c r e a t i o n
CREATE TABLE cities (
  name VARCHAR(50),
  country VARCHAR(50),
  population INTEGER,
  area INTEGER
);

-- i n s e r t i o n

INSERT INTO cities (name, country, population, area)
VALUES
("Tokyo", "Japan", 38505000, 8223),
("Delhi", "India", 28125000, 2240),
("Shanghai", "China", 22125000, 4016),
("Sao Paulo", "Brazil", 20935000, 3043);

-- r e t r i v a l

SELECT * FROM cities;
SELECT name, population, area FROM cities;
SELECT name, population/area FROM cities;
SELECT name, population/area AS population_density FROM cities;

SELECT name, price*unit_sold as revenue FROM phones;

SELECT name || country FROM cities;
SELECT name || ', ' || country  as location FROM cities;
SELECT CONCAT(name, ', ', country)  as location FROM cities;
SELECT CONCAT(UPPER(name), ', ', UPPER(country))  as location FROM cities;


-- w h e r e     c l a u s e

SELECT name, area FROM cities WHERE area>4000;

SELECT name, population/area AS population_density FROM cities WHERE population/area > 6000;
SELECT name, area FROM cities WHERE area = 8223;
SELECT name, area FROM cities WHERE area != 8223;
SELECT name, area FROM cities WHERE area < 8223;
SELECT name, area FROM cities WHERE area <> 8223;

SELECT name, area FROM cities WHERE area BETWEEN 2000 and 4000;
SELECT name, area FROM cities WHERE name IN ('Delhi', 'Shanghai');
SELECT name, area FROM cities WHERE name NOT IN ('Delhi', 'Shanghai');
SELECT name, area FROM cities WHERE name NOT IN (3043, 8223) AND name = 'Delhi';

SELECT name, price FROM phones WHERE unit_sold >= 5000;
SELECT name, manufacturer FROM phones WHERE manufacturer IN ('Samsumg', 'Apple');

SELECT name, country FROM cities WHERE population/area > 6000;

SELECT name, price * units_sold AS total_revenue FROM phones WHERE price * units_sold >= 1000000;

-- u p d a t i o n

UPDATE cities SET population = 39505000 WHERE name = 'Tokyo';

-- d e l e t i o n

DELETE FROM cities WHERE name = 'Tokyo';