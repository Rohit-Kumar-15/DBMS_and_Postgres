--I N D E X I N G
-- makes data look up efficient

CREATE INDEX ON user(username);

CREATE INDEX personalized_name ON user(username);

DROP INDEX user_username_idx;

EXCEPT ANALYZE SELECT *
FROM user
WHERE username = 'Emil30';

--we dont need to make indexes manually
--Postgres automatically creates indexes for primary keys and Unique columns

SELECT relname, relkey
FROM pg_class
WHERE relkey = 'i';               -- list the hidden indexes of the table