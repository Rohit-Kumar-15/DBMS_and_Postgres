-- C T E
-- stands for Common Table Expression
-- makes queries much more readable

WITH tags AS
(
    SELECT user_id, created_at FROM caption_tags
    UNION ALL
    SELECT user_id, created_at FROM photos_tags
)

SELECT users.username, tags.created_at
FROM users
JOIN tags ON tags.user_id = users.id
WHERE tags.created_at < '2010-01-07';

--defined with WITH before main query
-- 2 types:
--      simple CTE
--      Recuesive CTE

--Recursive CTE
-- used for tree or graph type of data
-- must use an union keyword

WITH RECURSIVE countdown (val) AS (
    SELECT 3 AS val
    UNION
    SELECT val - 1 AS countdown WHERE val > 1
)
SELECT *
FROM countdown;

WITH RECURSIVE suggestions(leader_id, follower_id, depth) AS(
    SELECT leader_id, follower_id, 1 AS depth AS sug FROM followers WHERE follower_id = 1000
    UNION
    SELECT followers.leader_id, followers.follower_id, depth+1 FROM followers JOIN suggestions ON suggestions.leader_id = follower_id WHERE depth<3
)
SELECT DISTINCT user.id, user.username
FROM suggestion
JOIN users ON user.id = suggerstions.leader_id
WHERE depth > 1
LIMIT 30;