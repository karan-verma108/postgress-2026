--foreign key -> a column that points to the primary key of another table

-- user.id -> PK 
-- post_id -> FK 

SELECT id, name FROM users;

SELECT id, user_id, title FROM posts;
