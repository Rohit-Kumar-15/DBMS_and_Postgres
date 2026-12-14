-- V I E W
-- fake table with rows of other table


-- here, we use CTE to make the query more readable, but it has to be made every time we write a query
WITH tags AS(
    SELECT user_id FROM photos_tags
    UNION ALL
    SELECT user_is FROM caption_tags
)

SELECT username, COUNT(*)
FROM users
JOIN tags ON tags.user_id = user.id
GROUP BY username
ORDER BY COUNT(*) DESC
LIMIT 3;

-- instead of making a CTE every time we can just create an view once and reffer to it anytime later

CREATE VIEW tags AS(
    SELECT user_id FROM photos_tags
    UNION ALL
    SELECT user_is FROM caption_tags
)

-- unlike CTE views are persistant once made the can be reffered anytime

SELECT username, COUNT(*)
FROM users
JOIN tags ON tags.user_id = user.id
GROUP BY username
ORDER BY COUNT(*) DESC
LIMIT 3;

-- we can wrap up any kind of query inside a view

CREATE VIEW tags AS(
    SELECT id, created_at, user_id, post_id, 'photo_tag' AS type FROM photos_tags
    UNION ALL
    SELECT id, created_at, user_id, post_id, 'caption_tag' AS type FROM caption_tags
)


--10 most recent posts
CREATE VIEW recent_post AS (
    SELECT *
    FROM posts
    ORDER BY created_at DESC
    LIMIT 10
);

--updating a view
CREATE OR REPLACE VIEW recent_post AS (
    SELECT *
    FROM posts
    ORDER BY created_at DESC
    LIMIT 15
);

--delete a view
DROP VIEW recent_post;

--MATERIALIZED VIEW


--creating a materalized view
CREATE MATERIALIZED VIEW weekly_likes AS (
    SELECT
        date_trunc('week', COALESCE(post.created_at, comment.created_at)) AS week,
        COUNT(post.id) AS num_likes_for_post,
        COUNT(comment.id) AS num_likes_for_comment
    FROM likes
    LEFT JOIN post ON post.id = likes.post_id
    LEFT JOIN comment ON comment.id = likes.comment_id
    GROUP BY week
    ORDER BY week
) WITH DATA;

--refresh materalized view 
REFRESH MATERIALIZED VIEW weekly_likes;

--should use materalized view for data that is not updated very often
--as we need to manualy refresh it once any column is updated