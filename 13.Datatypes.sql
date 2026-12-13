SELECT 2+2;

SELECT (2.0::INTEGER); -- type conversion
SELECT (2.0::SMALLINT);

SELECT(1.99999::DECIMAL - 1.99998::DECIMAL);

-- NUMERIC TYPES
--numeric & decimal always give precise value
--real, double precision & float may be inaccurate at times

--CHARACTER TYPES
--CHAR(5)               <-Trims character or adds extra space
--VARCHAR
--VARCHAR(50)           <-Trims character but dosent adds extra space
--TEXT