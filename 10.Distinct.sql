--D I S T I N C T

-- applied after the SELECT clause

SELECT DISTINCT department
FROM product;

SELECT COUNT(DISTINCT department)
FROM product;

SELECT DISTINCT department, name    --every unique combination of department and name , cannot use count on this
FROM product;