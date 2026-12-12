--SET KEYWORDS

-- U N I O N

--join two queries
-- UNION <- remove duplicates
-- UNION ALL <- keep duplicates
-- results should have the same columns(and the data in them)

(
    SELECT *
    FROM products
    ORDER BY price DESC
    LIMIT 4
)
UNION
(
    SELECT *
    FROM products
    ORDER BY price/weight
    LIMIT 4
);

-- I N T E R S E C T
-- only show rows common to both the queries
--INTERSECT ALL <- show duplicate queries if it is repeated in both the queries more than once

(
    SELECT *
    FROM products
    ORDER BY price DESC
    LIMIT 4
)
INTERSECT
(
    SELECT *
    FROM products
    ORDER BY price/weight DESC
    LIMIT 4
);

-- E X C E P T
--only show the rows of the left table by removing common rows also present in the right table

(
    SELECT *
    FROM products
    ORDER BY price DESC
    LIMIT 4
)
EXCEPT
(
    SELECT *
    FROM products
    ORDER BY price/weight DESC
    LIMIT 4
);

(
    SELECT manufacturer
    FROM phones
    WHERE price < 170
)
UNION
(
    SELECT manufacturer
    FROM phones
    GROUP BY manufacturer
    HAVING COUNT(*) > 2
);