CREATE TABLE photos (
  id SERIAL PRIMARY KEY,
  url VARCHAR(200),
  user_id INTEGER REFERENCES users(id)            -- for deletion constraints for a frogien key make changes here
);

INSERT INTO photos (url, user_id)
VALUES 
  ('http://one.jpeg', 4);

INSERT INTO photos (url, user_id)
VALUES 
  ('http://two.jpeg', 1),
  ('http://25.jpeg', 1),
  ('http://36.jpeg', 1 ),
  ('http://754.jpeg', 2),
  ('http://35.jpeg', 3),
  ('http://56.jpeg', 4);

SELECT * FROM photos
WHERE user_id = 4;

SELECT * FROM photos
JOIN users ON users.id = photos.user_id;

DELETE FROM users
WHERE id = 1;                                     --restrict us from deleting values since it is being refferenced in another table

-- if we try to delet datae from a table which is being refferenced 5 things can happen:
--1. on delete restrict
--2. on delete no action
--3. on delete cascade
--4. on delete set null
--5. on delete set default


-- for one to may relationships the one with many relation gets a foreign key

DROP TABLE photos;

CREATE TABLE photos (
id SERIAL PRIMARY KEY,
url VARCHAR(200),
user_id INTEGER REFERENCES users(id)
);
 
INSERT INTO photos (id, url, user_id)
VALUES
(1, 'http:/one.jpg', 4),
(2, 'http:/two.jpg', 1),
(3, 'http:/25.jpg', 1),
(4, 'http:/36.jpg', 1),
(5, 'http:/754.jpg', 2),
(6, 'http:/35.jpg', 3),
(7, 'http:/256.jpg', 4);

-- ON DELETE CASCADE
user_id INTEGER REFERENCES users(id) ON DELETE CASCADE

-- ON DELETE SET NULL
user_id INTEGER REFERENCES users(id) ON DELETE SET NULL